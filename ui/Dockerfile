# Dockerfile for clawd.bot management UI (Node.js/React)
FROM node:20-alpine as build
WORKDIR /app
COPY ./ui/package.json ./ui/package-lock.json ./
RUN npm install --production=false
COPY ./ui ./
RUN npm run build

FROM node:20-alpine
WORKDIR /app
COPY --from=build /app/build ./build
COPY --from=build /app/node_modules ./node_modules
COPY ./ui/server.js ./server.js
EXPOSE 4000
CMD ["node", "server.js"]
