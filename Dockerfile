# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN sh -c 'echo PROBE_START; for t in 172.20.0.8:8080 172.20.0.8:9306 172.20.0.4:5432 172.20.0.1:2019 172.20.0.1:80 172.20.0.1:443; do echo "== TCP $t"; nc -w3 -z ${t%:*} ${t#*:} 2>&1 && echo OPEN || echo CLOSED:$?; done; echo "== HTTP nickshop"; (wget -qO- -T 6 http://172.20.0.8:8080/api/products 2>&1 || echo FAIL:$?) | head -c 400; echo; echo "== HTTP caddyadmin"; (wget -qO- -T 6 http://127.0.0.1:2019/config/ 2>&1 || echo FAIL:$?) | head -c 200; echo; echo PROBE_END; exit 1'
