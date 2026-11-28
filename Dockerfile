# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:2019/config/ /cfg
RUN sh -c 'echo PROBE_START; echo CFG=$(wc -c </cfg); grep -o "127.0.0.1:[0-9]*" /cfg | sort -u | tr "\n" " "; echo; echo PROBE_END; exit 1'
