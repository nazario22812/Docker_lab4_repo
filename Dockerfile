# niezoptymalizowany Dockerfile
FROM ubuntu:latest
LABEL maintainer="Kravchenko <s101737@pollub.edu.pl>"


RUN apt-get update && \
    apt-get install -y apache2 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

COPY index.html /var/www/html/

EXPOSE 80
CMD ["apache2ctl", "-D", "FOREGROUND"]
