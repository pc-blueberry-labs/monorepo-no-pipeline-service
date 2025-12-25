FROM golang:1.21-alpine AS build
WORKDIR /app/backend
COPY backend/go.mod .
COPY backend/*.go .
RUN go build -o server .

FROM alpine:latest
WORKDIR /app
COPY --from=build /app/backend/server .
CMD ["./server"]

