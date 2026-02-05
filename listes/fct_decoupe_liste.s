/*
struct cellule_t *decoupe_liste(struct cellule_t *l, struct cellule_t **l1, struct cellule_t **l2)
{
    struct cellule_t fictif1, fictif2;
    *l1 = &fictif1;
    *l2 = &fictif2;
    while (l != NULL) {
        if (l->val % 2 == 1) {
            (*l1)->suiv = l;
            *l1 = l;
        } else {
            (*l2)->suiv = l;
            *l2 = l;
        }
        l = l->suiv;
    }
    (*l1)->suiv = NULL;
    (*l2)->suiv = NULL;
    *l1 = fictif1.suiv;
    *l2 = fictif2.suiv;
    return l;
}
*/
    .text
    .globl decoupe_liste
/*
Fonction feuille : A priori pile inchangée, mais besoin de l'adresse des
variables locales => implantation des variables locales en pile.
Besoin de 2*2 mots de 64 bits dans la pile (PILE+32)
-> fictif1 à sp+0, fictif2 à sp+16
   (2 mots mémoire chacun : un pour le champ val, un pour le champ suiv)

DEBUT DU CONTEXTE
Fonction :
  decoupe_liste : feuille
Contexte :
  l             : registre a0    # paramètre de type (struct cellule_t *)
  l1            : registre a1    # paramètre de type (struct cellule_t **)
  l2            : registre a2    # paramètre de type (struct cellule_t **)
  fictif2.suiv  : pile *(sp+24)  # champ de type (cellule_t *)
  fictif2.val   : pile *(sp+16)  # champ de type (int64_t)
  fictif1.suiv  : pile *(sp+8)   # champ de type (cellule_t *)
  fictif1.val   : pile *(sp+0)   # champ de type (int64_t)
FIN DU CONTEXTE */
decoupe_liste:
    addi sp,sp,-32
    sd zero,8(sp)
    sd zero,24(sp)

      
    

decoupe_liste_fin_prologue:
    
    addi t0,sp,0
    sd t0,0(a1)
    addi t0,sp,16
    sd t0,0(a2)

while:
    li t2,1
    beqz a0,fin
    ld t0,0(a0)
    andi t1,t0,1
    
    bne t1,t2,else
    ld t3,0(a1)
    sd a0,8(t3)
    

    sd a0,0(a1)
    j  ff 

else:

    ld t3,0(a2)
    sd a0,8(t3)
    

    sd a0,0(a2)

    
ff:
    ld t5,8(a0)
    mv a0,t5
    j  while  # jump to  while
    


fin:
    li t2,0
    ld t3,0(a1)
    sd t2,8(t3)
    ld t3,0(a2)
    sd t2,8(t3)
    ld t2,8(sp)
    sd t2,0(a1)
    ld t2,24(sp)
    sd t2,0(a2)

    





decoupe_liste_debut_epilogue:
    addi sp,sp,32
    ret
