# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9364/ /out
RUN sh -c 'echo BODYMARK; head -c 900 /out 2>&1; echo; echo ENDMARK; exit 1'
