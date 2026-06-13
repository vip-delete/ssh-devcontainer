FROM debian:trixie-slim

ARG USER_NAME=user
ARG GROUP_NAME=user

RUN apt-get update \
  && apt-get install -y --no-install-recommends ca-certificates git openssh-server curl gnupg \
  && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /etc/apt/keyrings \
  && curl -fsSL https://deb.nodesource.com/gpgkey/nodesource-repo.gpg.key | gpg --dearmor -o /etc/apt/keyrings/nodesource.gpg \
  && echo "deb [signed-by=/etc/apt/keyrings/nodesource.gpg] https://deb.nodesource.com/node_25.x nodistro main" | tee /etc/apt/sources.list.d/nodesource.list \
  && apt-get update \
  && apt-get install -y --no-install-recommends nodejs \
  && rm -rf /var/lib/apt/lists/* \
  && mkdir -p /var/run/sshd \
  && groupadd -g 1000 ${GROUP_NAME} \
  && useradd -u 1000 -g ${GROUP_NAME} -s /bin/bash -m ${USER_NAME} \
  && echo "AllowUsers ${USER_NAME}" >> /etc/ssh/sshd_config

COPY --chmod=755 entrypoint.sh /usr/local/bin/entrypoint.sh

WORKDIR /app

EXPOSE 22

ENTRYPOINT ["entrypoint.sh"]
