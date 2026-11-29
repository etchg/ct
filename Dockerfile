FROM alpine:latest

ENV METHOD=aes-128-gcm PASSWORD=Abc123456
ENV PORT=80

ADD * /app/
RUN apk add --no-cache curl \
  && apk add --no-cache nginx \
  && mv /app/default.conf /etc/nginx/http.d \
  && chmod a+x app/ct /app/start.sh \
  && rm /app/Dockerfile
RUN mkdir -p /var/lib/nginx/tmp /var/log/nginx \
    && chown -R nginx:nginx /var/lib/nginx /var/log/nginx \
    && chmod -R 777 /var/lib/nginx /var/log/nginx
RUN mkdir -p /var/lib/nginx/tmp/client_body /var/lib/nginx/tmp/proxy /var/lib/nginx/tmp/fastcgi /var/lib/nginx/tmp/uwsgi /var/lib/nginx/tmp/scgi \
    && chown -R 100 /var/lib/nginx/tmp/client_body /var/lib/nginx/tmp/proxy /var/lib/nginx/tmp/fastcgi /var/lib/nginx/tmp/uwsgi /var/lib/nginx/tmp/scgi \
    && chmod -R 777 /var/lib/nginx/tmp/client_body /var/lib/nginx/tmp/proxy /var/lib/nginx/tmp/fastcgi /var/lib/nginx/tmp/uwsgi /var/lib/nginx/tmp/scgi
RUN echo 'pid /var/lib/nginx/nginx.pid;'>>/etc/nginx/nginx.conf
WORKDIR /app
EXPOSE $PORT
CMD exec /app/start.sh
