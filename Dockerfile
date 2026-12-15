FROM node:22-alpine

WORKDIR /app

RUN npm install -g pnpm@10

COPY my-app/package.json my-app/pnpm-lock.yaml my-app/pnpm-workspace.yaml ./

RUN pnpm install --frozen-lockfile

COPY my-app/ .

RUN pnpm run build

EXPOSE 3000

CMD ["pnpm", "start"]