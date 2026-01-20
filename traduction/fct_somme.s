/*
uint64_t somme(void)
{
    uint64_t i;
    uint64_t res = 0;
    for (i = 1; i <= 10; i++) {
        res = res + i;
    }
    return res;
}
*/
    .text
    .globl somme, entry
/* DEBUT DU CONTEXTE
Fonction :
    somme : feuille 
Contexte :
    i: registre t0
    res: registre t1
FIN DU CONTEXTE */
entry:
somme:
somme_fin_prologue:
    /* uint64_t res = 0; */
    li   t1, 0

    /* for (i = 1; i <= 10; i++)  */
    li   t0, 1
    li t2,10

for:
    bgt t0,t2,Retour 

    add t1,t1,t0

    add t0,t0,1

    j for

Retour:
    mv a0,t1




somme_debut_epilogue:
    /* éteindre la machine virtuelle QEMU. */
eteindre_qemu:
    li   a0, 0x100000
    li   a1, 0x5555
    sw   a1, 0(a0)
    ret # pour l'infrastructure d'évaluation automatique
