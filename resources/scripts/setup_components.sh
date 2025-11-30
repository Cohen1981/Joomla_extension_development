#!/bin/bash

config_read_file() {
    (grep -E "^${2}=" -m 1 "${1}" 2>/dev/null || echo "VAR=__UNDEFINED__") | head -n 1 | cut -d '=' -f 2-;
}

config_get() {
  # .env when started in make context. Else change to ../../.env
    val="$(config_read_file .env "${1}")";
    if [ "${val}" = "__UNDEFINED__" ]; then
        val="$(config_read_file config.cfg.defaults "${1}")";
    fi
    printf -- "%s" "${val%%[[:cntrl:]]}";
}
JOOMLA_FOLDER="$(config_get JOOMLA_FOLDER)"

#  ToDo Waiting for file synchronization at first startup. Synchronization seems to pause while script ist waiting.
while ! [ -f ${PWD}/${JOOMLA_FOLDER}/web.config.text ]
do
  echo "Waiting for file synchronization !";
  sleep 1;
done

# Waiting for auto install of joomla
while [ -d ${PWD}/${JOOMLA_FOLDER}/installation ]
do
  echo "Waiting for joomla installation to complete";
  sleep 1;
done

namespaceRoot="$(config_get NAMESPACE_ROOT)";
components="$(config_get COMPONENTS)";
if [ "${components}" != "__UNDEFINED__" ]; then
  for component in $components
  do
    echo "Setting up: $component";
    mkdir -v -p ${PWD}/src/${namespaceRoot}/Component/${component^}/Administrator;
    mkdir -v -p ${PWD}/src/${namespaceRoot}/Component/${component^}/Site;
    mkdir -v -p ${PWD}/src/media/com_${component}

    if ! [ -L ./${JOOMLA_FOLDER}/administrator/components/com_${component}/Administrator ] ;
      then
        ln -sr ${PWD}/src/${namespaceRoot}/Component/${component^}/Administrator ${PWD}/${JOOMLA_FOLDER}/administrator/components/com_${component};
        ln -sr ${PWD}/src/${namespaceRoot}/Component/${component^}/Site ${PWD}/${JOOMLA_FOLDER}/components/com_${component};
        ln -sr ${PWD}/src/media/com_${component} ${PWD}/${JOOMLA_FOLDER}/media/com_${component};
    fi
  done
fi

modules="$(config_get MODULES)";
if [ "${modules}" != "__UNDEFINED__" ]; then
  for module in $modules
  do
    echo "Setting up: $module";
    mkdir -v -p ${PWD}/src/${namespaceRoot}/Module/${module^}/Site;
  done
fi

#SITE_TEMPLATES
templates="$(config_get SITE_TEMPLATES)";
if [ "${templates}" != "__UNDEFINED__" ]; then
  for template in $templates
  do
    echo "Setting up: $template";
    mkdir -v -p ${PWD}/src/templates/${template};
    mkdir -v -p ${PWD}/src/media/templates/site/${template};
  done
fi

#ADMIN_TEMPLATES

#PLUGINS
