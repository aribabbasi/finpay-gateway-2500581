FROM nginx:alpine
COPY config/gateway.json /usr/share/nginx/html/index.html
EXPOSE 80
