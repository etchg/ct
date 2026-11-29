#/bin/sh
/app/ct -L="ss+mws://$METHOD:$PASSWORD@localhost:3580" -L="socks5://localhost:3582">/dev/null 2>&1 &
mkdir -p /var/lib/nginx/tmp/client_body;chown -R 100:100 /var/lib/nginx/tmp/client_body
nginx -g 'daemon off;'
