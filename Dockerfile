# Get a base image for docker hub
FROM  nginx:latest

# Remove the default nginx web content
RUN rm -rf /user/share/nginx/html/*

# Define working directory
WORKDIR /user/share/nginx/html/

# Copy from the host to the container
COPY . /user/share/nginx/html/

# Expose port
EXPOSE 80

# Start nginx in the foreground so the container stays running
CMD ["nginx", "-g", "daemon off;"]