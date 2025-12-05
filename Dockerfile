FROM php:8.2-apache

# Installer le client MySQL et les extensions PHP dans un seul RUN
RUN apt-get update && apt-get install -y default-mysql-client \
    && docker-php-ext-install mysqli pdo pdo_mysql \
    && docker-php-ext-enable mysqli pdo_mysql \
    && rm -rf /var/lib/apt/lists/* && a2enmod rewrite \
    && chown -R www-data:www-data /var/www \
    && find /var/www -type d -exec chmod 755 {} \; \
    && find /var/www -type f -exec chmod 644 {} \; \
    && echo '<Directory /var/www/html/web>\n    AllowOverride All\n    Require all granted\n</Directory>' \
    >> /etc/apache2/apache2.conf

 
 

# Activation de modules Apache : réécriture d'URL
#RUN a2enmod rewrite
COPY ./apache.conf /etc/apache2/sites-available/000-default.conf


# Copies des dossiers et fichiers du projet
COPY . /var/www/html

#Si on décommente la directive ,on doit supprimer le volume bindé ./files:/var/www/html/files/
# du docker-compose.yml,dans le cas contraire,on copie manuellement de ./config_afpabike_dev.ini dans
#./files/config_afpabike_dev.ini et on garde le volume bindé  
#COPY ./config_afpabike_dev.ini /var/www/html/files/config_afpabike_dev.ini


# Fixer les permissions pour Apache (www-data)
#RUN chown -R www-data:www-data /var/www \
  #  && find /var/www -type d -exec chmod 755 {} \; \
  # && find /var/www -type f -exec chmod 644 {} \; \
  #  && echo '<Directory /var/www/html/web>\n    AllowOverride All\n    Require all granted\n</Directory>' \
  # >> /etc/apache2/apache2.conf

# Assurer qu'Apache peut utiliser .htaccess
#RUN echo '<Directory /var/www/html/web>\n    AllowOverride All\n    Require all granted\n</Directory>' \
 #   >> /etc/apache2/apache2.conf

# Commande par défaut pour démarrer Apache en foreground
CMD ["apache2-foreground"]

