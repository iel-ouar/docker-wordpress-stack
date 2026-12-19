FROM debian:12

# install Nginx web server and Openssl for certificates
RUN apt update && apt install -y nginx openssl

#create the directory for the ssl certificates
RUN mkdir -p /etc/nginx/ssl && \
    # generate a self-certificate valid for 365
    openssl req -x509 -nodes -days 365 \
        #specify the RSA key size // rsa algo used to generate (pub/priv)keys
        --newkey rsa:2048 \
        #set the path to save the generated privite key
        --keyout /etc/nginx/ssl/inception.key \
        #set the path to save the generated certificate
        --out /etc/nginx/ssl/inception.crt \
        # Pass the certificate subject details automatically (*CN should be my domain name)
        -subj "/C=MA/ST=Casablanca/L=Casablanca/O=iel-ouar.42/CN=iel-ouar.42.fr" \
    # clean APT caches 
    && apt clean && rm -rf /var/lib/apt/lists/*

# copy the custom Nginx configuration
COPY conf/default.conf /etc/nginx/conf.d/default.conf

EXPOSE 443

#start Nginx in the foreground 
CMD ["nginx", "-g", "daemon off;"]
