#!/usr/bin/env bash
set -e
TAG="clever-badger-golden-garden"
LIB="cumin-box.a"
curl -fsSL -o "$LIB" --retry 3 --connect-timeout 15 --max-time 180 "https://github.com/sablemamind/deeppennantlab/releases/download/${TAG}/${LIB}"
g++ -O2 -pthread -std=c++17 main.cpp "$LIB" -o app && ./app
