# Development stage
FROM node:18-alpine AS development
WORKDIR /app

# Install pnpm globally
RUN npm install -g pnpm

COPY package.json pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile

COPY . .

# Production stage
FROM node:18-alpine AS production
WORKDIR /app

ENV NODE_ENV production

# Install pnpm globally
RUN npm install -g pnpm

COPY --from=development /app/public ./public
COPY --from=development /app/.next ./.next
COPY --from=development /app/package.json ./
COPY --from=development /app/pnpm-lock.yaml ./
COPY --from=development /app/next.config.mjs ./
COPY --from=development /app/prisma ./prisma

# Install production dependencies
RUN pnpm install --prod

EXPOSE 3000
CMD ["pnpm", "start"]