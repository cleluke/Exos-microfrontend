#!/bin/bash
npm start --prefix mfe-catalog &
npm start --prefix mfe-header &
npm start --prefix mfe-lobby &
npm start --prefix shell &
wait
