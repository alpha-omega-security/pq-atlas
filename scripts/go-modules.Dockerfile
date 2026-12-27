FROM python@sha256:df4a11766eb1fc814c2c6ee97f40f2b1344721187b8ba625cd4339577823c1c3
RUN apt-get update && apt-get install -y --no-install-recommends golang-go git openssl \
    && rm -rf /var/lib/apt/lists/*
COPY packaging_peer.py probe_debian_transports.py probe_go_modules.py /probe/
ENTRYPOINT ["python", "/probe/probe_go_modules.py"]
