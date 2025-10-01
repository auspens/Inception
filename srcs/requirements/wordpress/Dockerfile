FROM alpine:3.21
ARG PHP_VERSION=82
RUN apk update && apk upgrade && apk add --no-cache \
    php${PHP_VERSION} \
    php${PHP_VERSION}-gd \
    php${PHP_VERSION}-bcmath \
    php${PHP_VERSION}-simplexml \
    php${PHP_VERSION}-cli \ 
    php${PHP_VERSION}-fpm \
    php${PHP_VERSION}-mysqli \
    php${PHP_VERSION}-json \
    php${PHP_VERSION}-curl \
    php${PHP_VERSION}-dom \
    php${PHP_VERSION}-exif \
    php${PHP_VERSION}-fileinfo \
    php${PHP_VERSION}-intl \
    php${PHP_VERSION}-mbstring \
    php${PHP_VERSION}-openssl \
    php${PHP_VERSION}-xml \
    php${PHP_VERSION}-zip \
    php${PHP_VERSION}-redis \
    wget \
    unzip \    
    sed \
    && sed -i "s|listen = 127.0.0.1:9000|listen = 9000|g" \
    /etc/php${PHP_VERSION}/php-fpm.d/www.conf \
    && sed -i "s|;listen.owner = nobody|listen.owner = nobody|g" \
    /etc/php${PHP_VERSION}/php-fpm.d/www.conf \
    && sed -i "s|;listen.group = nobody|listen.group = nobody|g" \
    /etc/php${PHP_VERSION}/php-fpm.d/www.conf \
    && rm -f /var/cache/apk/*
WORKDIR /var/www
RUN wget https://wordpress.org/latest.zip && \
    unzip latest.zip && \
    cp -rf wordpress/* . && \
    rm -rf wordpress latest.zip
COPY ./requirements/wordpress/conf/wp-config-create.sh /usr/local/bin/wp-config-create.sh 
RUN chmod +x /usr/local/bin/wp-config-create.sh
CMD ["/bin/sh", "-c", "sh /usr/local/bin/wp-config-create.sh && exec /usr/sbin/php-fpm82 -F"]
