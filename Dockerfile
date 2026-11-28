# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9395/ /out
RUN sh -c 'echo ---BODY---; head -c 1500 /out 2>&1; echo; echo ---END---; exit 1'
