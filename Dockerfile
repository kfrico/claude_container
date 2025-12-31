FROM debian:13

ENV PATH=/usr/local/go/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:$PATH

# 基本工具
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl jq xz-utils git build-essential wget \
 && rm -rf /var/lib/apt/lists/*

# go1.23.4
RUN wget https://go.dev/dl/go1.23.4.linux-arm64.tar.gz && tar -C /usr/local -xzf go1.23.4.linux-arm64.tar.gz && rm go1.23.4.linux-arm64.tar.gz

# node v22.20.0
RUN curl -fsSL https://nodejs.org/dist/v22.20.0/node-v22.20.0-linux-arm64.tar.xz \
 | tar -xJ --strip-components=1 -C /usr/local

RUN go version && node -v && npm -v

CMD ["tail", "-f", "/dev/null"]
