FROM node:18

# Set the working directory
WORKDIR /usr/src/app

# Install nodemon and concurrently globally
RUN npm install -g nodemon concurrently

# Copy and install dependencies for the frontend
COPY FrontEnd/package*.json ./FrontEnd/
WORKDIR /usr/src/app/FrontEnd
RUN npm install

# Debugging: List the contents of the FrontEnd directory
RUN ls -la /usr/src/app/FrontEnd

# Set environment variables for the build process
ARG VITE_API_URL=http://localhost:5000/api
ENV VITE_API_URL=$VITE_API_URL

# Build the frontend
RUN npm run build

# Copy the frontend build output to the backend's public directory
WORKDIR /usr/src/app
RUN mkdir -p BackEnd/public
COPY FrontEnd/dist BackEnd/public

# Copy and install dependencies for the backend
COPY BackEnd/package*.json ./BackEnd/
WORKDIR /usr/src/app/BackEnd
RUN npm install

# Copy the source code for both frontend and backend
WORKDIR /usr/src/app
COPY FrontEnd ./FrontEnd
COPY BackEnd ./BackEnd

# Expose the ports for both frontend (Vite) and backend (Express)
EXPOSE 5173 5000

# Command to run both frontend and backend in development mode
CMD ["concurrently", "cd /usr/src/app/BackEnd && npm run dev", "cd /usr/src/app/FrontEnd && npm run dev"]