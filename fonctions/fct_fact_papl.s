/*
uint64_t fact_papl(uint64_t n)
{
    if (n <= 1) {
        return 1;
    } else {
        uint128_t tmp = (uint128_t)n*fact_papl(n-1);
        if ((tmp >> 64) > 0)
            erreur_fact(n);
        return (uint64_t)tmp;
    }
}
*/

    .text
    .globl fact_papl
    /* uint64_t fact_papl(uint64_t n) */
/* DEBUT DU CONTEXTE
Fonction :
    fact_papl:non feuille
Contexte :
    n : registre a0 ; pile *(sp+0)
    ra : pile *(sp+8)
FIN DU CONTEXTE */
fact_papl:
    addi sp,sp,-16
    sd ra,8(sp)
    sd a0,0(sp)
fact_papl_fin_prologue:
    li t1,1
    bgt a0,t1,else
    li a0,1
    j fact_papl_debut_epilogue


else:
    addi a0,a0,-1
    ld t0,0(sp)
    mulh t3,a0,t0
    bltz t3,elif
    ld a0,0(sp)
    jal erreur_fact
elif:
mv a0,t3
    
    


fact_papl_debut_epilogue:
    ld ra,8(sp)
    addi  sp, sp, 16;  
    ret
