#!/usr/bin/env bash
set -e

mkdir -p /run/sshd /root/.ssh
chmod 700 /root/.ssh

if [ -n "${PUBLIC_KEY:-}" ]; then
  echo "$PUBLIC_KEY" >> /root/.ssh/authorized_keys
fi

if [ -n "${RUNPOD_PUBLIC_KEY:-}" ]; then
  echo "$RUNPOD_PUBLIC_KEY" >> /root/.ssh/authorized_keys
fi

if [ -f /root/.ssh/authorized_keys ]; then
  sort -u /root/.ssh/authorized_keys -o /root/.ssh/authorized_keys
  chmod 600 /root/.ssh/authorized_keys
fi

exec /usr/sbin/sshd -D -e
