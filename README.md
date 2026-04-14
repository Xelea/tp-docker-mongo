# TP MongoDB Docker - B2 INFO CYBER

Ce projet déploie un conteneur MongoDB sécurisé avec initialisation automatique.

## Installation et Lancement
1. Créer le fichier `.env` à partir du `.env.example`.
2. Build de l'image :
   `docker build -t admin/mongo-blog:1.0.0 .`
3. Lancement :
   `docker run -d --name mongo-blog --env-file .env -p 27017:27017 admin/mongo-blog:1.0.0`

## Script de Viabilité
Exécutez `./check-status.sh` pour vérifier la conformité (Non-root & Accès DB).

## Preuves de fonctionnement (Livrables)

### 1. Succès du script de viabilité
![Succès](./images/capture1.png)

### 2. Erreur du validateur de schéma (Test JSON Schema)
Test d'insertion invalide (vues en string) :
![Erreur Schéma](./images/capture2.png)

### 3. État du conteneur (docker ps)
![Docker PS](./images/capture3.png)

### 4. Contenu de la collection posts (Articles de test)
![Find posts](./images/capture4.png)

## Docker Hub
Lien : [xelea/mongo-blog](https://hub.docker.com/r/xelea/mongo-blog)
Tag : 1.0.0