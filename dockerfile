# ---------- Stage 1: Build the frontend ----------
FROM node:18-alpine as build

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .
RUN npm run build

# ---------- Stage 2: Serve using Nginx ----------
FROM nginx:alpine

# Copy build output to nginx HTML folder
COPY --from=build /app/dist /usr/share/nginx/html
# OR for React
# COPY --from=build /app/build /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
