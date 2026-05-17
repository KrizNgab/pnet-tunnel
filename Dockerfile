FROM alpine:latest
RUN apk add --no-cache wget tar
RUN wget https://github.com/fatedier/frp/releases/download/v0.54.0/frp_0.54.0_linux_amd64.tar.gz \
    && tar -zxvf frp_0.54.0_linux_amd64.tar.gz \
    && mv frp_0.54.0_linux_amd64 /frp

# Bikin file config frps langsung di dalem Docker
RUN echo -e "[common]\nbind_port = 7000\nvhost_http_port = 8080\ntoken = kritpnet123" > /frp/frps.ini

EXPOSE 7000 8080
CMD ["/frp/frps", "-c", "/frp/frps.ini"]
