FROM debian:buster

# Install nginx and openssl
RUN apt -y update && \
    apt install -y nginx openssl && \
    apt clean

# Copy certificate-generation and Nginx setup script
COPY ./tools/script.sh /script.sh


# Make sure the script is executable
RUN chmod +x /script.sh

# Run the script when the container starts
CMD [ "/script.sh" ]