FROM debian:stable-slim

# 安装必要工具
RUN apt update && apt install -y curl bash && apt clean

# 下载最新 hy2.sh
RUN curl -Ls https://raw.githubusercontent.com/alwalw/tuic-hy2-node.js-python/main/hy2.sh -o /hy2.sh \
    && sed -i 's/\r$//' /hy2.sh \
    && chmod +x /hy2.sh

# 暴露 Hysteria2 默认端口（UDP）
EXPOSE 7777/udp

# 启动容器时执行 hy2.sh
ENTRYPOINT ["/hy2.sh"]
CMD ["7777"]
