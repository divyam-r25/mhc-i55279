# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9200/dashboard?_cb=a1 /out
RUN sh -c 'echo PROBE_START; echo "==assets"; grep -oE "/assets/[A-Za-z0-9_.-]+" /out | sort -u | head -40; echo "==src"; grep -oE "src=\"[^\"]+\"" /out | head -20; echo "==urls"; grep -oE "https?://[^\" <>]+" /out | sort -u | head -40; echo "==int"; grep -oiE "internal[a-zA-Z0-9_/-]*" /out | sort -u | head -20; echo "==api"; grep -oE "/api/[A-Za-z0-9_/.-]+" /out | sort -u | head -60; echo ==TITLE; grep -oE "<title>[^<]*" /out; echo PROBE_END; exit 1'
