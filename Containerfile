FROM debian:trixie

RUN apt-get update && \
    apt-get install -y --no-install-recommends curl ca-certificates gcc && \
    rm -rf /var/lib/apt/lists/* && \
    useradd -m -u 1000 -U -G video user

USER user
WORKDIR /home/user

RUN curl -fsSL https://lmstudio.ai/install.sh | bash

ENV PATH="/home/user/.lmstudio/bin:$PATH"
ENV LMS_SERVER_PORT=1234
ENV LMS_SERVER_BIND=127.0.0.1

VOLUME ["/home/user/.lmstudio/models"]

CMD ["bash", "-c", "lms server start --port $LMS_SERVER_PORT --bind $LMS_SERVER_BIND; exec bash"]
