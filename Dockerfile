# Use official Node LTS image
FROM node:24-alpine

# Create app directory
WORKDIR /usr/src/app

# Copy package files first (for better layer caching)
COPY package*.json ./

# Install dependencies
RUN npm ci --omit=dev --ignore-scripts

# Copy app files (including public/css) before postinstall/scss
COPY . .

# Now run postinstall safely
RUN npm run postinstall

# Expose application port
EXPOSE 8080

# Start application
CMD ["npm", "start"]
