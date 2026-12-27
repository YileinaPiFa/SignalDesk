// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
using System;
using System.IO;
using System.Security.Cryptography;
using System.Reflection;
internal static class BundleReader {
 internal static MemoryStream Open(){
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  using(var source=Assembly.GetExecutingAssembly().GetManifestResourceStream("files"))
  using(var data=new MemoryStream()){
   source.CopyTo(data);
   return Decode(data.ToArray());
  }
 }
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 internal static MemoryStream Decode(byte[] data){
  int n=data.Length-32;
  if(n<32 || n%16!=0) throw new InvalidDataException("安装包损坏");
  using(var h=new HMACSHA256(BundleKeys.Auth)){
   byte[] tag=h.ComputeHash(data,0,n);
   int mismatch=0;
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   for(int i=0;i<32;i++) mismatch|=tag[i]^data[n+i];
   if(mismatch!=0) throw new InvalidDataException("安装包校验失败");
  }
  using(var aes=Aes.Create()){
   byte[] iv=new byte[16];
   Buffer.BlockCopy(data,0,iv,0,16);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   using(var dec=aes.CreateDecryptor(BundleKeys.Key,iv))
    return new MemoryStream(dec.TransformFinalBlock(data,16,n-16),false);
  }
 }
#if PACK
 public static void Main(){
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  byte[] src=File.ReadAllBytes("dist/files.zip");
  using(var aes=Aes.Create())
  using(var enc=aes.CreateEncryptor(BundleKeys.Key,aes.IV))
  using(var h=new HMACSHA256(BundleKeys.Auth))
  using(var buf=new MemoryStream()){
   byte[] cipher=enc.TransformFinalBlock(src,0,src.Length);
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   buf.Write(aes.IV,0,16);
   buf.Write(cipher,0,cipher.Length);
   byte[] tag=h.ComputeHash(buf.ToArray());
   buf.Write(tag,0,tag.Length);
   byte[] data=buf.ToArray();
   using(var test=Decode(data)){
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    if(!System.Linq.Enumerable.SequenceEqual(src,test.ToArray())) throw new InvalidDataException();
   }
   File.WriteAllBytes("dist/files.bin",data);
   data[20]^=1;
   try { Decode(data); throw new Exception("Integrity test failed"); }
   catch(InvalidDataException){}
// 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  }
 }
#endif
}
