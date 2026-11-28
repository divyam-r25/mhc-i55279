# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9999/health /o1
RUN sh -c 'echo STEP1_OK; wc -c < /o1; head -c 300 /o1; echo; echo S1END'
ADD http://127.0.0.1:9999/zzz_definitely_404 /o2
RUN sh -c 'echo STEP2_OK; wc -c < /o2; echo S2END'
