FROM node:24

RUN mkdir /opt/refacto
WORKDIR /opt/refacto

RUN curl --location https://github.com/davidje13/Refacto/releases/download/20250912-172103/build.tar.gz -o refacto.tar.gz \
    && tar xf refacto.tar.gz \
    && npm install

CMD ["/opt/refacto/index.js"]
