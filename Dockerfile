FROM php:8.2-apache

RUN docker-php-ext-install mysqli \
 && echo "ServerName localhost" >> /etc/apache2/apache2.conf

COPY . /var/www/html/
RUN chown -R www-data:www-data /var/www/html

# Render nagbibigay ng $PORT (default 10000). Ipinapasa sa Apache pag-start.
CMD ["bash", "-c", "PORT=${PORT:-10000}; sed -i \"s/Listen 80/Listen $PORT/\" /etc/apache2/ports.conf; sed -i \"s/:80>/:$PORT>/\" /etc/apache2/sites-available/000-default.conf; apache2-foreground"]
