FROM node:18-alpine

WORKDIR /app

# Copy package files
COPY package*.json ./
COPY tsconfig.json .
COPY tailwind.config.js .
COPY postcss.config.js .

# Install dependencies
RUN npm install

# Copy source code
COPY src ./src
COPY public ./public

# Expose the port the app runs on
EXPOSE 3000

# Define the command to run the application in development mode
CMD ["npm", "run", "dev", "--", "-H", "0.0.0.0", "-p", "3000"]