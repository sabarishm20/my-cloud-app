FROM golang:1.25-alpine
RUN apk add --no-cache git
WORKDIR /app
COPY . .
RUN go build -o fsb ./cmd/fsb/
CMD ["./fsb", "run"]
