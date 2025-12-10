#!/bin/sh
# vsftpd 동적 ip 구성

. /root/.shinit
. /usr/sbin/utils.sh
log_file=/var/log/$(basename "$0" | sed 's/.sh//').log
msg_file=/var/log/$(basename "$0" | sed 's/.sh//').tmp

ftp_ip=$(grep -E "(^pasv_address=)(.*)" /etc/vsftpd.conf \
  | sed -E "s/(^pasv_address=)(.*)/\2/g")
real_ip=$(ifstatus wan | jsonfilter -e '@["ipv4-address"][0].address')

if [ "$ftp_ip" != "$real_ip" ]; then
  sed -Ei "s/(^pasv_address=)(.*)/\1$real_ip/g" /etc/vsftpd.conf
  /etc/init.d/vsftpd restart
  echo "vsftpd: pasv_address=$real_ip" > "$log_file"
  cp "$log_file" "$msg_file"
  send_tel_msg "$TEL_BOT_KEY" "$TEL_CHAT_ID" "$msg_file"
  rm "$msg_file"
fi
