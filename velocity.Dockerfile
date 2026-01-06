FROM alpine:latest AS build
ARG VELOCITY_URL=https://fill-data.papermc.io/v1/objects/ccc49f71751ece26568d3476392d6130c8b43f2e5f3a88313325b9278a52babd/velocity-3.4.0-SNAPSHOT-559.jar
ARG VELOCITY_SHA256=ccc49f71751ece26568d3476392d6130c8b43f2e5f3a88313325b9278a52babd

WORKDIR /minecraft

RUN wget $VELOCITY_URL -O velocity.jar
RUN echo "$VELOCITY_SHA256 velocity.jar" > checksum
RUN sha256sum -c checksum
RUN rm checksum

FROM openjdk:26-ea-29
ARG XMX=2048M
ARG XMS=1024M
ENV XMX=${XMX}
ENV XMS=${XMS}

COPY --from=build /minecraft /minecraft
RUN mkdir /minecraft/velocty
VOLUME /minecraft/velocity
WORKDIR /minecraft/velocity

ENTRYPOINT [ "sh", "-c", "exec java -Xmx$XMX -Xms$XMS -jar /minecraft/velocity.jar nogui" ]

