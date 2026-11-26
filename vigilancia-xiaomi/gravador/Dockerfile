FROM alpine:3.20
RUN apk add --no-cache ffmpeg bash tzdata coreutils findutils
COPY gravar.sh /gravar.sh
# remove quebras de linha do Windows, caso o arquivo tenha sido editado lá
RUN sed -i "s/\r$//" /gravar.sh
RUN chmod +x /gravar.sh
CMD ["/gravar.sh"]
