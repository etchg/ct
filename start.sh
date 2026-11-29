#/bin/sh
/app/ct -L="ss+mws://$METHOD:$PASSWORD@localhost:3580" -L="socks5://localhost:3582">/dev/null 2>&1 &
nginx -g 'daemon off;pid /var/lib/nginx/tmp/nginx.pid;'
