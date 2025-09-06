# Use official Node.js runtime as base image
FROM node:18-alpine

# Install system dependencies including bash
RUN apk add --no-cache bash git

# Verify npm is available
RUN node --version && npm --version

# Set working directory
WORKDIR /app

# Copy package files first for better Docker layer caching
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy source code
COPY . .

# Expose port
EXPOSE 3000

# Start development server
CMD ["npm", "start"] 