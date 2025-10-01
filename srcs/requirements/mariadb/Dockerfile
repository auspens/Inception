FROM debian:bullseye

RUN apt-get update && \
    apt-get install -y mariadb-server && \
    rm -rf /var/lib/apt/lists/*

# Create required directories with proper permissions
RUN mkdir -p /var/run/mysqld /var/lib/mysql && \
    chown -R mysql:mysql /var/run/mysqld /var/lib/mysql && \
    chmod -R 755 /var/run/mysqld

# Configure MariaDB to bind to all interfaces
RUN sed -i 's/bind-address.*/bind-address = 0.0.0.0/' /etc/mysql/mariadb.conf.d/50-server.cnf &&\
    sed -i '/\[mysqld\]/a skip-host-cache\nskip-name-resolve' /etc/mysql/mariadb.conf.d/50-server.cnf

COPY requirements/mariadb/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Create a minimal my.cnf for initialization
RUN echo "[mysqld]\nuser = mysql\ndatadir = /var/lib/mysql\nsocket = /var/run/mysqld/mysqld.sock\nbind-address = 0.0.0.0\nskip-host-cache\nskip-name-resolve" > /etc/mysql/my.cnf

EXPOSE 3306

USER root
ENTRYPOINT ["/entrypoint.sh"]
CMD ["mariadbd", "--user=mysql"]
