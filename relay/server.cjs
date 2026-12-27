'use strict'
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
const http=require('node:http'),fs=require('node:fs'),crypto=require('node:crypto')
const port=Number(process.env.PORT||28762),origin=process.env.PUBLIC_ORIGIN||'http://127.0.0.1:'+port
if(new URL(origin).origin!==origin||!/^https:\/\//.test(origin)&&origin!=='http://127.0.0.1:'+port)throw Error('Set PUBLIC_ORIGIN to an HTTPS origin')
const rooms=new Map(),codes=new Map(),guests=new Map(),rates=new Map()
const token=()=>crypto.randomBytes(32).toString('hex'),now=Date.now
const limit=Number(process.env.MAX_ROOMS||500)
const pages=new Map([['/',fs.readFileSync(__dirname+'/join.html')],['/map',fs.readFileSync(__dirname+'/map.html')]])
function send(res,obj,status=200){
 if(!res||res.destroyed||res.writableEnded)return
 res.writeHead(status,{'Content-Type':'application/json; charset=utf-8'})
 res.end(JSON.stringify(obj))
}
function error(res,status=403,msg='连接无效或已结束'){send(res,{error:msg},status)}
function rotate(r){
 codes.delete(r.code)
 do{r.code=String(crypto.randomInt(1e12)).padStart(12,'0')}while(codes.has(r.code))
 codes.set(r.code,r);r.expires=now()+600000
}
function drop(r){
 if(r.g)guests.delete(r.g)
 for(let q of r.queue)error(q.res,410)
 r.queue=[];r.g=null;r.active=false;r.id=null;r.name=''
 if(r.current){error(r.current.res,410);r.current=null}
}
function remove(r){drop(r);codes.delete(r.code);rooms.delete(r.key);error(r.wait,410);r.wait=null}
function wake(r){
 if(!r.wait)return
 let event={code:r.code}
 if(r.g){
  event.id=r.id;event.name=r.name;event.state=r.active?'online':'pending'
  if(r.active&&!r.current){
   while(r.queue.length){
    let q=r.queue.shift()
    if(q.res.destroyed||q.until<now()){error(q.res,504);continue}
    r.current=q;event.task={id:q.id,body:q.body};break
   }
  }
 }
 send(r.wait,event);r.wait=null
}
function rate(k,n){
 let t=rates.get(k)
 if(!t||t.until<now()){t={count:0,until:now()+60000};rates.set(k,t)}
 return ++t.count<=n
}
setInterval(()=>{
 for(let r of rooms.values()){
  if(now()-r.seen>35000){remove(r);continue}
  if(r.g&&(now()>r.deadline||now()-r.ping>45000)){drop(r);rotate(r);wake(r)}
  if(!r.g&&now()>r.expires){rotate(r);wake(r)}
  if(r.wait&&now()-r.seen>8000)wake(r)
 }
 for(let [key,x] of rates)if(x.until<now())rates.delete(key)
},500).unref()
async function handle(req,res){
 res.setHeader('Cache-Control','no-store');res.setHeader('X-Frame-Options','DENY');res.setHeader('Referrer-Policy','no-referrer')
 res.setHeader('X-Content-Type-Options','nosniff')
 res.setHeader('Content-Security-Policy',"default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; connect-src 'self'; img-src 'self' data:; frame-ancestors 'none'; base-uri 'none'; form-action 'none'")
 let path=req.url
 if(req.method==='GET'&&pages.has(path)){res.setHeader('Content-Type','text/html; charset=utf-8');return res.end(pages.get(path))}
 if(req.method!=='POST')return error(res,404)
 let ip=process.env.TRUST_PROXY==='1'?req.headers['x-real-ip']||req.socket.remoteAddress:req.socket.remoteAddress
 const owner=path.startsWith('/host/'),auth=req.headers.authorization||'',key=auth.startsWith('Bearer ')?auth.slice(7):''
 if(owner&&req.headers.origin||!owner&&(req.headers.origin!==origin||req.headers['x-desk']!=='1'))return error(res)
 let r=owner?rooms.get(key):guests.get(key)
 if(path!=='/host/open'&&path!=='/join'&&!r)return error(res,410)
 if(path==='/host/open'&&!rate('open'+ip,30)||path==='/join'&&!rate('join'+ip,12))return error(res,429,'请求频繁，稍后重试')
 const reply=path==='/host/next'&&req.headers['x-reply']
 if(reply&&(!r.current||reply!==r.current.id))return error(res,409)
 let chunks=[],size=0
 for await(const b of req){size+=b.length;if(size>(reply?12582912:2048))return error(res,413);chunks.push(b)}
 const buf=Buffer.concat(chunks),d=reply?{}:JSON.parse(buf.toString()||'{}')
 if(!d||Array.isArray(d)||typeof d!=='object')return error(res,400)
 if(path==='/host/open'){
  if(rooms.size>=limit)return error(res,503)
  r={key:token(),seen:now(),queue:[]};rooms.set(r.key,r);rotate(r)
  return send(res,{key:r.key,code:r.code})
 }
 if(path==='/join'){
  r=codes.get(d.code)
  if(!r||r.g||r.expires<now()||now()-r.seen>18000)return error(res,404,'配对码无效、过期或正忙')
  codes.delete(r.code);r.code='';r.g=token();r.id=token();r.ping=now();r.deadline=now()+45000
  r.name=String(d.name||'调度员').replace(/[^a-zA-Z0-9一-龥 _-]/g,'').slice(0,24)||'调度员'
  guests.set(r.g,r);wake(r);return send(res,{token:r.g,check:r.id.slice(0,6)})
 }
 if(!r||(owner?rooms:guests).get(key)!==r)return error(res,410)
 if(owner){
  r.seen=now()
  if(path==='/host/close'){remove(r);return send(res,{})}
  if(path==='/host/next'){
   if(reply){
    if(reply!==r.current?.id)return error(res,409)
    let q=r.current;r.current=null
    if(!q.res.destroyed){q.res.writeHead(200,{'Content-Type':'application/json','Content-Encoding':'gzip'});q.res.end(buf)}
   }
   if(r.wait&&!r.wait.destroyed)return error(res,409)
   r.wait=res
   if(r.queue.length||d.sync||r.id!==d.id&&!!(r.id||d.id))wake(r)
   return
  }
  if(path==='/host/decision'&&d.id===r.id&&r.g){
   if(d.accept===true&&!r.active&&now()<r.deadline){r.active=true;r.deadline=now()+14400000}
   else{drop(r);rotate(r)}
   wake(r);return send(res,{active:!!r.active})
  }
  return error(res)
 }
 r.ping=now()
 if(path==='/status')return send(res,{active:!!r.active})
 if(path==='/leave'){drop(r);rotate(r);wake(r);return send(res,{})}
 if(path!=='/api'||!r.active)return error(res)
 if(!rate('api'+key,1200)||r.queue.length>=4)return error(res,429,'调度请求排队中')
 const q={id:token(),res,body:d,until:now()+12000}
 r.queue.push(q);wake(r)
 const timer=setTimeout(()=>error(res,504,'游戏回读超时'),18000)
 res.on('close',()=>clearTimeout(timer))
}
const server=http.createServer((req,res)=>handle(req,res).catch(()=>error(res,400,'无效请求')))
server.requestTimeout=25000;server.headersTimeout=10000;server.maxConnections=Number(process.env.MAX_CONNECTIONS||2500)
server.listen(port,process.env.BIND||'127.0.0.1',()=>console.log('SignalDesk relay ready',origin))

