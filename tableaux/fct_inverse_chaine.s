/*
void inverse_chaine(char *ptr, uint64_t taille)
{
    char tmp;
    int64_t dep = taille - 1;
    while (dep > 0) {
        tmp = *ptr;
        *ptr = ptr[dep];
        ptr[dep] = tmp;
        dep = dep - 2;
        ptr++;
    }
}
*/
    .text
    .globl inverse_chaine
/*void inverse_chaine(char *ptr, uint64_t taille) */
/* DEBUT DU CONTEXTE
Fonction :
    inverse_chaine : feuille
Contexte :
    ptr     : registre a0  # paramètre de type (char *)
    taille  : registre a1  # paramètre de type (uint64_t)
    tmp     : registre t0  # variable locale de type (char)
    dep     : registre t1  # variable locale de type (int64_t)
FIN DU CONTEXTE */
inverse_chaine:
inverse_chaine_fin_prologue:
mv t1,a1
addi t1,t1,-1
mv t4,a0

while:
    ble t1,zero,fin 
    lbu t0,0(t4)

    add t5,t4,t1
    lbu t6,0(t5)

    sb t6,0(t4)
    sb t0,0(t5)
    addi t1,t1,-2
    addi t4,t4,1
    j while
fin: 
inverse_chaine_debut_epilogue:
    ret
