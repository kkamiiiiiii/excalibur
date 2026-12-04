FROM golang:latest

WORKDIR /app

COPY . .

# Wchodzimy do folderu src i tam budujemy aplikację
RUN cd src && go build -o /Excalibur

CMD [ "/Excalibur" ]
