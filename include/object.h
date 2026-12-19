#ifndef OBJECT_H
#define OBJECT_H
#include "prix.h"

typedef struct {
	char nom[16];         // Nom avec une limite de 16 caractères
	char description[32]; // Description de 32 caractères
	int  nbStock;         // Nombre du produit en stock
	Prix prix;            // Prix
} Object;

#endif