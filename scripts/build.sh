#!/bin/sh
set -eu

# Se placer à la racine du projet, quel que soit le répertoire courant.
cd "$(dirname "$0")/.."

mkdir -p build

cc -std=c11 -Wall -Wextra -Iinclude \
    -c src/inventory.c \
    -o build/inventory.o

cc -std=c11 -Wall -Wextra -Iinclude \
    -c src/inventory_io.c \
    -o build/inventory_io.o

ar rcs build/libinventory.a \
    build/inventory.o \
    build/inventory_io.o
