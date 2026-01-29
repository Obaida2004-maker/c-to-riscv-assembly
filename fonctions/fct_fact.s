/*
uint64_t fact(uint64_t n)
{
    if (n <= 1) {
        return 1;
    } else {
        return n * fact(n - 1);
    }
}
*/

    .text
    .globl fact
    /* uint64_t fact(uint64_t n) */
/* DEBUT DU CONTEXTE
Fonction :
    fact: non feuille
Contexte :
    n : pile *(sp+0) ; registre a0
    ra : pile *(sp+8)
FIN DU CONTEXTE */
fact:
    addi sp,sp,-16
    sd ra,8(sp)
    sd a0,0(sp)
    
fact_fin_prologue:
li t1,1
if:
    bgt a0, t1,else
    mv a0,t1
    j fact_debut_epilogue
else:
    addi a0,a0,-1
    jal fact
    ld t0,0(sp)
    mv a1,t0
    jal mult
    

    
fact_debut_epilogue:
    ld ra,8(sp) 
    addi sp,sp,16
    ret
