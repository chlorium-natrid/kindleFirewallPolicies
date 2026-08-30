#!/bin/bash

# Firewall Script for restricting Amazons access to Kindle devices while allowing KOReader functionality
# Sets iptables and ip6tables rules

echo "Starting firewall configuration..."

# Backup existing Firewall rules
cp /etc/iptables/iptables.rules /etc/iptables/iptables.rules.$(date +%Y-%m-%d-%H-%M-%S).bak
cp /etc/iptables/ip6tables.rules /etc/iptables/ip6tables.rules.$(date +%Y-%m-%d-%H-%M-%S).bak

# IPv4 Rules
echo "Configuring IPv4..."

# Set default policies
iptables -P INPUT DROP
iptables -P OUTPUT DROP
iptables -P FORWARD DROP

# Loopback: Allow
iptables -A INPUT -i lo -j ACCEPT
iptables -A OUTPUT -o lo -j ACCEPT

# State management: Allow established connections
iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT

# DHCP: Allow
iptables -A OUTPUT -p udp --dport 67 -j ACCEPT
iptables -A INPUT -p udp --sport 67 --dport 68 -j ACCEPT

# DNS: Allow trusted DNS servers
#iptables -A OUTPUT -p udp --dport 53 -d 192.168.1.1 -j ACCEPT  # (private DNS e.g. Pihole)
iptables -A OUTPUT -p udp --dport 53 -d 1.1.1.1 -j ACCEPT     # Cloudflare DNS

# KOReader functions: Allow what you need (example: Wikipedia, Update-Servers)
iptables -A OUTPUT -p tcp --dport 443 -d wikipedia.org -j ACCEPT
iptables -A OUTPUT -p tcp --dport 80 -d ota.koreader.rocks -j ACCEPT
iptables -A OUTPUT -p tcp --dport 80 -d koreader-fr.ak-team.com -j ACCEPT
iptables -A OUTPUT -p tcp --dport 80 -d koreader-pl.ak-team.com -j ACCEPT
iptables -A OUTPUT -p tcp --dport 80 -d koreader-na.ak-team.com -j ACCEPT
iptables -A OUTPUT -p tcp --dport 80 -d koreader.ak-team.com -j ACCEPT

# IPv6 Rules
echo "Configuring IPv6..."

# Set default policies
ip6tables -P INPUT DROP
ip6tables -P OUTPUT DROP
ip6tables -P FORWARD DROP

# Loopback: Allow (Probably not nessessary but who knows...)
ip6tables -A INPUT -i lo -j ACCEPT
ip6tables -A OUTPUT -o lo -j ACCEPT

# Permanently safe configuration
iptables-save > /etc/iptables/iptables.rules
ip6tables-save > /etc/iptables/ip6tables.rules

# Display rules
echo ""
echo "IPv4 Rules:"
iptables -L -v -n

echo ""
echo "IPv6 Rules:"
ip6tables -L -v -n

echo ""
echo "Firewall configuration complete!"
echo ""
echo "Starting /etc/hosts configuration!"

# Backup /etc/hosts file
cp /etc/hosts /etc/hosts.$(date +%Y-%m-%d-%H-%M-%S).bak
echo "" >> /etc/hosts
echo "# Amazon blocking" >> /etc/hosts
echo "0.0.0.0 amazon.com www.amazon.com amazon.de www.amazon.de" >> /etc/hosts
echo "0.0.0.0 device-metrics-us.amazon.com device-metrics-eu.amazon.com" >> /etc/hosts
echo "0.0.0.0 dp-gw.amazon.com firs.amazon.com" >> /etc/hosts
echo "0.0.0.0 kindle.amazon.com kdp.amazon.com" >> /etc/hosts
echo "0.0.0.0 dns.kindle.com" >> /etc/hosts
echo "0.0.0.0 softwareupdates.amazon.com" >> /etc/hosts
echo "0.0.0.0 g.amazon.com" >> /etc/hosts
echo "0.0.0.0 unagi.amazon.com" >> /etc/hosts
echo "0.0.0.0 amazonaws.com" >> /etc/hosts
echo "0.0.0.0 s3.amazonaws.com" >> /etc/hosts
echo "0.0.0.0 dcape-na.amazon.com" >> /etc/hosts
echo "0.0.0.0 m.media-amazon.com" >> /etc/hosts
echo "0.0.0.0 ntp-g7g.amazon.com" >> /etc/hosts
echo "0.0.0.0 pins.amazon.com" >> /etc/hosts
echo "0.0.0.0 cloudfront.net" >> /etc/hosts
echo "0.0.0.0 dogvgb9ujhybx.cloudfront.net" >> /etc/hosts
echo "/etc/hosts configuration complete!"
