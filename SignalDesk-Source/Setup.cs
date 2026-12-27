// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
using System.Collections.Generic;
using Microsoft.Win32;
using System.ComponentModel;
using System.Text.RegularExpressions;
using System;
using System.IO;
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
using System.IO.Compression;
using System.Diagnostics;
using System.Windows.Forms;
using System.Drawing;
using System.Reflection;
using System.Text;
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
using System.Linq;
[assembly: System.Reflection.AssemblyVersion("2.2.0.1122")]
[assembly: System.Reflection.AssemblyFileVersion("2.2.0.1122")]
public class Setup:Form {
 const string mod=@"ue4ss\Mods\SignalDesk";
 const string GameExe=@"WindowsNoEditor\TS2Prototype\Binaries\Win64\TrainSimWorld.exe";
 static string Reg(string key,string name){
  try{return Registry.GetValue(key,name,null) as string;}catch{return null;}
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 }
 static IEnumerable<string> Values(string file,string field){
  try{
   return File.ReadAllLines(file).Select(line=>Regex.Match(line,@"^\s*""("+field+@")""\s+""([^""]+)""",RegexOptions.IgnoreCase))
    .Where(m=>m.Success).Select(m=>m.Groups[2].Value.Replace(@"\\",@"\")).ToArray();
  }catch{return new string[0];}
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 }
 static bool Local(string s){
  return !String.IsNullOrWhiteSpace(s)&&Regex.IsMatch(s,@"^[a-zA-Z]:[\\/]")&&s.IndexOfAny(Path.GetInvalidPathChars())<0;
 }
 static readonly string[] Titles={"Train Sim World 6","Train Sim World 7"};
 static bool IsGame(string dir){return File.Exists(Path.Combine(dir,GameExe));}
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 static string[] FindGames(){
  var roots=new HashSet<string>(StringComparer.OrdinalIgnoreCase);
  var hits=new List<string>();
  Action<string> check=dir=>{
   try{
    if(!Local(dir))return;
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    dir=Path.GetFullPath(dir).TrimEnd('\\');
    if(IsGame(dir)&&!hits.Contains(dir,StringComparer.OrdinalIgnoreCase))hits.Add(dir);
   }catch{}
  };
  foreach(string key in new[]{@"HKEY_LOCAL_MACHINE\SOFTWARE\",@"HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\"}){
   check(Reg(key+@"Microsoft\Windows\CurrentVersion\Uninstall\Steam App 3656800","InstallLocation"));
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   roots.Add(Reg(key+@"Valve\Steam","InstallPath"));
  }
  roots.Add(Reg(@"HKEY_CURRENT_USER\Software\Valve\Steam","SteamPath"));
  roots.Add(Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ProgramFilesX86),"Steam"));
  foreach(var drive in DriveInfo.GetDrives()){
   try{
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    if(drive.DriveType!=DriveType.Fixed&&drive.DriveType!=DriveType.Removable)continue;
    foreach(string sub in new[]{"SteamLibrary","Steam",@"Program Files (x86)\Steam",@"Program Files\Steam","Games\\Steam","Games\\SteamLibrary"})
     roots.Add(Path.Combine(drive.Name,sub));
    foreach(string title in Titles)check(Path.Combine(drive.Name,title));
   }catch{}
  }
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  foreach(string root in roots.Where(Local).ToArray()){
   foreach(string sub in new[]{"steamapps","config"})
    foreach(string dir in Values(Path.Combine(root,sub,"libraryfolders.vdf"),@"path|\d+"))
     if(Local(dir))roots.Add(dir);
  }
  ScanLibraries(roots,check);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  return hits.OrderBy(x=>Path.GetFileName(x)).ToArray();
 }
 static void ScanLibraries(IEnumerable<string> roots,Action<string> check){
  foreach(string lib in roots.Where(Local)){
   string apps=Path.Combine(lib,"steamapps");
   foreach(string sub in Values(Path.Combine(apps,"appmanifest_3656800.acf"),"installdir").Concat(Titles)){
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    if(sub!="."&&sub!=".."&&sub.IndexOfAny(Path.GetInvalidFileNameChars())<0)check(Path.Combine(apps,"common",sub));
   }
  }
 }
 void Detect(){
  if(!detect.Enabled)return;
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  string before=path.Text;
  detect.Enabled=false;status.Text="正在查找 TSW 6 和 TSW 7…";
  var worker=new BackgroundWorker();
  worker.DoWork+=delegate(object sender,DoWorkEventArgs e){e.Result=FindGames();};
  worker.RunWorkerCompleted+=delegate(object sender,RunWorkerCompletedEventArgs e){
   worker.Dispose();
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   if(IsDisposed||Disposing)return;
   detect.Enabled=true;
   if(e.Error!=null){status.Text="自动查找失败，请手动浏览游戏目录。";return;}
   string[] games=(string[])e.Result;
   string current=path.Text;
   path.Items.Clear();path.Items.AddRange(games);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   if(games.Length==1&&current==before&&current.Length==0)path.SelectedIndex=0;else path.Text=current;
   status.Text=games.Length==0?"未找到 TSW 6 或 7，请浏览并选择含 WindowsNoEditor 的目录。":
    games.Length>1?"发现多个游戏目录，请下拉选择要操作的 TSW 6 或 TSW 7。":path.Text==games[0]?"已找到 "+Path.GetFileName(games[0]):"已保留手动输入，可从下拉列表选择检测结果。";
  };
  worker.RunWorkerAsync();
 }
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 readonly Label status=new Label{Name="status",Left=22,Top=117,Width=631,Height=29};
 readonly Button detect=new Button{Name="detect",Text="自动查找",Left=454,Top=149,Width=103,Height=32};
 readonly ComboBox path=new ComboBox{Name="path",Left=25,Top=151,Width=419,DropDownWidth=620};

 CheckBox lan=new CheckBox{Left=25,Top=194,Width=630,Text="允许局域网控制（允许 10.*、192.168.* 和本机 127.*，无需配对）"};
 const string GroupUrl="https://qm.qq.com/q/wohYqRYG1G";
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 readonly CheckBox agree=new CheckBox{Name="agree",Left=25,Top=307,Width=629,Height=57,Checked=false,Text="我确认我是免费获得该程序，仅用于学习用途，不从事任何非法行为。"};
 public static string Apply(string folder,bool network,bool remove,bool agreed){
 if(!remove&&!agreed)throw new InvalidOperationException("请先勾选免费获取及使用声明。");
 string w=Path.GetFullPath(Path.Combine(folder,@"WindowsNoEditor\TS2Prototype\Binaries\Win64"));
 if(!File.Exists(Path.Combine(w,"TrainSimWorld.exe")))throw new Exception("请选择包含 WindowsNoEditor 的 Train Sim World 6 或 7 根目录。");
 if(Process.GetProcessesByName("TrainSimWorld").Length>0||Process.GetProcessesByName("SignalDesk").Length>0)throw new Exception("请先退出游戏和桌面面板。");
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 string u=Path.Combine(w,"ue4ss"),dll=Path.Combine(w,"dwmapi.dll"),desk=Path.Combine(w,mod),mark=Path.Combine(desk,"installed.sha256");
 if(remove){
 if(!File.Exists(mark)||!File.Exists(dll)||File.ReadAllText(mark)!=Hash(dll))throw new Exception("未检测到本安装器安装的版本，或加载器已变更。未移动任何文件。");
 if(Directory.GetDirectories(Path.Combine(u,"Mods")).Any(d=>Path.GetFileName(d)!="shared"&&Path.GetFileName(d)!="SignalDesk"))throw new Exception("发现其他模组依赖 UE4SS，已停止卸载。");
 string backup=Path.Combine(w,"SignalDesk-disabled-"+DateTime.Now.ToString("yyyyMMddHHmmss"));
 Directory.CreateDirectory(backup);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 string off=Path.Combine(backup,"dwmapi.dll");
 File.Move(dll,off);
 try{Directory.Move(u,Path.Combine(backup,"ue4ss"));}catch{File.Move(off,dll);throw;}
 return "已卸载。原文件保留在以下目录，可在确认后删除。\n"+backup;
 }
 if(Directory.Exists(u)||File.Exists(dll))throw new Exception("检测到已有 UE4SS 或 dwmapi.dll，已停止以免覆盖。若由本程序安装，请先卸载。");
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if(w.Any(c=>c>127||"%!^".Contains(c))||w.Contains("]]")||w.Length>165)throw new Exception("当前 Lua 版请使用较短的英文游戏路径，避免 % ! ^ 和连续右方括号。");
 string stage=Path.Combine(w,"sd-"+Guid.NewGuid().ToString("N"));
 Directory.CreateDirectory(stage);
 try{
 using(var stream=BundleReader.Open())
 using(var zip=new ZipArchive(stream,ZipArchiveMode.Read))zip.ExtractToDirectory(stage);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 string temp=Path.Combine(stage,mod);
 if(network)File.WriteAllText(Path.Combine(temp,"lan.enabled"),"1");
 File.WriteAllText(Path.Combine(temp,"installed.sha256"),Hash(Path.Combine(stage,"dwmapi.dll")));
 Directory.Move(Path.Combine(stage,"ue4ss"),u);
 try{File.Move(Path.Combine(stage,"dwmapi.dll"),dll);}catch{Directory.Move(u,Path.Combine(stage,"ue4ss"));throw;}
 }finally{try{Directory.Delete(stage,true);}catch{}}
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 return "安装完成。启动游戏后访问 http://127.0.0.1:28761/\n桌面面板位于\n"+desk+@"\SignalDesk.exe";
 }
 static string Hash(string file){using(var h=System.Security.Cryptography.SHA256.Create())return Convert.ToBase64String(h.ComputeHash(File.ReadAllBytes(file)));}
 readonly Stopwatch introClock=new Stopwatch();
 readonly Timer introTimer=new Timer{Interval=15};
 Bitmap brand;
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 bool splash=true;
 static double Ease(double t){
  t=Math.Max(0,Math.Min(1,t));return t*t*t*(10+t*(-15+6*t));
 }
 void DrawBrand(Graphics g,double ms){
  double k=Ease((ms-900)/820);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  float w=(float)(400-244*k);
  float h=w*brand.Height/brand.Width;
  float x=(float)((ClientSize.Width-w)/2*(1-k)+24*k);
  float y=(float)((ClientSize.Height-h)/2*(1-k)+(ClientSize.Height-47-h/2)*k);
  g.InterpolationMode=System.Drawing.Drawing2D.InterpolationMode.HighQualityBicubic;
  g.PixelOffsetMode=System.Drawing.Drawing2D.PixelOffsetMode.HighQuality;
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  using(var attrs=new System.Drawing.Imaging.ImageAttributes()){
   var matrix=new System.Drawing.Imaging.ColorMatrix();
   matrix.Matrix33=(float)Ease(ms/360);
   attrs.SetColorMatrix(matrix);
   g.DrawImage(brand,Rectangle.Round(new RectangleF(x,y,w,h)),0,0,brand.Width,brand.Height,GraphicsUnit.Pixel,attrs);
  }
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 }
 protected override void OnPaint(PaintEventArgs e){
  base.OnPaint(e);
  if(brand!=null)DrawBrand(e.Graphics,splash?introClock.Elapsed.TotalMilliseconds:1800);
 }
 void Intro(){
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  DoubleBuffered=true;
  using(var stream=Assembly.GetExecutingAssembly().GetManifestResourceStream("brand"))
  using(var img=Image.FromStream(stream))brand=new Bitmap(img);
  foreach(Control item in Controls)item.Visible=false;
  introTimer.Tick+=delegate{
   if(introClock.ElapsedMilliseconds>=1720){
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    introTimer.Stop();splash=false;SuspendLayout();
    foreach(Control item in Controls)item.Visible=true;
    ResumeLayout(true);
   }
   Invalidate();
  };
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  Shown+=delegate{introClock.Start();introTimer.Start();};
  Disposed+=delegate{introTimer.Dispose();brand.Dispose();};
 }

 static string Firewall(string desk,bool remove){
  string exe=Path.GetFullPath(Path.Combine(desk,@"runtime\pythonw.exe"));
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  string name="SignalDesk LAN 28761 - "+new DirectoryInfo(desk).Parent.Parent.Parent.Parent.Parent.Parent.Parent.Name;
  string match=" name=\""+name+"\" program=\""+exe+"\" dir=in protocol=TCP localport=28761";
  string args="advfirewall firewall "+(remove?"delete rule":"add rule")+match;
  if(!remove)args+=" profile=private action=allow remoteip=10.0.0.0/8,192.168.0.0/16 enable=yes";
  try{
   var info=new ProcessStartInfo(Path.Combine(Environment.SystemDirectory,"netsh.exe"),args){UseShellExecute=true,Verb="runas",WindowStyle=ProcessWindowStyle.Hidden};
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   using(var process=Process.Start(info)){
    process.WaitForExit();
    if(process.ExitCode==0)return remove?"已移除对应的防火墙规则。":"已放行专用网络 TCP 28761。请在本机 WebUI 点击“局域网”查看地址。";
   }
  }catch(Win32Exception){}
  return remove?"未确认防火墙规则已删除，请检查 Windows 防火墙。":"防火墙未确认放行，请点击“修复局域网”并允许管理员授权。";
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 }
 Setup(){
 Text="SignalDesk   /   TSW 6 / 7 调度台";ClientSize=new Size(680,462);StartPosition=FormStartPosition.CenterScreen;Font=new Font("Microsoft YaHei UI",10);FormBorderStyle=FormBorderStyle.FixedDialog;MaximizeBox=false;
 BackColor=Color.White;ForeColor=Color.FromArgb(25,44,65);
 var banner=new Panel{Dock=DockStyle.Top,Height=99,BackColor=Color.FromArgb(241,246,250)};
 Controls.Add(banner);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 banner.Controls.Add(new Label{Left=22,Top=15,AutoSize=true,Text="免费发布！如果你花钱购买请立刻举报并退款！",ForeColor=Color.FromArgb(180,45,37),Font=new Font(Font.FontFamily,14,FontStyle.Bold)});
 var qq=new LinkLabel{Name="qq",Left=24,Top=57,AutoSize=true,Text="点我加入官方QQ群",LinkColor=Color.FromArgb(0,91,165),AccessibleDescription=GroupUrl};
 qq.LinkClicked+=delegate{try{Process.Start(new ProcessStartInfo(GroupUrl){UseShellExecute=true});}
 catch(Exception e){MessageBox.Show("浏览器未能打开，请访问 "+GroupUrl+"\n"+e.Message,"SignalDesk");}};
 banner.Controls.Add(qq);
 Controls.Add(status);Controls.Add(detect);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 detect.Click+=delegate{Detect();};
 Shown+=delegate{Detect();};
 path.TextChanged+=delegate{if(detect.Enabled)status.Text="游戏目录   ·   "+path.Text.TrimEnd((char)92,(char)47).Split((char)92,(char)47).Last();};
 Controls.Add(path);Controls.Add(lan);Controls.Add(agree);
 lan.Width=496;lan.Text="允许局域网控制（专用网络 10.*、192.168.*，需管理员放行）";
 var repair=new Button{Text="修复局域网",Left=528,Top=190,Width=126,Height=32};
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 Controls.Add(repair);
 repair.Click+=delegate{
  try{
   string root=path.Text.Trim().Trim('"');
   if(!Local(root)||!IsGame(root)||!agree.Checked||!lan.Checked)throw new Exception("请选择已安装的游戏并勾选局域网控制和使用声明。");
   string desk=Path.Combine(root,@"WindowsNoEditor\TS2Prototype\Binaries\Win64",mod);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   if(!File.Exists(Path.Combine(desk,"installed.sha256"))||!File.Exists(Path.Combine(desk,@"runtime\pythonw.exe")))throw new Exception("请先安装 SignalDesk。");
   File.WriteAllText(Path.Combine(desk,"lan.enabled"),"1");
   MessageBox.Show(Firewall(desk,false)+"\n旧版本如未生效，请重启游戏。","SignalDesk");
  }catch(Exception ex){MessageBox.Show(ex.Message,"SignalDesk");}
 };
 Controls.Add(new Label{Left=22,Top=234,Width=632,Height=58,ForeColor=Color.FromArgb(73,93,112),Text="请先关闭游戏。启动后自动联网获取远程配对码，可在本机网页关闭。\n远程控制需你同意。测试版可能崩溃，卸载时保留备份。"});
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 Controls.Add(new Panel{Left=25,Top=298,Width=630,Height=1,BackColor=Color.Gainsboro});
 var browse=new Button{Text="浏览",Left=564,Top=149,Width=90,Height=32};Controls.Add(browse);
 Controls.Add(new Label{Name="releaseInfo",Left=202,Top=427,Width=452,Height=24,TextAlign=ContentAlignment.MiddleRight,ForeColor=Color.FromArgb(73,93,112),Font=new Font(Font.FontFamily,9),Text="v2.2  ·  内部版本 1122  ·  发布日期 2026-12-27 10:34 UTC+9"});
 browse.Click+=delegate{using(var b=new FolderBrowserDialog{ShowNewFolderButton=false})if(b.ShowDialog()==DialogResult.OK)path.Text=b.SelectedPath;};
 foreach(bool remove in new[]{false,true}){
 var btn=new Button{Text=remove?"卸载并备份":"安装调度台",Name=remove?"remove":"install",Left=remove?356:512,Top=378,Width=142,Height=43,Enabled=remove};Controls.Add(btn);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if(!remove){
  btn.FlatStyle=FlatStyle.Flat;btn.FlatAppearance.BorderSize=0;
  btn.BackColor=Color.FromArgb(231,236,240);btn.ForeColor=Color.White;
  agree.CheckedChanged+=delegate{btn.Enabled=agree.Checked;btn.BackColor=agree.Checked?Color.FromArgb(0,112,105):Color.FromArgb(231,236,240);};
 }
 btn.Click+=delegate{try{string root=path.Text.Trim().Trim('"');if(!Path.IsPathRooted(root))throw new Exception("请先选择游戏目录。");
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 string desk=Path.Combine(root,@"WindowsNoEditor\TS2Prototype\Binaries\Win64",mod);
 bool manage=remove?File.Exists(Path.Combine(desk,"lan.enabled")):lan.Checked;
 string message=Apply(root,lan.Checked,remove,agree.Checked);
 if(manage)message+="\n\n"+Firewall(desk,remove);
 MessageBox.Show(message,"SignalDesk");
 if(!remove)Process.Start("explorer.exe","\""+Path.Combine(root,@"WindowsNoEditor\TS2Prototype\Binaries\Win64",mod)+"\"");
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 }catch(Exception e){MessageBox.Show(e.Message,"SignalDesk");}};
 }
 Intro();
 }
 [STAThread]static void Main(){Application.EnableVisualStyles();Application.Run(new Setup());}
}
