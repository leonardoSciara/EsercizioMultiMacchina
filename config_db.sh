#!/bin/bash
sudo export DEBIAN_FRONTEND=noninteractive

sudo apt-get update
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y mysql-server

sudo sed -i "s/^bind-address.*/bind-address = 0.0.0.0/" /etc/mysql/mysql.conf.d/mysqld.cnf
sudo systemctl restart mysql

sudo mysql -e "DROP DATABASE IF EXISTS m340db;"
sudo mysql -e "CREATE DATABASE IF NOT EXISTS m340db;"
sudo mysql -e "CREATE USER IF NOT EXISTS 'm340user'@'10.10.20.10' IDENTIFIED BY 'm340pass';"
sudo mysql -e "GRANT ALL PRIVILEGES ON m340db.* TO 'm340user'@'10.10.20.10';"
sudo mysql -e "FLUSH PRIVILEGES;"

sudo mysql -D m340db -e "CREATE TABLE IF NOT EXISTS items (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(50));"
sudo mysql -D m340db -e "INSERT INTO items (name) VALUES ('prova1');"

sudo apt install lolcat fortune cowsay -y

test=`grep cow .bashrc | wc -l`
if [[ $test == 0 ]]
then
    echo "fortune | cowsay -f dragon | lolcat" >> /home/vagrant/.bashrc
fi
