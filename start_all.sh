#!/bin/bash

echo "Démarrage des micro-frontends..."

(cd mfe-header && npm install && npm start) &
(cd mfe-lobby && npm install && npm start) &
(cd mfe-catalog && npm install && npm start) &
(cd mfe-cart && npm install && npm start) &
(cd shell && npm install && npm start) &

echo "Tous les services sont en cours de lancement."
echo "Appuyez sur Ctrl+C pour tout arrêter."
wait
