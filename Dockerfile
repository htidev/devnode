FROM node:24-trixie
RUN curl -fsSLO https://download.docker.com/linux/debian/dists/trixie/pool/stable/amd64/docker-ce-cli_28.5.1-1~debian.13~trixie_amd64.deb \
    && dpkg -i docker-ce-cli_28.5.1-1~debian.13~trixie_amd64.deb \
    && rm docker-ce-cli_28.5.1-1~debian.13~trixie_amd64.deb \
    && apt-get update && apt-get install -y \
    git \
    openssh-client \
    g++ \
    make \
    python3-pip \
    nano \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app/dev
RUN npm install -g pnpm tsx typescript
ENV PATH /app/node_modules/.bin:$PATH
