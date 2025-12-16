# Use a Node.js base image
FROM node:20-alpine AS development

# Set the working directory in the container
WORKDIR /app

# Copy package.json and package-lock.json to leverage Docker cache
COPY package*.json ./

# Install project dependencies
RUN npm install

# Copy all project files
COPY . .

# Expose the port your Vue app runs on (default for Vue CLI is 8080, Vite might be 5173)
EXPOSE 5173

# Command to run the application
# CMD ["npm", "run", "dev"] 
# If using Vite and 'npm run dev', you might need to specify the host
CMD ["npm", "run", "dev", "--", "--host"] 
