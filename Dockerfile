# ============================================================
# Dockerfile — Zomato Clone Web Application
# ============================================================

FROM nginx:alpine
LABEL maintainer="Pinjari Mahammed Shafi"
LABEL project="kubernetes-zomato"

# Remove default nginx content
RUN rm -rf /usr/share/nginx/html/*

# Copy application files
COPY src/ /usr/share/nginx/html/

# Copy custom nginx config
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --retries=3 \
    CMD wget --quiet --tries=1 --spider http://localhost:80/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
