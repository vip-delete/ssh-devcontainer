#!/bin/sh

if [ ! -f /etc/ssh/ssh_host_ed25519_key ]; then
  ssh-keygen -A
fi

USER_NAME="${USER_NAME:?USER_NAME is not set}"
GROUP_NAME="${GROUP_NAME:?GROUP_NAME is not set}"

USER_HOME="/home/${USER_NAME}"
SSH_DIR="${USER_HOME}/.ssh"

chmod 700 "${SSH_DIR}"

if [ ! -f "${SSH_DIR}/id_ed25519_container" ]; then
  ssh-keygen -t ed25519 -f "${SSH_DIR}/id_ed25519_container" -N '' -C "${USER_NAME}@container"
  cp "${SSH_DIR}/id_ed25519_container.pub" "${SSH_DIR}/authorized_keys"
fi

chown -R "${USER_NAME}:${GROUP_NAME}" "${SSH_DIR}"
chmod 600 "${SSH_DIR}/id_ed25519_container" "${SSH_DIR}/authorized_keys"
chmod 644 "${SSH_DIR}/id_ed25519_container.pub"

chown "${USER_NAME}:${GROUP_NAME}" /app /app/node_modules
chmod 755 /app /app/node_modules

exec /usr/sbin/sshd -D
