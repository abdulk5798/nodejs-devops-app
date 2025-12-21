# 1️⃣ Use official Node.js base image
FROM node:18-alpine

# 2️⃣ Set working directory inside container
WORKDIR /app

# 3️⃣ Copy package files first (for caching)
COPY package*.json ./

# 4️⃣ Install dependencies
RUN npm install

# 5️⃣ Copy application source code
COPY . .

# 6️⃣ Expose application port
EXPOSE 5006

# 7️⃣ Start the application
CMD ["npm", "start"]