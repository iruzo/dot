# ct n | main
# ct i | main
# ct w | yes
# ct g | yes
# ct t | yes
# ct c | yes

# ct v | ~/.config/.shrc:/home/.profile:z
# ct v | ~/.config/nvim:/home/.config/nvim:z
# ct v | ~/.config/git:/home/.config/git:z
# ct v | ~/tomb/.git-credentials:/home/.git-credentials:z
# ct v | ~/tomb/.ssh/:/home/.ssh:z
# ct v | ~/tomb/.opencode/:/home/.opencode:z

# ct v | ~/.config/:~/.config:z
# ct v | ~/tomb/text/:~/tomb/text:z
# ct v | ~/tomb/learn/:~/tomb/learn:z
# ct v | ~/Desktop/:~/Desktop:z

FROM docker.io/library/fedora:latest

# fedora inmutable distros
RUN ln -s /home /var/home

RUN dnf update -y
RUN dnf install -y fontconfig default-fonts procps-ng && fc-cache -f
RUN dnf install -y gcc openssh git curl unzip xclip wl-clipboard neovim podman podman-compose aerc

RUN curl -L https://github.com/typst/typst/releases/download/v0.15.1/typst-x86_64-unknown-linux-musl.tar.xz -o typst.tar.xz \
	&& tar -xf typst.tar.xz \
	&& mv typst-x86_64-unknown-linux-musl/typst /bin \
	&& rm -rf typst-x86_64-unknown-linux-musl \
	&& rm -rf typst.tar.xz

# tor

RUN dnf install -y torbrowser-launcher

RUN sed -i \
    's|/tor-browser/start-tor-browser\.desktop|/tor-browser/Browser/start-tor-browser|' \
    /usr/lib/python*/site-packages/torbrowser_launcher/common.py

RUN printf '%s\n' \
  '#!/bin/sh' \
  'HOME=/tmp torbrowser-launcher "$@"' \
  > /usr/local/bin/torbrowser \
  && chmod 755 /usr/local/bin/torbrowser
