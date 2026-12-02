FROM nginx:alpine

RUN grep -q "image/avif" /etc/nginx/mime.types || sed -i 's|}|    image/avif avif;\n}|' /etc/nginx/mime.types
RUN grep -q "image/webp" /etc/nginx/mime.types || sed -i 's|}|    image/webp webp;\n}|' /etc/nginx/mime.types

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY vantage-advisory-homepage.html /usr/share/nginx/html/
COPY ["vantage-advisory-service-page-proposal (2).html", "/usr/share/nginx/html/"]
COPY images /usr/share/nginx/html/images

EXPOSE 8080
