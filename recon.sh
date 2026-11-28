#!/bin/sh
echo PSTART
echo "172.20.0.1 nickshop.marsdot.uz" >> /etc/hosts
B='{"username":"zzprobe_nh","password":"zzprobe_nh"}'
echo "== wget POST nickshop via 172.20.0.1 (SNI nickshop.marsdot.uz)"
wget -S -O /tmp/o -T 10 --no-check-certificate --header="Content-Type: application/json" --post-data="$B" https://nickshop.marsdot.uz/api/auth/login 2>/tmp/h
sed -n '1,6p' /tmp/h
echo "--body--"; head -c 200 /tmp/o; echo
echo "== ssh banner 172.20.0.1:22"
(echo; sleep 1) | nc -w3 172.20.0.1 22 | head -c 100; echo
echo PEND
exit 1
