
    This is a .env template file :
        - Copy this file as .env in the srcs folder's root
        - Copy paste the env. vars. below in it and replace their values with your actual data
        - Run docker-compose up

```
MARIADB_DATABASE_PATH=/var/lib/mysql
MARIADB_HOST=mdb-c
SOCKET_PATH=/tmp/mysql.sock
MARIADB_ADMIN=******
MARIADB_PW=******
MARIADB_SCND_USR=******
MARIADB_SCND_USR=wp_user
WP_ADMIN=wp_su
WP_PW=wppw
WP_USR=wp_u
WP_USR_EMAIL=test@xxx.com
WP_URL=https://<your_login>.42.fr
WP_TITLE=First Containerized app
WP_PATH=/var/www/html
WP_ADMIN_EMAIL=asayad@42.fr
REDIS_HOST=redis
REDIS_PORT=6379

⚠Warning⚠:
    - Do **not** commit your `.env` file
```