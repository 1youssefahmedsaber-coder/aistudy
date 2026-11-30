# Unpacks the project from ai-study-room.zip during the build,
# so the repo only needs to contain the archive + this file.
FROM node:20-alpine
WORKDIR /app
RUN apk add --no-cache unzip
COPY ai-study-room.zip /tmp/app.zip
RUN unzip -q /tmp/app.zip -d /app && rm /tmp/app.zip
RUN npm ci --omit=dev
ENV NODE_ENV=production DATA_DIR=/app/data
EXPOSE 3000
CMD ["node", "server.js"]
