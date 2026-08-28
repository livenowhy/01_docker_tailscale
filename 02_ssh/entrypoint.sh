#!/bin/sh
# 后台启动 tailscaled
/usr/local/bin/containerboot &

# 前台运行 sshd 保持容器存活
exec /usr/sbin/sshd -D
