# Use Node.js base image
FROM node:20-alpine

WORKDIR /app

# Copy project files
COPY package.json package-lock.json* ./
COPY public ./public
COPY src ./src
COPY vite.config.js ./
COPY index.html ./  

# Set API base URL for Vite
ARG VITE_API_BASE=http://localhost:8081
RUN echo "VITE_API_BASE=${VITE_API_BASE}" > .env

# Install dependencies and build
RUN npm install --silent
RUN npm run build

# Install serve to host the frontend
RUN npm install -g serve

EXPOSE 3000
CMD ["serve", "-s", "dist", "-l", "3000"]