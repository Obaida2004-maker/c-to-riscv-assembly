/*
void tri_min(int64_t tab[], uint64_t taille)
{
    uint64_t i, j, ix_min;
    int64_t tmp;
    for (i = 0; i < taille - 1; i++) {
        for (ix_min = i, j = i + 1; j < taille; j++) {
            if (tab[j] < tab[ix_min]) {
                ix_min = j;
            }
        }
        tmp = tab[i];
        tab[i] = tab[ix_min];
        tab[ix_min] = tmp;
    }
}
*/
    .text
    .globl tri_min
/* void tri_min(int64_t tab[], uint64_t taille) */
/* DEBUT DU CONTEXTE
Fonction :
    tri_min : feuille 
Contexte :
    tab : registre a0
    taille : registre a1
    i : registre t0
    j : registre t1
    ix_min : registre t2
    tmp : registre t3
FIN DU CONTEXTE */
tri_min:
tri_min_fin_prologue:
    li t0,0
    addi t4,a1,-1
    
for:
    bge t0,t4,fin_for
    mv t2,t0
    addi t1,t0,1

forr:
    bge t1,a1,fin_forr
    slli t5, t1, 3
    add  t5, a0, t5
    
    slli t6,t2,3

    add t6,a0,t6
    ld t5,0(t5)
    ld t6,0(t6)
    bge t5,t6,non
    mv t2,t1
non:
    addi t1,t1,1
    j forr
fin_forr:
   
   



slli t5,t0,3

add t5,a0,t5

ld t3,0(t5)

slli t5,t2,3

add t5,a0,t5



ld t6,0(t5)

slli t5,t0,3

add t5,a0,t5
sd t6,0(t5)

slli t5,t2,3

add t5,a0,t5
sd t3,0(t5)
 addi t0,t0,1
 j for
fin_for:




tri_min_debut_epilogue:
    ret

