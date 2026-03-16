if [ -z "$DOCKER_HOST_IP" ] ; then
    if [ ! -z "$DOCKER_HOST" ] ; then
      echo using ${DOCKER_HOST?}
      XX=${DOCKER_HOST%\:*}
      export DOCKER_HOST_IP=${XX#tcp\:\/\/}
    fi
fi


if [ -z "$DOCKER_HOST_IP" ] ; then
  echo DOCKER_HOST_IP is not set - localhost will be used
else
  echo DOCKER_HOST_IP is ${DOCKER_HOST_IP}
fi

export COMPOSE_HTTP_TIMEOUT=240
export EVENTUATE_COMMON_VERSION=0.15.0.RELEASE
export EVENTUATE_MESSAGING_KAFKA_IMAGE_VERSION=0.15.0.RELEASE
export EVENTUATE_CDC_VERSION=0.13.0.RELEASE
export EVENTUATE_SAGA_VERSION=0.19.0.RELEASE
export EVENTUATE_JAVA_BASE_IMAGE_VERSION=BUILD-15
