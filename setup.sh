#!/bin/bash
set -e

echo -e "\e[34m=== A Telepítés indul ===\e[0m"

echo -e "\e[32mInstalling: 0%\e[0m"

apt-get update && apt upgrade -y

sleep 3

echo -e "\e[32mInstalling: 25%\e[0m"

apt-get install mc htop neofetch net-tools iproute2 dnsutils curl wget traceroute mtr netcat-openbsd -y

sleep 3

echo -e "\e[32mInstalling: 50%\e[0m"

apt-get install ufw fail2ban ca-certificates gnupg -y

sleep 2

apt-get install sysstat iotop ncdu lsof -y

echo -e "\e[32mInstalling: 75%\e[0m"

apt-get install sudo unzip tar gzip bzip2 rsync openssh-server cron -y

sleep 2

apt-get install git tmux lsb-release lshw ntp bash-completion vim nano -y

echo -e "\e[32mInstalling: 90%\e[0m"

ufw allow ssh
ufw enable

sleep 5

echo -e "\e[32mInstalling: 100%\e[0m"

sleep 1

apt-get autoremove -y
apt-get clean

echo -e "\e[34m=== A Telepítés befejeződött ===\e[0m"
