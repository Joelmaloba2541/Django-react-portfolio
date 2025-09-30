# frontend/Dockerfile
# Build stage
FROM node:18-alpine AS builder
WORKDIR /app
ENV NODE_ENV=production

COPY frontend/package*.json ./
COPY frontend/yarn.lock ./
RUN npm ci

COPY frontend/ ./
RUN npm run build

# Production stage (nginx)
FROM nginx:stable-alpine
COPY --from=builder /app/dist /usr/share/nginx/html

# Optional: copy custom nginx conf if you need API proxying
# COPY deploy/nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
