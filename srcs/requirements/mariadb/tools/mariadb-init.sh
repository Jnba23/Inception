#!/bin/bash
RED="\e[31m"
BOLD="\033[1m"
BLD_RESET="\033[0m"
YELLOW="\e[33m"
GREEN="\e[32m"
RESET="\e[0m"
set -e #shell exits if a command exits with a non-zero statua
if [ ! -f "${MARIADB_DATABASE_PATH}/.init_complete" ]; then
    echo -e "${YELLOW}${BOLD}Initializing MariaDB...${BLD_RESET}${RESET}"
    if [ ! -d "/run/mysqld" ]; then
        echo "Setting up the runtime data folder /run/mysqld"
        mkdir -p /run/mysqld
        chown mysql:mysql /run/mysqld 
    fi
    mariadb-install-db --user=mysql --datadir=${MARIADB_DATABASE_PATH} > /dev/null 2>&1 #mariadb init system tables ...
    mariadbd-safe --datadir=${MARIADB_DATABASE_PATH} --socket=${SOCKET_PATH} & #running the server in the background, # -S ${SOCKET_PATH} for unix socket connctions 
    while [ ! -S ${SOCKET_PATH} ]; do
        echo "Waiting for mariadb server ..."
        sleep 1
    done
    echo -e "${RED}Mariadb server up\n${RESET}"
    mysql -u root -S ${SOCKET_PATH} -e "CREATE DATABASE IF NOT EXISTS ${MARIADB_DB};" # -S ${SOCKET_PATH} for unix socket connctions 
    mysql -u root -S ${SOCKET_PATH} -e "CREATE USER IF NOT EXISTS '${MARIADB_ADMIN}'@'%' IDENTIFIED BY '${MARIADB_PW}';"
    mysql -u root -S ${SOCKET_PATH} -e "GRANT ALL PRIVILEGES ON *.* TO '${MARIADB_ADMIN}'@'%';"
    mysql -u root -S ${SOCKET_PATH} -e "CREATE USER IF NOT EXISTS '${MARIADB_SCND_USR}'@'%' IDENTIFIED BY '${MARIADB_PW}';"
    mysql -u root -S ${SOCKET_PATH} -e "GRANT ALL PRIVILEGES ON ${MARIADB_DB}.* TO '${MARIADB_SCND_USR}'@'%';"
    mysql -u root -S ${SOCKET_PATH} -e "FLUSH PRIVILEGES;"

    echo -e "${RED}Mariadb database created :)${RESET}"
    mariadb-admin -u root -S ${SOCKET_PATH} shutdown
    touch "${MARIADB_DATABASE_PATH}/.init_complete"
else
    echo -e "${YELLOW}Mariadb initialized ... skipping this step${RESET}"
fi
exec mariadbd-safe --datadir=${MARIADB_DATABASE_PATH} --bind-address=0.0.0.0