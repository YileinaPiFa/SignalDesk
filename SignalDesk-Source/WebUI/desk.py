# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
import json, os, sys, threading, time, webbrowser, urllib.request
from pathlib import Path
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
root=Path(__file__).resolve().parent.parent
page=Path(__file__).with_name('index.html')
host='127.0.0.1:28761'
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
url='http://'+host
lock=threading.Lock()
import re,ipaddress
import ctypes as ct
from ctypes import wintypes as wt

# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
# Windows IP_ADAPTER_INFO through GatewayList (IPv4 only).
class IPList(ct.Structure): pass
IPList._fields_=[('next',ct.POINTER(IPList)),('ip',ct.c_char*16),('mask',ct.c_char*16),('context',wt.DWORD)]
class Adapter(ct.Structure): pass
Adapter._fields_=[('next',ct.POINTER(Adapter)),('combo',wt.DWORD),('name',ct.c_char*260),
    ('description',ct.c_char*132),('size',wt.UINT),('mac',ct.c_ubyte*8),('index',wt.DWORD),
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    ('kind',wt.UINT),('dhcp',wt.UINT),('current',ct.POINTER(IPList)),('addresses',IPList),('gateway',IPList)]
private_ranges=tuple(map(ipaddress.ip_network,['10.0.0.0/8','192.168.0.0/16']))
def permitted(address):
    ip=ipaddress.IPv4Address(address)
    return ip.is_loopback or any(ip in net for net in private_ranges)
def interfaces():
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    get=ct.WinDLL('iphlpapi').GetAdaptersInfo
    length=wt.ULONG()
    error=get(None,ct.byref(length))
    if error==232:return {}
    if error!=111:raise OSError(error,'GetAdaptersInfo')
    buf=ct.create_string_buffer(length.value)
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    ptr=ct.cast(buf,ct.POINTER(Adapter))
    error=get(ptr,ct.byref(length))
    if error:raise OSError(error,'GetAdaptersInfo')
    entries=[]
    while ptr:
        a=ptr.contents
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        ptr=a.next
        if a.kind==24:continue
        addr=ct.pointer(a.addresses)
        while addr:
            item=addr.contents
            addr=item.next
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
            try:iface=ipaddress.IPv4Interface(item.ip.decode()+'/'+item.mask.decode())
            except ValueError:continue
            if not any(iface.ip in net for net in private_ranges):continue
            entries.append((a.gateway.ip in (b'',b'0.0.0.0'),str(iface.ip),iface.network))
    return {ip:net for _,ip,net in sorted(entries)}

# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
remotes={}
lan_status={'addresses':[],'available':False,'address':'','errors':[],'enabled':False}
class LanServer(ThreadingHTTPServer):
    def verify_request(self,request,client_address):
        return permitted(client_address[0])

# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
def refresh_lan():
    global lan_status
    enabled=(root/'lan.enabled').is_file()
    errors=[]
    candidates=interfaces() if enabled else {}
    for ip,srv in list(remotes.items()):
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        if ip not in candidates or srv.network!=candidates[ip]:
            srv.shutdown()
            srv.server_close()
            del remotes[ip]
    for ip,net in candidates.items():
        if ip in remotes:continue
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        try:
            srv=LanServer((ip,28761),Handler)
            srv.network=net
            threading.Thread(target=srv.serve_forever,daemon=True).start()
            remotes[ip]=srv
        except OSError as e:errors.append(ip+' · '+str(e))
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    links=['http://'+ip+':28761/' for ip in candidates if ip in remotes]
    lan_status=dict(enabled=enabled,addresses=links,available=bool(links),address=next(iter(links),''),errors=errors)
def watch_lan():
    while True:
        try:refresh_lan()
        except Exception as e:lan_status['errors']=[str(e)]
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        time.sleep(5)

cache={}
last=None
stamp=0
class Pacer:
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    def __init__(self):
        self.delay=0
        self.due=0
        self.last=0
    def adjust(self,elapsed,cost,failed=False):
        if failed:
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
            self.delay=min(800,max(250,self.delay*2))
        else:
            # Account for both game-thread work and the whole request.
            target=min(700,max(0,(elapsed-100)*.75,(cost-15)*2))
            if target>self.delay:
                self.delay=.35*self.delay+.65*target
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
            else:
                self.delay=max(0,.40*self.delay+.60*target-8)
        self.due=time.monotonic()+self.delay/1000
        return round(self.delay)
pace=Pacer()
posePace=Pacer()
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
def pacing(command):
    return posePace if command.endswith(" 100000002 100000002") else pace
arrival=threading.local()
awake=0
def read_game(command):
    global stamp,awake
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    pace=pacing(command)
    start=time.monotonic()
    reading=command.startswith(('live ','scan '))
    fast=reading and start-awake<4
    stamp=max(stamp+1,time.time_ns()//1000000)
    tmp=root/'web.tmp'
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    def issue(use_fast):
        msg=command if use_fast or not reading else command.replace(' 0 ',' 1 ',1)
        tmp.write_text(f'{stamp} {msg}',encoding='ascii')
        for retry in range(10):
            try:
                os.replace(tmp,root/('fast.txt' if use_fast else 'request.txt'))
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
                return
            except PermissionError:time.sleep(.004)
        raise ValueError('请求暂时无法写入')
    issue(fast)
    deadline=start+3
    while time.monotonic()<deadline:
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        time.sleep(.003 if fast else .012)
        if fast and time.monotonic()-start>.35:
            fast=False
            issue(False)
        try:
            lines=(root/'state.tsv').read_text(encoding='utf8',errors='replace').splitlines()
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        except OSError:
            continue
        if len(lines)<2 or lines[-1]!='END' or not lines[0].startswith(str(stamp)+'\t'):continue
        h=lines[0].split('\t')
        if h[2]=='SENT':return
        if h[2]!='READ':
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
            pace.adjust(0,0,True)
            raise ValueError('游戏未确认操作 · '+h[-1].split(':')[-1].strip())
        if reading:awake=time.monotonic()
        rows=[]; rails=[]; links=[]; gates=[]; vehicles=[]; occupation={}
        for line in lines[1:-1]:
            p=line.split('\t')
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
            if p[0]=='B' and len(p)==8:
                return dict(world=h[1],token=p[1],step=int(p[2]),total=int(p[3]),ok=int(p[4]),skip=int(p[5]),fail=int(p[6]),left=int(p[7]))
            if p[0]=='D'  and len(p)==12:
                return dict(world=h[1],seat=p[1],side=p[2],velocity=float(p[3]),power=max(0,float(p[4])*100),afb=float(p[5]),cruise=float(p[6]),guard=int(p[7]),derail=int(p[8]),brake=p[9],dynamic=p[10],lever=p[11])
            if p[0]=='V' and len(p)==6:vehicles.append([p[1],*map(float,p[2:])])
            if p[0]=='O' and len(p)==3:occupation[p[1]]=int(p[2])
            if p[0]=='C' and len(p)==8:gates.append(p)
            elif p[0]=='G' and len(p)==8:links.append(p[1:7])
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
            elif p[0]=='T' and len(p)==7:rails.append(list(map(float,p[1:])))
            elif p[0] in ('S','J') and len(p)>=14:rows.append(p)
        rows.sort(key=lambda r:(int(r[9]) if r[9]!='-1' else 1e9,r[2]))
        elapsed=round((time.monotonic()-start)*1000)
        cost=int(h[4]) if len(h)>4 else elapsed
        if fast:pace.adjust(elapsed,cost)
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        elif reading:pace.delay=pace.due=0
        return dict(vehicles=vehicles,occupation=occupation,wave=len(h)>10 and h[10]=='1',positionOnly=lines[1]=='P',trainSpeed=float(h[8]) if len(h)>9 and h[8] else None,trainKey=h[9] if len(h)>9 else "",px=int(h[5]) if len(h)>6 else 0,py=int(h[6]) if len(h)>6 else 0,loading=int(h[7]) if len(h)>7 else 0,world=h[1],route=h[3].split('/')[-1].split('.')[0],rows=rows,gates=sorted(gates,key=lambda g:int(g[3])),rails=rails,links=links,at=stamp,ms=elapsed,cost=cost,backoff=round(pace.delay))
    awake=0
    pace.adjust(0,0,True)
    raise ValueError('未收到游戏回读，正在降低频率')
def query(command):
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    pace=pacing(command)
    if command.startswith(('live ','scan ')):
        item=cache.get(command)
        now=time.monotonic()
        if item and item[0]>=getattr(arrival,'start',now) and now-item[0]<1:return item[1]
        wait=pace.due-now
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        if wait>0:time.sleep(wait)
        result=read_game(command)
        if len(cache)>24:cache.clear()
        cache[command]=(time.monotonic(),result)
        return result
    cache.clear()
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    return read_game(command)
def native(data):
    if not re.fullmatch(r'\d{13} (?:scan 0 0 0|live 0 (?:50|150|300|500|1000) 0|(?:toggle [A-F0-9]+ [01]|restore [A-F0-9]+ 0|route [A-F0-9]+ [0-9]{1,4}|aspect [A-F0-9]+ (?:Stop|Approach|Clear)) [A-F0-9]+)',data):raise ValueError('invalid')
    tid,cmd=data.split(' ',1)
    try:
        d=query(cmd)
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        if not d:return tid+'\t0\tSENT\nEND'
        return '\n'.join(['\t'.join([tid,d['world'],'READ',d['route'],str(d['ms'])])]+['\t'.join(r) for r in d['rows']]+['T\t'+'\t'.join(map(str,r)) for r in d['rails']]+['END'])
    except ValueError as e:return tid+'\t0\tERROR\t'+str(e)+'\nEND'
def run(d):
    global last
    if d.get('ctc')=='map':return read_game('ctcmap 0 0 0 VA 0 0 100000000 100000000')
    if d.get('ctc') is True:return read_game('ctc 0 0 0')
    if 'bulk' in d:
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        world=d.get('world')
        if not isinstance(world,str) or not re.fullmatch('[A-F0-9]{1,16}',world):raise ValueError('场景编号无效')
        if d['bulk'] in ('green','undo'):
            return query("bulkstart 0 "+d['bulk']+" "+world)
        token=d.get('token')
        step=d.get('step')
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        if d['bulk']!='step' or not isinstance(token,str) or not re.fullmatch('[0-9]{13}',token) or type(step)!=int or not 1<=step<=1000000:raise ValueError('批次无效')
        return query(f"bulkstep {token} {step} {world}")
    radius=int(d['radius'])
    if radius not in (50,150,300,500,1000,0):raise ValueError('范围无效')
    cmd='live 0 %d 0'%radius if radius else 'scan 0 0 0'
    v=d.get('view')
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    if v is not None:
        if (not isinstance(v,list) or len(v)!=5 or v[0] not in ('A','F')
                or not all(type(n) is int and abs(n)<=10**12 for n in v[1:])
                or min(v[3:])<1):
            raise ValueError('视野参数无效')
        cmd+=' V'+v[0]+' '+' '.join(str(n) for n in v[1:])
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    msg=''
    if d.get('action')=='wave':
        current=read_game(cmd)
        if d.get('world')!=current['world'] or d.get('value') not in ('0','1'):raise ValueError('请刷新线路')
        query('wave 0 '+d['value']+' '+current['world'])
        return dict(**query(cmd),msg='一路绿灯已开启，请保持网页在线' if d['value']=='1' else '一路绿灯已关闭')
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    if d.get('action')=='gate':
        current=read_game(cmd)
        gate=next((x for x in current['gates'] if x[1]==d['key'] and x[2]==d['id']),None)
        mode=d.get('value')
        if not gate or current['world']!=d['world'] or mode not in ('up','down','warn','auto'):raise ValueError('道口已卸载，请刷新')
        query(' '.join(['gate',gate[1],mode,current['world']]))
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        time.sleep(.55)
        last=query(cmd)
        t=next((x for x in last['gates'] if x[2]==gate[2]),None)
        if not t:raise ValueError('道口已离开加载范围')
        return dict(**last,msg=t[2]+' · 栏杆动画关闭 '+t[6]+'/'+t[5]+' · '+{'auto':'已同步游戏状态','warn':'已发出预警请求','up':'已发出抬杆请求','down':'已发出落杆请求'}[mode])
    if 'action' in d:
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        last=read_game(cmd)
        if not last or d['world']!=last['world'] or time.time()*1000-last['at']>15000:raise ValueError('请刷新后重新选择设备')
        r=next((x for x in last['rows'] if x[1]==d['key'] and x[2]==d['id']),None)
        if not r:raise ValueError('设备已离开范围')
        a=d['action']; v=str(d['value'])
        if a=='toggle' and r[0]=='J' and r[3]=='JunctionLeverUnlocked' and r[5] in ('2','3','4') and v==r[4]:expected=str((int(v)+1)%int(r[5]))
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        elif a=='aspect' and v in ('Clear','Approach','Stop') and v in r[7].split(','):expected=v
        elif a=='manual' and r[0]=='S':
            v=v.strip().removesuffix('_C')
            if not re.fullmatch('[A-Za-z][A-Za-z0-9_]{0,95}',v):raise ValueError('请输入灯色资源名，例如 Asp_Hp1')
            expected=v+'_C'
        elif a=='restore' and 'restore,' in r[7]:v='0';expected=None
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        elif a=='route' and r[0]=='S' and v.isdecimal() and 0<=int(v)<int(r[5]):expected=v
        else:raise ValueError('该操作不可用，请检查锁定状态或进路编号')
        if 'rerouteTrain' in d:
            token=d['rerouteTrain']
            if not isinstance(token,str) or not re.fullmatch('[A-F0-9]{1,16}',token) or a not in ('toggle','aspect') or last.get('trainKey')!=token or last.get('trainSpeed') is None or not 0<=last['trainSpeed']<=.03:
                raise ValueError('车辆未停稳或驾驶座变化，请保持停车')
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
            query(' '.join(['re'+a,r[1],token+'-'+v,last['world']]))
        else:query(' '.join([a,r[1],v,last['world']]))
        time.sleep(1 if a=='toggle' else .25)
        last=query(cmd)
        t=next((x for x in last['rows'] if x[1]==r[1] and x[2]==r[2]),None)
        if a=='manual':
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
            tag=t[6] if t else '设备已离开范围'
            return dict(**last,msg=r[2]+(' · 已确认 ' if tag==expected else ' · 未确认，回读 ')+tag)
        actual=t[3 if a in ('aspect','restore') else 4] if t else '?'
        if a=='toggle' and actual!=v and actual!='?':expected=actual
        msg=r[2].split('/')[0]+(' · 已确认 ' if actual==expected else ' · 当前回读 ' if expected is None else ' · 未确认，回读 ')+dict(Clear='通行',Stop='停车',Approach='注意').get(actual,actual)
    else:last=query(cmd)
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    return dict(**last,msg=msg)
def cab(d):
    op=d.get('op','cab')
    expected=None
    if op!='cab':
        limits={'power':100,'afb':160,'cruise':1,'guard':1}
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        n=d.get('value')
        if op not in limits or type(n)!=int or not 0<=n<=limits[op] or (op=='afb' and n%5):raise ValueError('参数错误')
        if not all(re.fullmatch('[A-F0-9]{1,16}',d.get(k,'')) for k in ('seat','world')):raise ValueError('请重新连接')
        query(f"{op} {d['seat']} {n} {d['world']}")
        time.sleep(.25)
        expected=n
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    data=query('cab 0 0 0')
    if expected is not None:
        if data['world']!=d['world'] or data['seat']!=d['seat']:raise ValueError('驾驶端已变化')
        data['confirmed']=abs(data[op]-expected)<(.8 if op=='power' else .1)
    return data
import runpy
remote=runpy.run_path(str(page.with_name('remote.py')))['Remote'](root,run,lock)
class Handler(BaseHTTPRequestHandler):
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    protocol_version="HTTP/1.1"
    disable_nagle_algorithm=True
    def log_message(self,*args):pass
    def send(self,data,mime='application/json'):
        self.send_response(200)
        self.send_header('Content-Type',mime+'; charset=utf-8')
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        self.send_header('Cache-Control','no-store')
        self.send_header('X-Frame-Options','DENY')
        self.send_header('Content-Length',str(len(data)))
        self.end_headers()
        self.wfile.write(data)
    def do_GET(self):
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        if not self.valid():return self.send_error(403)
        if self.path=='/lan' and self.server is server:
            return self.send(json.dumps(lan_status).encode())
        if self.path=='/':return self.send(page.read_bytes(),'text/html')
        if self.path=='/ctc':
            src=page.read_text('utf8')
            shared=src[src.index('function connection('):src.index('function branchDiagram(')]
            shared+=src[src.index('function findPath('):src.index('const allDevices=')]
            template=page.with_name('ctc.html').read_text('utf8')
            return self.send(template.replace('/*SHARED*/',shared).encode('utf8'),'text/html')
        if self.path=='/cab':return self.send(page.with_name('cab.html').read_bytes(),'text/html')
        if self.path=='/health':return self.send(b'{"app":"SignalDesk"}')
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        self.send_error(404)
    def valid(self):
        if self.server is server:return self.headers.get('Host')==host
        return self.headers.get('Host')==self.server.server_address[0]+':28761' and permitted(self.client_address[0])
    def do_POST(self):
        arrival.start=time.monotonic()
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        if not self.valid() or self.headers.get('X-Desk')!='1':return self.send_error(403)
        if self.path=='/remote':
            if self.headers.get('Origin')!='http://'+self.headers.get('Host'):return self.send_error(403)
            try:
                n=int(self.headers.get('Content-Length','0'))
                if not 0<n<128:raise ValueError()
                op=json.loads(self.rfile.read(n))['op']
                if self.server is not server and op!='status':return self.send_error(403)
                data=remote.state() if op=='status' else remote.manage(op)
                return self.send(json.dumps(data).encode())
            except (ValueError,TypeError,KeyError,OSError):return self.send_error(400)
        if self.path=='/native' and self.server is server and not self.headers.get('Origin'):
            n=int(self.headers.get('Content-Length','0'))
            if not 0<n<150:return self.send_error(400)
            with lock:resp=native(self.rfile.read(n).decode('ascii'))
            return self.send(resp.encode(),'text/plain')
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        if self.path!='/api' or self.headers.get('Origin')!='http://'+self.headers.get('Host'):return self.send_error(403)
        try:
            n=int(self.headers['Content-Length'])
            if not 0<n<1024:raise ValueError('请求无效')
            d=json.loads(self.rfile.read(n))
            if d.get('stop') is True:
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
                if self.server is not server:return self.send_error(403)
                threading.Timer(.15,server.shutdown).start()
                return self.send(b'{}')
            with lock:result=cab(d) if d.get("cab") is True else run(d)
            result["serverMs"]=round((time.monotonic()-arrival.start)*1000)
        except ValueError as e:result=dict(error=str(e))
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        except Exception:result=dict(error='无法读取调度数据，请检查 SignalDesk 模组')
        self.send(json.dumps(result,ensure_ascii=False).encode())
def game_handle(target):
    import ctypes as c
    from ctypes import wintypes as w
    k=c.WinDLL('kernel32')
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    k.OpenProcess.restype=w.HANDLE
    k.QueryFullProcessImageNameW.argtypes=[w.HANDLE,w.DWORD,w.LPWSTR,c.POINTER(w.DWORD)]
    k.CloseHandle.argtypes=[w.HANDLE]
    k.WaitForSingleObject.argtypes=[w.HANDLE,w.DWORD]
    ids=(w.DWORD*8192)()
    size=w.DWORD()
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    if not c.WinDLL('psapi').EnumProcesses(ids,c.sizeof(ids),c.byref(size)):return
    for pid in ids[:size.value//4]:
        handle=k.OpenProcess(0x101000,False,pid)
        if not handle:continue
        buf=c.create_unicode_buffer(2048)
        count=w.DWORD(len(buf))
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        if k.QueryFullProcessImageNameW(handle,0,buf,c.byref(count)) and os.path.normcase(buf.value)==os.path.normcase(str(target)):
            return k,handle
        k.CloseHandle(handle)
def bind_game():
    found=game_handle(root.parents[2]/'TrainSimWorld.exe')
    if not found:sys.exit(0)
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    k,handle=found
    def watch():
        k.WaitForSingleObject(handle,0xffffffff)
        os._exit(0)
    threading.Thread(target=watch,daemon=True).start()

# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
if __name__=='__main__':
    bind_game()
    try:server=ThreadingHTTPServer(('127.0.0.1',28761),Handler)
    except OSError:
        if '--silent' not in sys.argv and json.load(urllib.request.urlopen(url+'/health',timeout=2)).get('app')=='SignalDesk':webbrowser.open(url)
        sys.exit()
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    threading.Thread(target=remote.serve,daemon=True).start()
    threading.Thread(target=watch_lan,daemon=True).start()
    if '--silent' not in sys.argv:webbrowser.open(url)
    server.serve_forever()
