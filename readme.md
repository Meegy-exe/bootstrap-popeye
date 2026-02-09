# Bootstrap Popeye
Essai et découverte &amp; Docker.
**Etudiante :** Alison Dehaies - Promo 2027


# Fonctionnalités
* :
- 
- 

# Architecture du projet
Le projet se compose de deux dossiers :
* 
* 


------------------------------------------------
          INSTALLATION SOUS LINUX (ubuntu)
------------------------------------------------

## Pré-requis
Pour faire tourner ce projet, vous avez besoin de :
1. **Docker** (node.js sera installé automatiquement)
1. **Un compte github** (et une clé SSH configurée)
2. **Un serveur local PHP** (via le terminal).
3. **Git** (pour cloner le projet)



1. Installation Docker
### Vérifier la version d'installation Docker
docker --version

### Mettre à jour et installer les bases
sudo apt-get update
sudo apt-get install ca-certificates curl

### Créer le dossier pour la clé de sécurité
sudo install -m 0755 -d /etc/apt/keyrings

### Télécharger la clé Docker
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

### Ajouter le dépôt Docker à la liste de sources
`echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null`

### Installer et mettre à jour
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

Puis redémarrer la session pour prendre en compte les changements.

## PRATIQUE
### Raccourcis docker
sudo usermod -aG docker $USER

## AU CAS OU :
### Nettoyer des mauvaises installations Docker :
sudo apt-get remove docker.io docker-doc docker-compose docker-compose-v2 podman-docker containerd runc


### Choisir une image 
https://hub.docker.com/

### Pull des images
(s'il y a un message d'erreur, créez vous un compte et connectez vous)
docker pull nginx

### Lister les images
docker images


### Lancer un conteneur
(le conteneur fonctionnera en arrière-plan)
docker run -d nginx
(cela devrait afficher un identifiant)

Pour voir le conteneur en fond :
docker ps

### Arrêter le conteneur
docker stop numéro-d-identifiant

### Supprimer un conteneur
docker rm numéro-d-identifiant

### Run une version spécifique
docker run -d nginx:1.18

### Run sous un port précis
docker run -d -p 8080:80 nginx

### Accéder au side
Ne confondez pas le port du container avec le port de l'host.
Le premier correspond au port sur lequel l'application écoute à l'intérieur du conteneur, et le second est le port sur lequel l'application est accessible depuis l'hôte (et depuis l'extérieur).

http://localhost:8080


### Chercher l'ID du conteneur
(L'ID change à chaque run)
docker ps

### Afficher la date du conteneur en cours d'execution
docker exec <ID> date

### Afficher les logs
docker logs <ID>

### Afficher les logs en temps réél
docker logs -f <ID>


e3b1c0b961e9

docker exec e3b1c0b961e9 date

b9bfd620fe68fd07e3e066a9b1f5f3142c3576ef2812032c94ea8485c67ed856

-----------------------------------------------
              DOCS UTILES
-----------------------------------------------

INSTALL :
https://doc.ubuntu-fr.org/docker


COMMANDES DOCKERS :
https://blog.stephane-robert.info/docs/conteneurs/moteurs-conteneurs/docker/cli/
https://docs.docker.com/reference/cli/docker/