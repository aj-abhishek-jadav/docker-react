FROM node:23-alpine AS builder
WORKDIR '/app'
COPY package.json .
RUN npm install
COPY . .
RUN npm run build

# ANY SINGLE block or phase can only have one FROM instruction

FROM nginx:alpine
COPY --from=builder /app/build /usr/share/nginx/html