# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:27017/serverStatus /out
RUN sh -c 'echo ZBODYZ; head -c 400 /out 2>&1; echo; echo ZENDZ; exit 1'
