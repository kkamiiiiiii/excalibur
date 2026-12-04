FROM golang:latest

WORKDIR /app

COPY . .

# Inicjalizuje moduł Go, pobiera zależności i buduje plik wykonywalny z bieżącego folderu (.)
RUN go mod init excalibur || true && go mod tidy && go build -o Excalibur .

CMD [ "./Excalibur" ]
