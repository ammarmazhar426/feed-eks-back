# =========================
# Stage 1: Build Stage
# =========================
FROM node:18 AS builder

WORKDIR /app

# package files copy
COPY package*.json ./

# install all dependencies (including dev for build if needed)
RUN npm install

# copy source code
COPY . .

# (optional) build step if you use TypeScript / build tools
# RUN npm run build


# =========================
# Stage 2: Production Stage
# =========================
FROM node:18-alpine

WORKDIR /app

# copy only package files
COPY package*.json ./

# install ONLY production dependencies
RUN npm install --only=production

# copy built app from builder stage
COPY --from=builder /app ./

# expose port
EXPOSE 5000

# start app
CMD ["npm", "start"]




#FROM node:18

#WORKDIR /app

#COPY package*.json ./

#RUN npm install

#COPY . .

#EXPOSE 5000

#CMD ["npm", "start"]

