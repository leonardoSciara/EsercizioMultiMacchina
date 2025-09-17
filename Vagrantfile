# -*- mode: ruby -*-
# vi: set ft=ruby :

# All Vagrant configuration is done below. The "2" in Vagrant.configure
# configures the configuration version (we support older styles for
# backwards compatibility). Please don't change it unless you know what
# you're doing.

BOX_IMAGE = "ubuntu/jammy64"

BASE_INT_NETWORK = "10.10.20"
BASE_HOST_ONLY_NETWORK = "192.168.56"

Vagrant.configure("2") do |config|
	config.vm.provision "shell", inline: "echo hello"
	
	config.vm.define "web" do |web|
		web.vm.box = BOX_IMAGE	
		web.vm.hostname = "web.m340"

		web.vm.provider "virtualbox" do |vb|
		  vb.name = "web.m340"
		  vb.memory = 2048
		  vb.cpus = 2
		end
		
		web.vm.network "private_network", ip: "#{BASE_INT_NETWORK}.10", virtualbox__intnet: "mynetwork"
		web.vm.network "private_network", ip: "#{BASE_HOST_ONLY_NETWORK}.10"

		web.vm.synced_folder "site", "/var/www/html"

		web.vm.provision "shell", path: "config_web.sh"
	end

	config.vm.define "db" do |db|
		db.vm.box = BOX_IMAGE
		db.vm.hostname = "db.m340"

		db.vm.provider "virtualbox" do |vb|
		  vb.name = "db.m340"
		  vb.memory = 2048
		  vb.cpus = 2
		end
		db.vm.network "private_network", ip: "#{BASE_INT_NETWORK}.11", virtualbox__intnet: "mynetwork"

		db.vm.provision "shell", path: "config_db.sh"
	end
end
