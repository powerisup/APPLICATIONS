FROM node:20
WORKDIR /usr/src/app

# Copy package files (remove inline comment)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy application files
COPY . .

EXPOSE 10000
CMD ["npm", "start"]
