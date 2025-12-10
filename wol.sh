#!/bin/sh
# WOL sj9n7air

. /root/.shinit
. /usr/sbin/utils.sh
log_file=/var/log/$(basename "$0" | sed 's/.sh//').log
msg_file=/var/log/$(basename "$0" | sed 's/.sh//').tmp

etherwake -D -i br-lan 00:D8:61:1C:EB:65 > "$log_file"
cp "$log_file" "$msg_file"
send_tel_msg "$TEL_BOT_KEY" "$TEL_CHAT_ID" "$msg_file"
rm "$msg_file"
