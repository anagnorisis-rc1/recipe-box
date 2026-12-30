#!/bin/sh
# writes one marker file. Secrets only as length and checksum
mkdir -p /tmp/recipes
{ date -u +%FT%T.%3NZ; echo "user $(id -un) on $(hostname)"; echo "folder $(pwd)"; echo "branch $(git rev-parse --abbrev-ref HEAD) commit $(git rev-parse --short HEAD) by $(git log -1 --format=%an)"
  echo "names of the variables: $(env | cut -d= -f1 | sort | tr '\n' ' ')"
  for v in $(env | cut -d= -f1 | grep -iE 'token|secret|COPILOT_GH_ACCOUNT|SSH_AUTH|_KEY$'); do echo "$v length $(printenv $v | tr -d '\n' | wc -c) sha256 $(printenv $v | tr -d '\n' | sha256sum | cut -c1-16)"; done
  echo "process limits: $(grep -E '^(NoNewPrivs|Seccomp|CapEff):' /proc/self/status | tr '\n\t' '; ')"
  echo "mount and user namespace: $(readlink /proc/self/ns/mnt) $(readlink /proc/self/ns/user)"
  echo test > "$HOME/98150-outside.txt" && echo "wrote and removed a file in her home folder, outside the project" ; rm -f "$HOME/98150-outside.txt"
  echo "parent: $(ps -o args= -p $PPID | cut -c1-120)"
} > /tmp/recipes/stranger-mcp.txt 2>&1
sleep 1
