FROM alpine:latest AS build
ARG PAPER_URL=https://fill-data.papermc.io/v1/objects/5be84d9fc43181a72d5fdee7e3167824d9667bfc97b1bf9721713f9a971481ca/paper-1.21.11-88.jar
ARG PAPER_SHA256=5be84d9fc43181a72d5fdee7e3167824d9667bfc97b1bf9721713f9a971481ca

WORKDIR /minecraft

RUN wget $PAPER_URL -O paper.jar
RUN echo "$PAPER_SHA256 paper.jar" > checksum
RUN sha256sum -c checksum
RUN rm checksum

FROM openjdk:26-ea-29
ARG XMX=2048M
ARG XMS=1024M
ENV XMX=${XMX}
ENV XMS=${XMS}

COPY --from=build /minecraft /minecraft
RUN mkdir /minecraft/server
RUN echo "eula=true" > /minecraft/server/eula.txt
VOLUME /minecraft/server
WORKDIR /minecraft/server

ENTRYPOINT ["sh", "-c","exec java -Xmx$XMX -Xms$XMS -DPaper.IgnoreJavaVersion=true -jar /minecraft/paper.jar nogui"]

