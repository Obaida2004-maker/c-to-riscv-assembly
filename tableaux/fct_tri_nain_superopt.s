/*
void tri_nain(int64_t tab[], uint64_t taille)
{
    uint64_t i = 0;
    while(i < taille - 1) {
        if (tab[i] > tab[i+1]) {
            int64_t tmp = tab[i];
            tab[i] = tab[i+1];
            tab[i + 1] = tmp;
            if (i > 0) {
                i = i - 1;
            }
        } else {
            i = i + 1;
        }
    }
}
*/

    .text
    .globl tri_nain_superopt
/* Version encore plus optimisée sans rien respecter (tout se perd ma bonne dame !).

Optimisations effectuées:
  - Partage des lectures mémoires et des calculs d'adresses
  - Calcul de taille - 1 en dehors de la boucle
  - À compléter avec vos autres optimisations

DEBUT DU CONTEXTE
Fonction :
    tri_nain_superopt : feuille
Contexte :
#   À compléter pour vous, mais laissez tout en commentaire (après '#'), sauf les paramètres
    tab : registre a0
    taille : registre a1
    
FIN DU CONTEXTE */
tri_nain_superopt:
tri_nain_superopt_fin_prologue:
    li t0,0
    addi t2,a1,-1
while:

    bge t0,t2,fin_while
    slli t3,t0,3
    add t3,a0,t3

    ld t4,0(t3)

    addi t5,t0,1
    slli t6,t5,3
    add t6,a0,t6
    ld t5,0(t6)

    ble t4,t5,else

    

    mv t1,t4

    

    sd t5,0(t3)
    

    sd t1,0(t6)


    blez t0,while
    addi t0,t0,-1
    j while

else:
 addi t0,t0,1
 j while

fin_while:

tri_nain_superopt_debut_epilogue:
    ret