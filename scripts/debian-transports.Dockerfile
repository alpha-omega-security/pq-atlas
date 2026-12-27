FROM python@sha256:df4a11766eb1fc814c2c6ee97f40f2b1344721187b8ba625cd4339577823c1c3 AS python
FROM rust@sha256:df62ac7989cb1de3fe91497ed50fdb5148534baafcb75bdabef0a5f7b965f7a2
COPY --from=python /usr/local/ /usr/local/
RUN apt-get update && apt-get install -y --no-install-recommends cargo curl git \
    && rm -rf /var/lib/apt/lists/*
RUN rustup toolchain install "$(/usr/bin/cargo --version | cut -d' ' -f2)" --profile minimal
ENV PQ_DEBIAN_TRANSPORTS_IMAGE=1
COPY packaging_peer.py probe_debian_transports.py /probe/
ENTRYPOINT ["/usr/local/bin/python3", "/probe/probe_debian_transports.py"]
