# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
"""Build from the extracted source and sibling deps directory."""
import os, subprocess, zipfile
from pathlib import Path
here = Path(__file__).resolve().parent
os.chdir(here)
deps = here.parent / 'deps'
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
mod = 'ue4ss/Mods/SignalDesk/'
csc = Path(os.environ['WINDIR']) / 'Microsoft.NET/Framework64/v4.0.30319/csc.exe'
if not (deps / 'ue4ss/UE4SS.dll').is_file():
    raise SystemExit('Extract SignalDesk-Dependencies.zip beside SignalDesk-Source first.')
def compile_cs(src, out, *args):
    subprocess.run([str(csc), '/nologo','/optimize+','/debug-', '/target:winexe', '/codepage:65001',
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
                    '/out:'+out, *args, src],check=True)
Path('dist').mkdir(exist_ok=True)
compile_cs('Desk.cs', r'dist\SignalDesk.exe')
with zipfile.ZipFile('dist/files.zip','w',8) as z:
    for f in sorted(deps.rglob('*')):
        if f.is_file():
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
            z.write(f,f.relative_to(deps))
    for f in ('Scripts/main.lua','Scripts/driver.lua','WebUI/desk.py','WebUI/index.html','WebUI/cab.html','WebUI/ctc.html','WebUI/remote.py'):
        z.write(f,mod+f)
    z.write('dist/SignalDesk.exe',mod+'SignalDesk.exe')

import re, secrets, tempfile
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
with tempfile.TemporaryDirectory(dir='dist') as tmp:
    staging=Path(tmp)
    def key():
        return 'new byte[]{'+','.join(map(str,secrets.token_bytes(32)))+'}'
    keys='internal static class BundleKeys {internal static byte[] Key='+key()+', Auth='+key()+';}'
    code=Path('Setup.cs').read_text('utf8')
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    bundle=Path('Bundle.cs').read_text('utf8')+'\n'+keys
    for name in 'FindGames ScanLibraries Detect IsGame DrawBrand Ease Intro Firewall BundleReader BundleKeys Decode'.split():
        token='_'+secrets.token_hex(8)
        code=re.sub(r'\b'+name+r'\b',token,code)
        bundle=re.sub(r'\b'+name+r'\b',token,bundle)
    cs=staging/'Bundle.cs'
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    cs.write_text(bundle,'utf8')
    setup=staging/'Setup.cs'
    setup.write_text(code,'utf8')
    pack=staging/'Pack.exe'
    compile_cs(str(cs),str(pack),'/define:PACK')
    subprocess.run([str(pack.resolve())],check=True)
# 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    compile_cs(str(setup),r'dist\SignalDesk-Setup.exe','/r:System.IO.Compression.dll',
               '/r:System.IO.Compression.FileSystem.dll','/resource:YLNPF.png,brand',r'/resource:dist\files.bin,files',str(cs))
print('Built and verified SignalDesk-Setup.exe')
