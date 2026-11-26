FROM alpine:3.20
RUN apk add --no-cache ffmpeg bash tzdata coreutils findutils
COPY gravar.sh /gravar.sh
RUN chmod +x /gravar.sh
CMD ["/gravar.sh"]
