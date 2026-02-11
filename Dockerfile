# dans notre notice on va définir une image personnalisée pour lapp node.js

# par rapport à l'image donnée debian:bookworm-slim.
FROM debian:bookworm-slim

# installe nodejs et npm
RUN apt-get update && apt-get install -y nodejs npm

# copie le code de lapp dans limage
COPY . .

# installe les dépendances de lapp
RUN npm install

# on configure le port 
EXPOSE 3000

# définit la commande pratique pour lancer lapp
CMD ["node", "app.js"]