# Squid proxy - Ubuntu 24.04
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update &&         apt-get install -y squid curl &&         rm -rf /var/lib/apt/lists/*

COPY squid.conf /etc/squid/squid.conf

EXPOSE 3128/tcp

# Initialize cache dir at first run, then run in foreground
CMD bash -lc 'chown -R proxy:proxy /var/spool/squid /var/log/squid &&                   squid -z || true &&                   exec squid -NYCd 1'
