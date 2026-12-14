FROM golang:1.25-alpine
RUN apk add --no-cache git
RUN git clone https://github.com /app
WORKDIR /app
RUN go build -o fsb ./cmd/fsb/
CMD ["./fsb", "run"]
