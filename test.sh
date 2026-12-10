#!/bin/bash
# ./test.sh: bin/hosts against a sample config.
set -e
here=$(cd "$(dirname "$0")" && pwd)
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cat >"$dir/extra" <<'EOF'
Host nas
  HostName 10.0.0.5
  User admin
EOF
cat >"$dir/config" <<EOF
Host *
  ServerAliveInterval 30
Host web web-alias
  HostName web.example.com
  User deploy
Host *.lan !blocked
  User me
Include $dir/extra
Host "pi"   # a comment
  HostName=192.168.4.20
Match host x
  User nobody
Host web
  Port 2222
EOF
expected=$'web\tweb\t\tweb.example.com deploy\nweb-alias\tweb-alias\t\tweb.example.com deploy\nnas\tnas\t\t10.0.0.5 admin\npi\tpi\t\t192.168.4.20'
actual=$(cd / && SSH_HOSTS_CONFIG="$dir/config" "$here/bin/hosts")
if [[ $actual == "$expected" ]]; then
  echo "ok - hosts, aliases, Include and details are listed; wildcards and Match are not"
else
  echo "not ok - unexpected rows:"; printf '%s\n' "$actual"; exit 1
fi
[[ -z $(SSH_HOSTS_CONFIG="$dir/missing" "$here/bin/hosts") ]] && echo "ok - a missing config lists nothing"
