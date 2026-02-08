# DNS server (Bind9) - Ubuntu 24.04
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update &&         apt-get install -y bind9 bind9utils dnsutils &&         rm -rf /var/lib/apt/lists/*

# Copy BIND configs
COPY named.conf /etc/bind/named.conf
COPY named.conf.options /etc/bind/named.conf.options
COPY named.conf.local /etc/bind/named.conf.local
COPY db.csne.vcct.com /etc/bind/db.csne.vcct.com

EXPOSE 53/udp 53/tcp

# Run in foreground for Docker
CMD ["named","-f","-g"]
