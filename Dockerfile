# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9999/zz1 /o0
ADD http://127.0.0.1:9999/zz2 /o1
ADD http://127.0.0.1:9999/zz3 /o2
ADD http://127.0.0.1:9999/zz4 /o3
ADD http://127.0.0.1:9999/zz5 /o4
ADD http://127.0.0.1:9999/zz6 /o5
