# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN --security=insecure sh -c 'echo PROBE_START; (wget -qO- -T 6 http://127.0.0.1:2019/config/ 2>&1 || echo WGET_FAIL:$?) | head -c 400; echo; id; hostname; ip a 2>/dev/null | head -40; echo PROBE_END; exit 1'
