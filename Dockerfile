# Forge SPA React Vite runtime image.
#
# Stage builds this image directly from the customer repo root (RFC-0064:
# image build moved from deploy → stage). gate-build runs `npm ci` +
# `npm run build` before buildx (TASK-0062 flipped this from pnpm → npm to
# match Artificer's scaffold output), so the Vite output at ./dist exists
# in the build context. We copy those pre-built static assets into nginx's
# document root. .dockerignore excludes everything except dist/ so the
# context transfer stays tiny.
#
# Runtime posture: root nginx on port 80 (the alpine base default) —
# accepts the Trivy DS002 finding as an acknowledged risk for the demo
# tier. See the static/Dockerfile comment for the non-root reversion
# rationale.

FROM nginx:alpine

COPY ./dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
