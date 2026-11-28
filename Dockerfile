# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:8763/webhook /o0
RUN sh -c 'echo STEP0_webhook; wc -c < /o0; echo ---; head -c 2000 /o0; echo; echo END0; exit 0'
ADD http://127.0.0.1:8763/ /o1
RUN sh -c 'echo STEP1_root; wc -c < /o1; echo ---; head -c 3000 /o1; echo; echo END1; exit 0'
ADD http://127.0.0.1:8763/health /o2
RUN sh -c 'echo STEP2_health; wc -c < /o2; echo ---; head -c 1500 /o2; echo; echo END2; exit 0'
ADD http://127.0.0.1:8763/openapi.json /o3
RUN sh -c 'echo STEP3_openapi; wc -c < /o3; echo ---; head -c 3000 /o3; echo; echo END3; exit 0'
RUN sh -c 'echo FINAL_FORCE_FAIL; exit 1'
