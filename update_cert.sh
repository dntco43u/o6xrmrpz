#!/bin/sh
# acme.sh 인증서 갱신

. /root/.shinit
. /usr/sbin/utils.sh
log_file=/var/log/$(basename "$0" | sed 's/.sh//').log
msg_file=/var/log/$(basename "$0" | sed 's/.sh//').tmp

# copy from sj9n7air
rsync \
  --archive --compress --verbose \
  -e "ssh -p 61256 -i /root/.ssh/dev@sj9n7air.dropbear" \
  dev@sj9n7air:/opt/.acme/sj9n7air.duckdns.org_ecc \
  /etc/.acme >> "$log_file"
{ show_file_stat /etc/.acme/sj9n7air.duckdns.org_ecc/fullchain.cer
  show_file_stat /etc/.acme/sj9n7air.duckdns.org_ecc/sj9n7air.duckdns.org.key
} > "$msg_file"
send_tel_msg "$TEL_BOT_KEY" "$TEL_CHAT_ID" "$msg_file"
rm "$msg_file"
