# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
import json, gzip, threading, time, ctypes, re, os
URL='https://trainsimworldpanel.ylnpf.cn'
import ctypes as ct
from ctypes import wintypes as wt
class Transport:
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    def __init__(self):
        self.lib=ct.WinDLL('winhttp',use_last_error=True)
        def fn(name,result,*args):
            f=getattr(self.lib,'WinHttp'+name)
            f.restype=result
            f.argtypes=list(args)
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
            return f
        H,S,D,V,P=wt.HANDLE,wt.LPCWSTR,wt.DWORD,ct.c_void_p,ct.POINTER(wt.DWORD)
        self.release=fn('CloseHandle',wt.BOOL,H)
        self.session=fn('Open',H,S,D,S,S,D)('SignalDesk/2.1',4,None,None,0)
        self.conn=None
        if not self.session:raise OSError(ct.get_last_error())
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        fn('SetTimeouts',wt.BOOL,H,ct.c_int,ct.c_int,ct.c_int,ct.c_int)(self.session,5000,7000,15000,20000)
        self.conn=fn('Connect',H,H,S,wt.WORD,D)(self.session,URL.split('//')[1],443,0)
        if not self.conn:
            self.close()
            raise OSError('connect')
        self.open=fn('OpenRequest',H,H,S,S,S,S,V,D)
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        self.opt=fn('SetOption',wt.BOOL,H,D,V,D)
        self.send=fn('SendRequest',wt.BOOL,H,S,D,V,D,D,ct.c_size_t)
        self.recv=fn('ReceiveResponse',wt.BOOL,H,V)
        self.headers=fn('QueryHeaders',wt.BOOL,H,D,S,V,P,P)
        self.read=fn('ReadData',wt.BOOL,H,V,D,P)
    def close(self):
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        if self.conn:self.release(self.conn);self.conn=None
        if self.session:self.release(self.session);self.session=None
    def post(self,path,headers,body):
        req=self.open(self.conn,'POST',path,None,None,None,0x00800000)
        if not req:raise OSError('request')
        try:
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
            policy=wt.DWORD(0)
            if not self.opt(req,88,ct.byref(policy),4):raise OSError('redirect policy')
            h=''.join(k+': '+v+'\r\n' for k,v in headers.items())
            if not self.send(req,h,len(h),body,len(body),len(body),0) or not self.recv(req,None):raise OSError(ct.get_last_error())
            status=wt.DWORD();size=wt.DWORD(4)
            if not self.headers(req,0x20000013,None,ct.byref(status),ct.byref(size),None) or status.value!=200:raise ValueError('relay '+str(status.value))
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
            buf=ct.create_string_buffer(8192);n=wt.DWORD();raw=bytearray()
            while self.read(req,buf,8192,ct.byref(n)):
                if n.value==0:return json.loads(raw)
                raw.extend(buf.raw[:n.value])
                if len(raw)>65536:break
            raise ValueError('relay response')
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        finally:self.release(req)

class Remote:
    def __init__(self,root,run,gameLock):
        self.flag=root/'remote.disabled'
        self.run,self.gameLock=run,gameLock
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        self.guard=threading.RLock()
        self.enabled=not self.flag.exists()
        self.generation=0
        self.reset()
    def reset(self):
        self.code=self.name=self.request=self.key=self.active=''
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558

    def call(self,op,body,key='',reply='',conn=None):
        c=conn or Transport()
        h={'Content-Type':'application/json'}
        for field,val in [('Authorization',key),('X-Reply',reply)]:
            if val:
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
                if not re.fullmatch('[a-f0-9]{64}',val):raise ValueError('token')
                h[field]=('Bearer ' if field=='Authorization' else '')+val
        try:return c.post('/host/'+op,h,body if reply else json.dumps(body).encode())
        finally:
            if not conn:c.close()
    def state(self):
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        with self.guard:
            return dict(enabled=self.enabled,code=self.code,name=self.name,check=self.request[:6],active=bool(self.active),url=URL)
    def close(self,key):
        if key:
            try:self.call('close',{},key)
            except Exception:pass
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    def manage(self,op):
        with self.guard:
            if op not in ('off','on','renew'):raise ValueError('无效操作')
            if op=='off':self.flag.touch()
            if op=='on':self.flag.unlink(missing_ok=True)
            self.enabled=not self.flag.exists()
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
            old=self.key
            self.generation+=1
            self.reset()
        threading.Thread(target=self.close,args=(old,),daemon=True).start()
        return self.state()
    def prompt(self,key,id,name):
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        text='调度员「'+name+'」申请控制游戏地图。\n核对标识　'+id[:6]+'\n\n允许操作信号、道岔、道口和自动进路。\n只同意你认识的人，可在本机网页收回。\n45 秒未同意将拒绝。'
        try:
            box=ctypes.WinDLL('user32').MessageBoxTimeoutW
            box.argtypes=[wt.HWND,wt.LPCWSTR,wt.LPCWSTR,wt.UINT,wt.WORD,wt.DWORD]
            result=box(None,text,'SignalDesk · 远程调度申请',0x10000|0x100|0x24,0,43000)
        except Exception:result=0
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        with self.guard:
            if self.key!=key or self.request!=id:return
            if result==6:self.active=id
        try:
            self.call('decision',dict(id=id,accept=result==6),key)
        except Exception:
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
            with self.guard:
                if self.key==key:self.manage('renew')
    def execute(self,key,id,d):
        allowed={'action','radius','view','value','world','key','id','bulk','token','step','rerouteTrain'}
        if not isinstance(d,dict) or not set(d)<=allowed:raise ValueError('仅限调度地图')
        if 'action' in d and d['action'] not in ('aspect','manual','toggle','route','restore','wave','gate'):raise ValueError('无效控制')
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        if 'bulk' in d and 'action' in d:raise ValueError('无效控制')
        with self.gameLock:
            with self.guard:
                if not id or key!=self.key or id!=self.active or id!=self.request:raise ValueError('未授权')
            return self.run(d)
    def serve(self):
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        while True:
            if not self.enabled:time.sleep(.5);continue
            generation=self.generation
            key=''
            c=None
            try:
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
                session=self.call('open',{})
                key=session['key']
                with self.guard:
                    if generation!=self.generation:continue
                    self.key,self.code=key,session['code']
                c=Transport()
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
                reply='';payload={}
                while self.enabled and generation==self.generation:
                    ev=self.call('next',payload,key,reply,c)
                    id=ev.get('id','')
                    with self.guard:
                        if self.key!=key:break
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
                        self.code=ev['code']
                        if self.request!=id:
                            self.request=id;self.active=''
                            self.name=re.sub('[^a-zA-Z0-9一-龥 _-]','',ev.get('name',''))[:24]
                            if id and ev.get('state')=='pending':
                                threading.Thread(target=self.prompt,args=(key,id,self.name),daemon=True).start()
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
                    task=ev.get('task')
                    if task:
                        reply=task['id']
                        try:result=self.execute(key,id,task['body'])
                        except ValueError as e:result=dict(error=str(e)[:160])
                        except Exception:result=dict(error='请求无效')
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
                        payload=gzip.compress(json.dumps(result,ensure_ascii=False,separators=(',',':')).encode(),1)
                    else:reply='';payload={'id':id}
            except Exception:pass
            finally:
                if c:c.close()
                with self.guard:
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
                    if self.key==key and self.generation==generation:self.reset()
                if key:threading.Thread(target=self.close,args=(key,),daemon=True).start()
            time.sleep(3 if generation==self.generation else .2)
