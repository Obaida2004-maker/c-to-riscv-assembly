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
    ra : pile *(sp+24)
    tmp : pile *(sp+8) ; pile *(sp+16)
FIN DU CONTEXTE */
fact_papl:
    addi sp,sp,-32
    sd ra,24(sp)
    sd a0,0(sp)
    
fact_papl_fin_prologue:
    li t3,1
    bgt a0,t3,else
    li a0,1
    j fact_papl_debut_epilogue


else:
    addi a0,a0,-1
    jal fact_papl
    ld t0,0(sp)
    mul t1,t0,a0
    mulh t2,a0,t0
    sd t1,8(sp)
    sd t2,16(sp)
    bnez t2,elif
    mv a0,t1
    j fact_papl_debut_epilogue
   
elif:

ld a0,0(sp)
jal erreur_fact
    
    


fact_papl_debut_epilogue:
    ld ra,24(sp)
    addi  sp, sp, 32;  
    ret
