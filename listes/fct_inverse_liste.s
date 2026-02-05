/*
void inverse_liste(struct cellule_t **l)
{
   struct cellule_t *res, *suiv;
   res = NULL;
   while (*l != NULL) {
       suiv = (*l)->suiv;
       (*l)->suiv = res;
       res = *l;
       *l = suiv;
   }
   *l = res;
}
*/
    .text
    .globl inverse_liste
/* void inverse_liste(struct cellule_t **l) */
/* DEBUT DU CONTEXTE
Fonction :
    inverse_liste : feuille 
Contexte :
    l : registre a0
    res : registre t0
    suiv : registre t1
FIN DU CONTEXTE */
inverse_liste:
inverse_liste_fin_prologue:
    li t0,0

while:
    ld t3,0(a0)
    beqz t3,fin
    ld t1,8(t3)
    sd t0,8(t3)
    sd t0,0(a0)
    sd t1,0(a0)
    j while
fin:
sd t0,0(a0)
inverse_liste_debut_epilogue:
    ret
