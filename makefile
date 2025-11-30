.EXPORT_ALL_VARIABLES:
-include .env

build: build_env up
	-./resources/scripts/setup_components.sh

up:
	-mkdir -p ${DB_FOLDER} ${JOOMLA_FOLDER} vendor
	-UID=$$(id -u) GID=$$(id -g) docker compose up --detach --build --remove-orphans

down:
	-UID=$$(id -u) GID=$$(id -g) docker compose down --remove-orphans

reset: down
	-rm -rf ${DB_FOLDER} ${JOOMLA_FOLDER} vendor
	-docker system prune --volumes

build_env:
	-if [ -f ./resources/config/.dev_env_build ] ; then ; else ./resources/scripts/build_dev_env.sh; fi
