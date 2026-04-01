FROM debian:bookworm

RUN apt-get update -y && apt-get install -y vsftpd

COPY ./tools/ftp.sh /usr/local/bin/ftp.sh
RUN chmod +x /usr/local/bin/ftp.sh

EXPOSE 21 40000-40005

ENTRYPOINT ["/usr/local/bin/ftp.sh"]
