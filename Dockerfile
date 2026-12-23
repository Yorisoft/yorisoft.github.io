# Stage 1: Build the static Astro site using mise
FROM ghcr.io/jdx/mise:2026.10.4-debian AS builder
WORKDIR /app
COPY mise.toml ./
RUN mise trust && mise install
ENV PATH="/root/.local/share/mise/shims:$PATH"
COPY package.json package-lock.json ./
RUN mise run install
COPY . .
RUN mise run build

# Stage 2: Serve static files with custom Nginx config
FROM nginx:alpine AS runtime
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=builder /app/dist /usr/share/nginx/html
RUN chmod -R a+rX /usr/share/nginx/html
EXPOSE 80
