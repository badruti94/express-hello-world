# Written by blitz.cloud for this project. It is yours now: blitz.cloud
# builds from it as it is, and you can change it like any other file.
FROM node:22-bookworm-slim
WORKDIR /app
RUN chown node:node /app
USER node
COPY --chown=node:node . .
RUN npm ci
ENV NODE_ENV=production PORT=3001 HOST=0.0.0.0
EXPOSE 3001
CMD ["npm", "start"]
