# Development image. compose.yaml bind-mounts the source over /app; this image only
# supplies Linux node_modules, which seed the admin_node_modules volume.
FROM node:24-bookworm-slim
WORKDIR /app

RUN npm install -g pnpm@12.11.2
# No .git in the image, so skip husky's hook install
ENV HUSKY=0

COPY package.json pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile

EXPOSE 5173
CMD ["pnpm", "run", "dev"]
