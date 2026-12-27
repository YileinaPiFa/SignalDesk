// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
using System;
using System.IO;
using System.Drawing;
using System.Windows.Forms;
using System.Linq;
using System.Text;
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
class Desk:Form {
 static readonly string dir=AppDomain.CurrentDomain.BaseDirectory;
 class Smooth:ListView{public Smooth(){DoubleBuffered=true;}}
 ListView list=new Smooth{View=View.Details,FullRowSelect=true,HideSelection=false,MultiSelect=false};
 TextBox search=new TextBox();
 Label status=new Label{ForeColor=Color.Teal};
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 NumericUpDown num=new NumericUpDown();
 class Radar:Panel{public Radar(){DoubleBuffered=true;BackColor=Color.FromArgb(20,39,55);}}
 Radar map=new Radar();
 ComboBox filter=new ComboBox{DropDownStyle=ComboBoxStyle.DropDownList},range=new ComboBox{DropDownStyle=ComboBoxStyle.DropDownList};
 Label counts=new Label();
 int Radius{get{return new[]{150,50,300,1000,500}[range.SelectedIndex];}}
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 bool XY(string[] r,out Point p){
 p=Point.Empty;int x,y;
 if(r.Length<14||!int.TryParse(r[12],out x)||!int.TryParse(r[13],out y)||Math.Sqrt((double)x*x+(double)y*y)>Radius)return false;
 p=new Point(180+x*159/Radius,180+y*159/Radius);return true;
 }
 string[][] tracks=new string[0][];
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 ComboBox speed=new ComboBox{DropDownStyle=ComboBoxStyle.DropDownList};
 DateTime due=DateTime.MinValue,hold=DateTime.MinValue;
 bool auto;
 void Rails(Graphics g){
 float k=159f/(100*Radius);
 var state=g.Save();
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 using(var clip=new System.Drawing.Drawing2D.GraphicsPath())
 using(var edge=new Pen(Color.FromArgb(151,183,197),Radius<=150?3f:1.6f))
 using(var fill=new Pen(Color.FromArgb(49,97,118),Radius<=150?1.6f:.7f)){
 clip.AddEllipse(21,21,318,318);g.SetClip(clip);
 foreach(var r in tracks){
 var a=Array.ConvertAll(r.Skip(1).ToArray(),s=>float.Parse(s,System.Globalization.CultureInfo.InvariantCulture)*k);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 float x=180+a[0],y=180+a[1],u=180+a[2],v=180+a[3];
 if(Math.Min(x,u)>380||Math.Min(y,v)>380||Math.Max(x,u)<-20||Math.Max(y,v)<-20)continue;
 foreach(var pen in new[]{edge,fill})g.DrawBezier(pen,x,y,x+a[4]/3,y+a[5]/3,(u+2*x+a[4])/3,(v+2*y+a[5])/3,u,v);
 }
 }g.Restore(state);
 }
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 void Draw(object sender,PaintEventArgs ev){
 var g=ev.Graphics;g.SmoothingMode=System.Drawing.Drawing2D.SmoothingMode.AntiAlias;
 using(var pen=new Pen(Color.FromArgb(57,85,100))){
 for(int rad=53;rad<=159;rad+=53)g.DrawEllipse(pen,180-rad,180-rad,rad*2,rad*2);
 g.DrawLine(pen,180,21,180,339);g.DrawLine(pen,21,180,339,180);}
 Rails(g);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 g.DrawString(Radius+" m",Font,Brushes.LightSteelBlue,8,6);
 g.DrawString("玩家居中",Font,Brushes.LightSteelBlue,279,6);
 g.FillEllipse(Brushes.White,176,176,8,8);
 Point p,selected=Point.Empty;string label="";
 foreach(ListViewItem item in list.Items){
 var r=(string[])item.Tag;if(!XY(r,out p))continue;
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if(r[0]=="J")g.FillRectangle(r[3]=="JunctionLeverUnlocked"?Brushes.DeepSkyBlue:Brushes.Gray,p.X-4,p.Y-4,9,9);
 else g.FillEllipse(r[3]=="Stop"?Brushes.Tomato:r[3]=="Approach"?Brushes.Gold:r[3]=="Clear"?Brushes.SpringGreen:Brushes.Gray,p.X-5,p.Y-5,10,10);
 if(item.Selected){selected=p;label=item.SubItems[2].Text+"   "+item.Text;}
 }
 if(label!=""){g.DrawEllipse(Pens.White,selected.X-9,selected.Y-9,18,18);g.DrawString(label,Font,Brushes.White,7,336);}
 }
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 void Pick(object sender,MouseEventArgs ev){
 var hit=new System.Collections.Generic.List<ListViewItem>();double best=144;
 foreach(ListViewItem item in list.Items){Point p;if(!XY((string[])item.Tag,out p))continue;
 double d=Math.Pow(p.X-ev.X,2)+Math.Pow(p.Y-ev.Y,2);
 if(d<best){hit.Clear();best=d;}if(d==best)hit.Add(item);}
 if(hit.Count==0)return;
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 var choice=hit[(hit.FindIndex(i=>i.Selected)+1)%hit.Count];choice.Selected=true;choice.EnsureVisible();list.Focus();
 }
 Timer tick=new Timer{Interval=60};
 string[][] data=new string[0][];
 string next="";
 string world="",ticket="",expect="",key="",fieldId="";
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 int field,wait;
 long lastRequest;
 T At<T>(T c,int x,int y,int w,int h) where T:Control {Controls.Add(c);c.SetBounds(x,y,w,h);return c;}
 Button Btn(string s,int x,int y,int w,Action f){
 var b=At(new Button{Text=s},x,y,w,36);b.Click+=delegate{if(ticket==""||auto) f();};return b;
 }
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 Desk(){
 Text="TSW 6  |  信号与道岔调度台";Font=new Font("Microsoft YaHei UI",10);
 ClientSize=new Size(1206,535);StartPosition=FormStartPosition.CenterScreen;FormBorderStyle=FormBorderStyle.FixedSingle;MaximizeBox=false;
 At(new Label{Text="查找编号"},16,20,78,26);At(search,96,16,176,30);
 filter.Items.AddRange(new object[]{"全部类型","仅信号","仅道岔"});filter.SelectedIndex=0;At(filter,285,15,102,30);
 range.Items.AddRange(new object[]{"150 米内","50 米内","300 米内","1 公里内","不限距离"});range.SelectedIndex=0;At(range,397,15,112,30);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 At(counts,830,19,360,30);At(map,830,58,360,360);map.Paint+=Draw;map.MouseClick+=Pick;
 At(new Label{Text="● 信号机    ■ 道岔    ○ 选中目标    白点为你\n\n点击图标选中，再使用左侧按钮。固定方向。\n轨道为近似线形。不限距离时图示半径 500 米。"},830,430,362,102);
 KeyPreview=true;KeyDown+=delegate(object s,KeyEventArgs e){if(e.KeyCode==Keys.F5&&(ticket==""||auto))Scan();};
 At(new CheckBox{Text="窗口置顶"},518,15,98,30).CheckedChanged+=delegate(object s,EventArgs e){TopMost=((CheckBox)s).Checked;};
 speed.Items.AddRange(new object[]{"自适应","每 0.4 秒","每 0.7 秒","每 1.5 秒","每 3 秒","仅手动"});speed.SelectedIndex=0;At(speed,615,15,119,30);
 Btn("刷新",742,10,72,Scan);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 At(list,16,58,798,355);
 list.Columns.Add("距离 ↑",78);list.Columns.Add("类型",58);list.Columns.Add("设备编号",244);list.Columns.Add("状态",98);list.Columns.Add("进路 / 岔位",110);list.Columns.Add("显示编号 / 详情",181);
 list.SelectedIndexChanged+=delegate{map.Invalidate();};
 Btn("红 · 停车",16,426,95,()=>Act("aspect","Stop")).ForeColor=Color.Firebrick;
 Btn("黄 · 注意",117,426,95,()=>Act("aspect","Approach")).ForeColor=Color.DarkGoldenrod;
 Btn("绿 · 通行",218,426,95,()=>Act("aspect","Clear")).ForeColor=Color.SeaGreen;
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 Btn("还原灯色",319,426,96,()=>Act("restore","0"));
 At(num,435,431,60,28);Btn("设置进路",500,426,102,()=>Act("route",num.Value.ToString()));
 Btn("切换道岔",639,426,175,()=>Act("toggle","0"));
 At(status,16,472,800,27);At(new Label{Text="自由驾驶测试版   ·   灯色不代表进路已开通   ·   进路和岔位从 0 开始   ·   切换线路后请刷新"},16,502,800,28);
 search.TextChanged+=delegate{Render();};filter.SelectedIndexChanged+=delegate{Render();};range.SelectedIndexChanged+=delegate{Render();if(ticket==""||auto)Scan();};
 tick.Tick+=Poll;Shown+=delegate{Scan();};tick.Start();
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 }
 static string Zh(string s){switch(s){case "Clear":return "通行";case "Approach":return "注意";case "Stop":return "停车";case "JunctionLeverUnlocked":return "未锁定";case "Moving":return "转换中";default:return s;}}
 string signature="";
 void Render(){
 string now=key+"|"+search.Text+"|"+filter.SelectedIndex+"|"+range.SelectedIndex+"|"+String.Join("\n",data.Select(r=>String.Join("\t",r)));if(now==signature){map.Invalidate();return;}signature=now;
 int top=list.TopItem==null?0:list.TopItem.Index;list.BeginUpdate(); list.Items.Clear();
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 foreach(var r in data){
 if(range.SelectedIndex!=4&&(r[9]=="-1"||int.Parse(r[9])>Radius))continue;
 if(filter.SelectedIndex==1&&r[0]!="S"||filter.SelectedIndex==2&&r[0]!="J" || (r[2]+" "+r[8]+" "+r[1]).IndexOf(search.Text.Trim(),StringComparison.OrdinalIgnoreCase)<0)continue;
 var item=list.Items.Add(new ListViewItem(new[]{r[9]=="-1"?"—":r[9]+" 米",r[0]=="S"?"信号":"道岔",r[2].Replace("/false","").Replace("/true"," 手动"),Zh(r[3]),(r[4]=="-1"?"—":r[4])+" / 共"+r[5],r[8]+" "+r[6]}));item.Tag=r;
 if(r[1]==key){item.Selected=true;item.EnsureVisible();}
 }
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 list.EndUpdate();if(top>0&&top<list.Items.Count)list.TopItem=list.Items[top];counts.Text="轨道 "+tracks.Length+" 段   /   设备 "+list.Items.Count+" 项   ·   "+DateTime.Now.ToString("HH:mm:ss");map.Invalidate();
 }
 void Scan(){auto=false;if(list.SelectedItems.Count>0)key=((string[])list.SelectedItems[0].Tag)[1];expect="";Send("scan 0 0 0");}
 void Act(string act,string arg){
 if(list.SelectedItems.Count==0){status.Text="请先选中一行。";return;}
 var r=(string[])list.SelectedItems[0].Tag;key=r[1];fieldId=r[2];field=3;
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if(act=="toggle"){
 if(r[0]!="J"||r[3]!="JunctionLeverUnlocked"||r[5]!="2"){status.Text="请选择未锁定的两位道岔。";return;}
 field=4;arg=r[4];expect=arg=="0"?"1":"0";
 }else if(act=="route"){
 if(r[0]!="S"||num.Value>=int.Parse(r[5])){status.Text="请选择信号，进路编号须小于总数。";return;}
 field=4;expect=arg;
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 }else{
 if(!r[7].Contains((act=="restore"?act:arg)+",")){status.Text="此项不可用，可能编号重复、没有对应灯色或没有还原记录。";return;}
 expect=act=="restore"?"*":arg;
 }
 auto=false;hold=DateTime.Now.AddSeconds(5);Send(act+" "+key+" "+arg+" "+world);
 }
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 string[] received;
 const string endpoint="http://127.0.0.1:28761/native";
 void Send(string msg){
 try{lastRequest=Math.Max(lastRequest+1,(DateTime.UtcNow.Ticks-621355968000000000L)/10000);ticket=lastRequest.ToString();wait=0;
 received=null;string current=ticket;
 var client=new System.Net.WebClient{Proxy=null,Encoding=Encoding.UTF8};client.Headers["X-Desk"]="1";
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 client.UploadStringCompleted+=delegate(object sender,System.Net.UploadStringCompletedEventArgs e){
 client.Dispose();if(ticket!=current)return;
 if(e.Error!=null){ticket="";status.Text="本地服务未连接，请打开 SignalDesk-Web.cmd";due=DateTime.Now.AddSeconds(2);return;}
 received=e.Result.TrimEnd().Split('\n');
 if(!IsDisposed&&IsHandleCreated&&speed.SelectedIndex==0){
 Poll(this,EventArgs.Empty);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if(ticket=="" && due<=DateTime.Now)BeginInvoke(new Action(()=>{if(!IsDisposed&&ticket=="")Poll(this,EventArgs.Empty);}));
 }
 };client.UploadStringAsync(new Uri(endpoint),current+" "+msg);if(!auto)status.Text="等待游戏回读…";}
 catch(Exception e){ticket="";status.Text=e.Message;}
 }
 void Poll(object sender,EventArgs args){
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if(ticket=="pending"){if(++wait>=0)Send(next);return;}
 if(ticket==""){
 if(speed.SelectedIndex<5&&DateTime.Now>=due&&WindowState!=FormWindowState.Minimized){
 auto=true;expect="";int ms=new[]{0,400,700,1500,3000}[speed.SelectedIndex];
 due=DateTime.Now.AddMilliseconds(ms);
 Send(range.SelectedIndex==4?"scan 0 0 0":"live 0 "+Radius+" 0");
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 }return;
 }
 if(auto&&Control.MouseButtons!=MouseButtons.None)return;
 if(++wait>160){due=DateTime.Now.AddSeconds(3);ticket="";status.Text="游戏无响应，请进入线路后刷新，检查当前状态。";return;}
 if(wait<0)return;
 try{
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 var lines=received;if(lines==null)return;
 if(lines.Length<2||lines.Last()!="END"||!lines[0].StartsWith(ticket+"\t"))return;
 ticket="";var h=lines[0].Split('\t');
 if(h[2]=="SENT"){auto=false;next="scan 0 0 0";ticket="pending";wait=-20;return;}
 if(h[2]!="READ"){due=DateTime.Now.AddSeconds(3);status.Text="操作未确认，请刷新。"+h.Last().Split(':').Last();return;}
 if(h.Length>4)Text="TSW 6  |  信号与道岔调度台     "+(speed.SelectedIndex==0?"自适应  ·  ":"")+"采样 "+h[4]+" ms";
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 var same=h[1]==world;world=h[1];
 tracks=lines.Where(l=>l.StartsWith("T\t")).Select(l=>l.Split('\t')).Where(r=>r.Length==7).ToArray();
 data=lines.Skip(1).Select(l=>l.Split('\t')).Where(r=>r.Length>=10).OrderBy(r=>r[9]=="-1"?int.MaxValue:int.Parse(r[9])).ToArray();
 if(!same)key="";else if(expect==""&&list.SelectedItems.Count>0)key=((string[])list.SelectedItems[0].Tag)[1];Render();var t=data.FirstOrDefault(r=>r[1]==key&&r[2]==fieldId);
 if(!auto||DateTime.Now>hold)status.Text=expect==""?"已读取 "+data.Count(r=>r[0]=="S")+" 个信号，"+data.Count(r=>r[0]=="J")+" 组道岔。按与玩家的距离排序。":
 !same||t==null?"目标已变化，请刷新。":fieldId+"  ·  "+(expect=="*"?"当前回读":expect==t[field]?"已确认":"未达到目标，当前回读")+"  "+Zh(t[field]);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 }catch(IOException){}catch(Exception e){ticket="";status.Text=e.Message;}
 }
 [STAThread]static void Main(string[] args){Application.EnableVisualStyles();var desk=new Desk();
 if(args.Length==1&&args[0]=="--test"){
 try{desk.data=File.ReadAllLines(@"work\live.tsv").Skip(1).Select(l=>l.Split('\t')).Where(r=>r.Length>=14).OrderBy(r=>r[9]=="-1"?int.MaxValue:int.Parse(r[9])).ToArray();
 desk.tracks=File.ReadAllLines(@"work\live.tsv").Where(l=>l.StartsWith("T\t")).Select(l=>l.Split('\t')).ToArray();var lh=desk.list.Handle;var mh=desk.map.Handle;desk.Render();
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 foreach(int f in new[]{0,1,2}){desk.filter.SelectedIndex=f;if(desk.list.Items.Count==0)throw new Exception("empty");
 var row=(string[])desk.list.Items[0].Tag;Point pt;if(!desk.XY(row,out pt))throw new Exception("xy");
 desk.Pick(null,new MouseEventArgs(MouseButtons.Left,1,pt.X,pt.Y,0));
 if(desk.list.SelectedItems.Count!=1)throw new Exception("selection");
 Console.WriteLine(f+" "+desk.list.Items.Count+" "+row[2]+" "+row[9]);}
 using(var img=new Bitmap(360,360)){desk.filter.SelectedIndex=0;desk.map.DrawToBitmap(img,desk.map.ClientRectangle);img.Save(@"work\radar.png",System.Drawing.Imaging.ImageFormat.Png);} }catch(Exception e){Console.WriteLine(e.Message);Environment.ExitCode=1;}return;}
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 bool first;using(var guard=new System.Threading.Mutex(true,"Local\\SignalDeskTSW6",out first)){if(first){
 try{using(var wc=new System.Net.WebClient{Proxy=null})wc.DownloadString("http://127.0.0.1:28761/health");}
 catch{var path=Path.Combine(AppDomain.CurrentDomain.BaseDirectory,@"WebUI\desk.py");
 System.Diagnostics.Process.Start(new System.Diagnostics.ProcessStartInfo(Path.Combine(dir,"runtime","pythonw.exe"),"\""+path+"\" --silent"){UseShellExecute=false,CreateNoWindow=true});System.Threading.Thread.Sleep(700);}
 Application.Run(desk);}}}
}
