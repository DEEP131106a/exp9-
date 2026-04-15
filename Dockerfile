# Use Node.js 20 on Alpine Linux for a lightweight image
FROM node:20-alpine AS build

# Set the working directory
WORKDIR /app

# Copy package configuration
COPY package*.json ./

# Install dependencies (ignoring scripts for security)
RUN npm install --ignore-scripts

# Copy the rest of the application files
COPY . .

# Run the build script
RUN npm run build

# Use a lightweight web server to serve the static content
FROM nginx:alpine
COPY --from=build /app/build /usr/share/nginx/html

# Expose port 80
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
