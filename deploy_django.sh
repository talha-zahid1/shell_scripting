#!/bin/bash

<<task
Deploy a Djano app and handle the code errors
task


clone_code() {
	echo "cloning the DJango app..."
	git clone https://github.com/LondheShubham153/django-notes-app.git
}

if ! clone_code ;then
	echo "tehcode directory already exists"
	cd django-notes-app
fi

install_requirements() {
	echo "Installing the dependencies.."
	sudo apt-get install docker.io nginx -y
}

if ! install_requirements;then
	echo "installation failed"
	exit 1
fi
required_restart() {
        sudo chown $USER /var/run/docker.sock
	sudo systemctl enable docker
	sudo systemctl enable nginx
	sudo systemctl restart docker
}

if ! required_restart; then
	echo "System fault identified"
	exit 1
fi
     	

deploy () {
	cd django-notes-app
	docker build -t notes-app .
	docker run -d -p 8000:8000 notes-app:latest
}
deploy
