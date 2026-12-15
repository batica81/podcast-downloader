FROM node:26-alpine

WORKDIR /app

RUN apk add yarn
#RUN corepack enable

COPY package.json yarn.lock ./
RUN yarn install --frozen-lockfile

COPY . .

ENV PORT=3000
EXPOSE 3000

CMD ["yarn", "dev"]
