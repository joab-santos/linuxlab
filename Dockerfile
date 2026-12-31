FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8 TZ=America/Sao_Paulo

# habilita man pages (a imagem base exclui docs por padrão)
RUN rm -f /etc/dpkg/dpkg.cfg.d/excludes

RUN apt-get update && apt-get install -y --no-install-recommends \
      bash-completion sudo ca-certificates tzdata locales \
      vim nano less tree file jq curl wget git \
      procps psmisc htop lsof strace \
      iproute2 iputils-ping dnsutils netcat-openbsd \
      gawk coreutils findutils diffutils tar gzip zip unzip xz-utils \
      man-db manpages manpages-posix cron acl attr \
      python3 shellcheck ttyd \
 && rm -rf /var/lib/apt/lists/*

# o cron não herda o TZ: sem isto os jobs gravam o horário em UTC
RUN ln -sf "/usr/share/zoneinfo/$TZ" /etc/localtime && echo "$TZ" > /etc/timezone

# Alternativa se 'ttyd' não existir no seu mirror:
# RUN curl -fsSL -o /usr/local/bin/ttyd \
#     https://github.com/tsl0922/ttyd/releases/latest/download/ttyd.x86_64 \
#  && chmod +x /usr/local/bin/ttyd

RUN useradd -m -s /bin/bash learner \
 && echo 'learner:learner' | chpasswd \
 && usermod -aG sudo learner \
 && echo 'learner ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/learner \
 && chmod 440 /etc/sudoers.d/learner

COPY labctl /usr/local/bin/labctl
COPY completion.bash /etc/bash_completion.d/labctl
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
COPY labs/ /opt/labs/
COPY web/ /opt/web/

RUN chmod +x /usr/local/bin/labctl /usr/local/bin/entrypoint.sh \
 && find /opt/labs -name '*.sh' -exec chmod +x {} +

USER learner
WORKDIR /home/learner/workspace
EXPOSE 7681 8088
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
