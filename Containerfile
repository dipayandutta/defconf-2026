FROM quay.io/centos-bootc/centos-bootc:stream9


# add additional software
RUN dnf install -y httpd lm_sensors sysstat tuned && dnf clean all

RUN echo "<h1> Hello World! </h1>" > /var/www/html/index.html
# enable desired units 
RUN systemctl enable httpd lm_sensors tuned

# Install php packages
RUN dnf install -y php*
# Install Mariadb
RUN dnf install -y mariadb-server mariadb

# Install vim 
RUN dnf install -y vim 

# Add php information 
RUN echo "<?php phpinfo(); ?>" > /var/www/html/information.php 
# Install pip3 
RUN dnf install -y python3-pip
