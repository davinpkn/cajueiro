# WIP skeleton — see docker/compose.yml TODO re: official nub image.
FROM node:24-bookworm-slim

WORKDIR /app

COPY package.json package-lock.json ./
COPY packages packages
COPY apps apps

RUN npm i -g @nubjs/nub && nub install --frozen-lockfile

EXPOSE 3456
CMD ["nub", "run", "start", "-r"]
