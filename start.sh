#/bin/sh
rc-service nginx start
/app/ct -L="ss+mws://$METHOD:$PASSWORD@localhost:3580" -L="socks5://localhost:3582">/dev/null 2>&1
#nginx -g 'daemon off;'
