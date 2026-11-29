FROM alpine:latest

ENV METHOD=aes-128-gcm PASSWORD=Abc123456
ENV PORT=80

ADD * /app/
RUN apk add --no-cache curl \
  && apk add --no-cache nginx \
  && mv /app/default.conf /etc/nginx/http.d \
  && chmod a+x app/ct /app/start.sh \
  && rm /app/Dockerfile
RUN mkdir -p /var/lib/nginx/tmp /var/log/nginx /run/nginx \
    && chown -R nginx:nginx /var/lib/nginx /var/log/nginx /run/nginx \
    && chmod -R 777 /var/lib/nginx /var/log/nginx /run/nginx
RUN mkdir -p /var/lib/nginx/tmp/client_body /var/lib/nginx/tmp/proxy /var/lib/nginx/tmp/fastcgi /var/lib/nginx/tmp/uwsgi /var/lib/nginx/tmp/scgi \
    && chown -R 100 /var/lib/nginx/tmp/client_body /var/lib/nginx/tmp/proxy /var/lib/nginx/tmp/fastcgi /var/lib/nginx/tmp/uwsgi /var/lib/nginx/tmp/scgi \
    && chmod -R 777 /var/lib/nginx/tmp/client_body /var/lib/nginx/tmp/proxy /var/lib/nginx/tmp/fastcgi /var/lib/nginx/tmp/uwsgi /var/lib/nginx/tmp/scgi

WORKDIR /app
EXPOSE $PORT
CMD exec /app/ct -L="ss+mws://$METHOD:$PASSWORD@localhost:$PORT" -L="socks5://localhost:3582">/dev/null 2>&1
