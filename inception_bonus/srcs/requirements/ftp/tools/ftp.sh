#!/bin/bash
mkdir -p /var/run/vsftpd/empty

# Configure vsftpd
sed -i "s/anonymous_enable=YES/anonymous_enable=NO/g" /etc/vsftpd.conf
sed -i "s/#local_enable=YES/local_enable=YES/g" /etc/vsftpd.conf
sed -i "s/#write_enable=YES/write_enable=YES/g" /etc/vsftpd.conf
echo "seccomp_sandbox=NO" >> /etc/vsftpd.conf
echo "pasv_enable=YES" >> /etc/vsftpd.conf
echo "pasv_min_port=40000" >> /etc/vsftpd.conf
echo "pasv_max_port=40005" >> /etc/vsftpd.conf
echo "listen=YES" >> /etc/vsftpd.conf
echo "listen_ipv6=NO" >> /etc/vsftpd.conf

FTP_PASS=$(cat /run/secrets/ftp_password)

# Create the FTP user with credentials from environment variables
useradd -m -s /bin/bash ${FTP_USER}
echo "${FTP_USER}:${FTP_PASS}" | chpasswd

# Ensure the user has rights over the wordpress volume
chown -R ${FTP_USER}:www-data /var/www/html
chmod -R 775 /var/www/html

exec /usr/sbin/vsftpd /etc/vsftpd.conf
