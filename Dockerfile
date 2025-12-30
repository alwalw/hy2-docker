FROM debian:stable-slim

# install
RUN apt update && apt install -y curl bash && apt clean

# download hy2.sh
RUN curl -Ls https://raw.githubusercontent.com/alwalw/tuic-hy2-node.js-python/main/hy2.sh -o /hy2.sh \
    && sed -i 's/\r$//' /hy2.sh \
    && chmod +x /hy2.sh

# UDP Port
EXPOSE 7777/udp

# auto hy2.sh
ENTRYPOINT ["/hy2.sh"]
CMD ["7777"]
