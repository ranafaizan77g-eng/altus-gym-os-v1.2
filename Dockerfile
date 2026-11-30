FROM node:22-bookworm-slim
WORKDIR /app
ENV HOST=0.0.0.0
ENV PORT=3000
RUN npm install --global npm@10.9.9
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build:standalone
RUN npm prune --omit=dev
ENV NODE_ENV=production
RUN chmod -R go+rX /app && install -d -m 0700 -o node -g node /app/.data
USER node
EXPOSE 3000
CMD ["npm","run","start:standalone"]
