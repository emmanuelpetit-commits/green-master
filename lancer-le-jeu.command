#!/bin/bash
# Double-clic sur Mac : ouvre Green Master V2 dans le navigateur (le jeu ne s'ouvre pas en double-cliquant sur index.html)
cd "$(dirname "$0")"
( sleep 1; open "http://localhost:8777/" ) &
python3 -m http.server 8777
