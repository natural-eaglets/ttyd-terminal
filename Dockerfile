FROM tsl0922/ttyd:latest

RUN apk add --no-cache bash curl git

CMD sh -c "ttyd -p ${PORT:-8080} -W bash"