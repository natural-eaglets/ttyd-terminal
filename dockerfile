FROM tsl0922/ttyd:latest

RUN apk add --no-cache openssh-client

ENV PORT=8080

CMD sh -c "ttyd -p ${PORT} -c ${TTYD_USER}:${TTYD_PASSWORD} -W ssh -o StrictHostKeyChecking=no ${VM_USER}@${VM_HOST}"
