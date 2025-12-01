# Development Environment for Joomla Extensions

Based on the official *Joomla, Mysql* and *Composer* Docker images.
The *Joomla* image has been extended with *xdebug*.

## Intended use

For local development of Joomla Extensions without installing Joomla and a bunch of development tools on your local machine (Although you still need Docker and Git installed).

You can use this environment to develop your extensions on your local machine and test them in a Joomla installation running in a Docker container.

## Features

* Multi components, modules and site templates support.
* xdebug support
* Composer support
* Easy to use Makefile
* Persisting data for joomla and mysql
* Your Extensions are mounted into the container and symlinked into the joomla installation

## Prerequisites

* Docker
* Git
* when on Windows: WSL2

## Usage

* Clone this repository
* Configure your environment variables in the `.env` file
  * The first block is for Docker and the defaults should be fine for most cases.
  * The second block is for your extensions. See the comments in the `.env` file for more information.
* Run `make build` in the root directory of this repository
  * this will install additional tools like npm and zip, build the Docker images and start the containers
  * this will also symlink your extensions into the joomla installation
  * if you want to add more extensions, just add them to the corresponding variable in the `.env` file and run `make build` again
* After this initial build, you can run `make start` to start the containers and `make stop` to stop them again
* to reset the environment, run `make reset`. This will delete the joomla and mysql data folders and stop and remove the containers as well as remove the Docker volumes.
* to package your extensions, run `make package`. This will create a zip file for each extension.
