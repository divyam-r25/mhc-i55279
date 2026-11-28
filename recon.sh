#!/bin/sh
echo PSTART
R=""
for p in 22 2019 5432 9306 9200 80 443; do
  if nc -w2 -z 172.20.0.1 $p 2>/dev/null; then R="$R ${p}=O"; else R="$R ${p}=C"; fi
done
echo "PORTS:$R"
B='{"username":"zzprobe_nh","password":"zzprobe_nh"}'
L=${#B}
echo "== POST nickshop via 172.20.0.1:443"
{ printf 'POST /api/auth/login HTTP/1.1\r\nHost: nickshop.marsdot.uz\r\nContent-Type: application/json\r\nContent-Length: %s\r\nConnection: close\r\n\r\n%s' "$L" "$B"; } | timeout 10 openssl s_client -quiet -connect 172.20.0.1:443 -servername nickshop.marsdot.uz 2>/dev/null | sed -n '1,9p'
echo PEND
exit 1
