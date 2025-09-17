#!/bin/bash
sudo apt-get update
sudo apt-get install -y apache2 php libapache2-mod-php php-mysql wget unzip

sudo systemctl enable apache2
sudo systemctl restart apache2

sudo apt install lolcat fortune cowsay -y

test=`grep cow .bashrc | wc -l`
if [[ $test == 0 ]]
then
    echo "fortune | cowsay -f dragon | lolcat" >> /home/vagrant/.bashrc
fi
