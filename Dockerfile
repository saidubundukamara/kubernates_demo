FROM node:18-alpine AS base

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --omit=dev

# Copy app source
COPY . .

# Run as non-root 
USER node
EXPOSE 3000
ENV NODE_ENV=production
CMD ["npm", "start"]