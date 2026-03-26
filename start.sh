#!/bin/bash

echo "========================================="
echo "Starting all Micro-Frontends..."
echo "========================================="

# Start each micro-frontend in the background
(cd mfe-header && npm install && npm start) &
(cd mfe-lobby && npm install && npm start) &
(cd mfe-catalog && npm install && npm start) &
(cd mfe-cart && npm install && npm start) &
(cd shell && npm install && npm start) &

# Catch Ctrl+C and kill all background jobs
trap "trap - SIGTERM && kill -- -$$" SIGINT SIGTERM EXIT

echo "Tout est lancé en arrière-plan !"
echo "Pour tout arrêter, faites Ctrl+C"

wait
