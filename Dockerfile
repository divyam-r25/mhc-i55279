# syntax=docker/dockerfile:1
FROM alpine:3.20
COPY recon.sh /recon.sh
RUN sh /recon.sh
