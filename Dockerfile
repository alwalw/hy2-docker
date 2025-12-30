FROM alpine:3.18

# 安装必要工具（curl、bash、openssl）
RUN apk add --no-cache curl bash openssl

# 下载最新 hy2.sh
RUN curl -Ls https://raw.githubusercontent.com/alwalw/tuic-hy2-node.js-python/main/hy2.sh -o /hy2.sh \
    && sed -i 's/\r$//' /hy2.sh \
    && chmod +x /hy2.sh

# 工作目录
WORKDIR /app

# 暴露 Hysteria2 默认端口（UDP）
EXPOSE 7777/udp

# 启动脚本
ENTRYPOINT ["/bin/bash", "/hy2.sh"]
CMD ["7777"]
