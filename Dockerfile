# Use Node.js official image
FROM node:18

# Set working directory
WORKDIR /app

# Copy all files
COPY . .

# Install dependencies
RUN npm install

# Expose the port your app uses
EXPOSE 3000

# Start the server
CMD ["node", "server.js"]