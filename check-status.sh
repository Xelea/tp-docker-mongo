#!/bin/bash

if [ -f .env ]; then
  export $(sed 's/\r$//' .env | grep -v '^#' | xargs)
fi

mongo_eval() {
    docker exec mongo-blog mongosh \
        -u "$MONGODB_INITDB_ROOT_USERNAME" \
        -p "$MONGODB_INITDB_ROOT_PASSWORD" \
        --authenticationDatabase admin \
        --quiet --eval "$1"
}

if [ -z "$MONGODB_INITDB_ROOT_USERNAME" ] || [ -z "$MONGODB_INITDB_ROOT_PASSWORD" ]; then
    echo "Erreur: Variables introuvable dans .env"
    exit 1
fi

USER_ID=$(docker exec mongo-blog id -u)
if [ "$USER_ID" == "184" ] || [ "$USER_ID" == "999" ]; then
    echo "Succès : L'utilisateur est restreint (ID: $USER_ID), pas root."
elif [ "$USER_ID" != "0" ]; then
    echo "Succès: Utilisateur non-root détecté (ID: $USER_ID)." 
else
    echo "Erreur: Le service s'exécute en root (ID: 0). Non conforme." 
    exit 1
fi

COUNT_QUERY="db.getSiblingDB('${MONGODB_INITDB_DATABASE:-blog_db}').posts.countDocuments()"
QUERY_COUNT=$(mongo_eval "$COUNT_QUERY")

if [[ "$QUERY_COUNT" =~ ^[0-9]+$ ]] && [ "$QUERY_COUNT" -ge 5 ]; then
        echo "Succès: Accès a la base accordé, $QUERY_COUNT documents trouvés."
else
        echo "Erreur: Accès refusé ou données manquantes (Reçu: $QUERY_COUNT)"
    exit 1
fi

POSTS_QUERY="db.getSiblingDB('${MONGODB_INITDB_DATABASE:-blog_db}').posts.find().forEach(function(p){printjson(p);})"
echo "Contenu de blog_db :"
mongo_eval "$POSTS_QUERY"
