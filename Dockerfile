FROM debian:trixie-slim

LABEL dockerhub="https://hub.docker.com/r/antlafarge/gluefiles"
LABEL github="https://github.com/antlafarge/gluefiles"
LABEL maintainer.name="Antoine Lafarge"
LABEL maintainer.email="ant.lafarge@gmail.com"
LABEL maintainer.github="https://github.com/antlafarge"
LABEL maintainer.dockerhub="https://hub.docker.com/u/antlafarge"

ENV LANG="C.UTF-8"
ENV LC_ALL="C.UTF-8"

RUN apt-get update && \
    apt-get install -y --no-install-recommends libatomic1 && \
    rm -rf /var/lib/apt/lists/* && \
    mkdir -p -m 777 /app && \
    chown 1000:100 /app

COPY --chown=1000:100 --chmod=777 ./dist/gluefiles /app

WORKDIR /files

ENTRYPOINT ["/app/gluefiles"]
