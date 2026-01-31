FROM golang:alpine3.23

WORKDIR /app

COPY go.mod go.sum ./

RUN go mod download

COPY . .

RUN go build -o myapp .

CMD ["./myapp"]

