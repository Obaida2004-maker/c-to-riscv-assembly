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
# if (taille < 2) return;
    li      t6, 2
    bltu    a1, t6, tri_nain_superopt_debut_epilogue

    mv      t0, a0            # p = tab
    addi    t1, a1, -1
    slli    t1, t1, 3
    add     t1, a0, t1        # end = &tab[taille-1]

loop:
    bge     t0, t1, tri_nain_superopt_debut_epilogue       # while (p < end)

    ld      t2, 0(t0)         # x = *p
    ld      t3, 8(t0)         # y = *(p+1)

    ble     t2, t3, forward

    # swap
    sd      t3, 0(t0)
    sd      t2, 8(t0)

    # if (p > tab) p--
    beq     t0, a0, loop
    addi    t0, t0, -8
    j       loop

forward:
    addi    t0, t0, 8
    j       loop



tri_nain_superopt_debut_epilogue:
    ret
    .size tri_nain_superopt, .-tri_nain_superopt