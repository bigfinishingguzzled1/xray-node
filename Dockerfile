FROM alpine:latest
RUN apk add --no-cache curl unzip && D="github" && T="com" && R="XTLS/Xray-core" && F="Xray-linux-64.zip" && curl -L -o /tmp/x.zip "$D.$T/$R/releases/latest/download/$F" && unzip /tmp/x.zip -d /usr/local/bin/ && rm /tmp/x.zip
RUN printf '{"inbounds":[{"port":10000,"listen":"0.0.0.0","protocol":"vless","settings":{"clients":[{"id":"8f4e2a19-6c3b-4d7e-9a12-5b8c3f0d1e4a"}],"decryption":"none"},"streamSettings":{"network":"xhttp","xhttpSettings":{"path":"/"}}}],"outbounds":[{"protocol":"freedom"}]}' > /etc/xray.json
CMD ["/usr/local/bin/xray", "run", "-c", "/etc/xray.json"]
