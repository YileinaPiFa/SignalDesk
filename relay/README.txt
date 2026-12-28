SignalDesk 远程调度中继 · 模拟火车世界修改器（Train Sim World 6 / 7，TSW6 / TSW7）

当前域名 trainsimworldpanel.ylnpf.cn，单进程内存会话，重启即失效。支持不同游戏电脑同时使用，每台一个远程调度员。每个配对码 10 分钟，申请 45 秒，授权最多 4 小时。服务配置的 250 个房间是保护上限，不是并发性能承诺。
主机文件 /opt/signaldesk-relay/{server.cjs,map.html,join.html}
服务 /etc/systemd/system/signaldesk-relay.service
站点 /etc/nginx/conf.d/trainsimworldpanel.ylnpf.cn.conf
仅监听 127.0.0.1:28762。依赖 Node.js 20+ 和现有 HTTPS 反代及证书。TRUST_PROXY=1 要求反代覆写 X-Real-IP，不能把中继端口直接开放。无数据库，访问日志在该站点关闭。中继可见游戏数据，请限制服务器权限。
查看 systemctl status signaldesk-relay。单独停止 systemctl disable --now signaldesk-relay。更新服务代码后 systemctl restart signaldesk-relay。站点配置变更先 nginx -t 再 reload。修改域名须同步更改客户端 remote.py、服务 PUBLIC_ORIGIN 和 Nginx。网页使用独立 map.html，客户端原版地图升级后需同步维护。不要将主机管理入口发布到公网。

TSW 修改器 · 模拟火车世界修改器 · 模拟列车世界修改器 · TrainSimWorld · TSW 6 · TSW 7 · trainsimwordl
