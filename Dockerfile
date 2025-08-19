# Multi-stage Dockerfile for a minimal production image
FROM node:20-slim AS builder

# Create app directory
WORKDIR /app

# Copy package manifests first and install production deps
COPY package*.json ./
RUN npm ci --only=production

# Copy application source
COPY . .

FROM node:20-slim AS runner
WORKDIR /app

# Set production environment
ENV NODE_ENV=production

# Copy only what we need from builder
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/package*.json ./
COPY --from=builder /app/my-fullstack-app ./my-fullstack-app

# Expose the port the app listens on (default 3000)
EXPOSE 3000

# Use the same start script as in package.json
CMD ["npm", "run", "start"]
