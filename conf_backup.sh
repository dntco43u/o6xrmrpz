#!/bin/sh
# shellcheck disable=SC2046
# 구성 백업

. /root/.shinit
. /usr/sbin/utils.sh
log_file=/var/log/$(basename "$0" | sed 's/.sh//').log
msg_file=/var/log/$(basename "$0" | sed 's/.sh//').tmp

{ if [ ! -d /tmp/backups/conf_agq3mbw2 ]; then
    mkdir -p /tmp/backups/conf_agq3mbw2
  fi
  cd /
  tar c -zvf tmp/backups/conf_agq3mbw2/etc.tar.gz etc/
  tar c -zvf tmp/backups/conf_agq3mbw2/sbin.tar.gz \
    $(find usr/sbin/ -type f -name '*.sh')
  tar c -zvf tmp/backups/conf_agq3mbw2/root.tar.gz root/
  tar c -zvf tmp/backups/conf_agq3mbw2/home.tar.gz home/
  tar c -zvf tmp/backups/conf_agq3mbw2/keepass.tar.gz usr/share/keepass/
} > "$log_file"

{ for i in /tmp/backups/conf_agq3mbw2/*.tar.gz; do
    show_file_stat "$i"
  done
} > "$msg_file"

# move to sj9n7air
rsync \
  --archive --compress --verbose \
  -e "ssh -p 61256 -i /root/.ssh/dev@sj9n7air.dropbear" \
  /tmp/backups/conf_agq3mbw2 \
  dev@sj9n7air:/tmp >> "$log_file"
rm -rf /tmp/backups
send_tel_msg "$TEL_BOT_KEY" "$TEL_CHAT_ID" "$msg_file"
rm "$msg_file"
