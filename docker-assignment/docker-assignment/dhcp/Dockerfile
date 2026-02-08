# DHCP server (isc-dhcp-server) - Ubuntu 24.04
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update &&         apt-get install -y isc-dhcp-server iproute2 &&         rm -rf /var/lib/apt/lists/*

COPY dhcpd.conf /etc/dhcp/dhcpd.conf

# Interface can be overridden at runtime with ENV INTERFACES
ENV INTERFACES=eth0

EXPOSE 67/udp

# Run dhcpd in foreground with debug logs
CMD ["sh","-c","dhcpd -4 -f -d -cf /etc/dhcp/dhcpd.conf ${INTERFACES}"]
