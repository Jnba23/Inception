#!/bin/bash
set -e
apt update && apt install -y vsftpd

sed -i "s/^#\?listen=.*/listen=YES/" /etc/vsftpd.conf
sed -i "s/^#\?write_enable=.*/write_enable=YES/" /etc/vsftpd.conf
sed -i "s/^#local_enable=.*/local_enable=YES/"  /etc/vsftpd.conf
sed -i "s/^#\?listen_ipv6=.*/listen_ipv6=NO/" /etc/vsftpd.conf 
sed -i "s/^#\?anonymous_enable=.*/anonymous_enable=YES/" /etc/vsftpd.conf
sed -i "s/^#\?anon_upload_enable=.*/anon_upload_enable=YES/" /etc/vsftpd.conf
sed -i '$a\pasv_enable=YES' /etc/vsftpd.conf
sed -i '$a\pasv_min_port=30000' /etc/vsftpd.conf
sed -i '$a\pasv_max_port=30010' /etc/vsftpd.conf
sed -i '$a\allow_writeable_chroot=YES' /etc/vsftpd.conf
sed -i '$a\seccomp_sandbox=NO' /etc/vsftpd.conf

mkdir -p /var/www /var/run/vsftpd/empty
chmod 755 /var/run/vsftpd/empty

exec vsftpd /etc/vsftpd.conf