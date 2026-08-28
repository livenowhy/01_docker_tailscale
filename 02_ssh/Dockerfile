FROM crpi-8kvyt6flnal17nk5.cn-beijing.personal.cr.aliyuncs.com/liveno/tailscale:latest
LABEL description="基于 tailscale:latest 制作可以ssh登录的镜像"

RUN apk add --no-cache openssh && \
    rm -rf /var/cache/apk/*


# 允许 root 密码登录（追加比 sed 更稳，兼容默认无注释的情况）
RUN echo "PermitRootLogin yes" >> /etc/ssh/sshd_config && \
    echo "PasswordAuthentication yes" >> /etc/ssh/sshd_config && \
    echo "Port 22" >> /etc/ssh/sshd_config

# 生成 host key（DSA 已废弃，仅保留三种）
RUN ssh-keygen -t rsa     -P "" -f /etc/ssh/ssh_host_rsa_key && \
    ssh-keygen -t ecdsa   -P "" -f /etc/ssh/ssh_host_ecdsa_key && \
    ssh-keygen -t ed25519 -P "" -f /etc/ssh/ssh_host_ed25519_key

RUN echo "root:password" | chpasswd

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 22
ENTRYPOINT ["/entrypoint.sh"]

# crpi-8kvyt6flnal17nk5.cn-beijing.personal.cr.aliyuncs.com/liveno/tailscale:ssh
# notes: 该镜像是公开镜像-不得存放任何敏感信息