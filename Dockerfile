# Use a lightweight web server image
FROM nginx:alpine@sha256:25a0ee122bb000ec1286aa01f6dd34c8e01fb1a2c730e723398c513093cdc2c8

# Takes the security fixes released after the base image was built.
RUN apk upgrade --no-cache

# Copy the index.html to the nginx html directory
COPY index.html /usr/share/nginx/html/index.html