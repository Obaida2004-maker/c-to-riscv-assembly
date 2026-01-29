/*
uint64_t fibo(uint64_t n);
{
    uint64_t fibo_temp;
    if (n == 0) {
        return 0;
    } else if (n == 1) {
        return 1;
    } else {
	fibo_temp = fibo(n - 1);
        return fibo_temp + fibo(n - 2);
    }
}
*/
    .text
    /* uint64_t fibo(uint64_t n) */
    .globl fibo
/* DEBUT DU CONTEXTE
Fonction :
    fibo : non feuille
Contexte :
    ra : pile *(sp+16)
    n : pile *(sp+0) ; registre a0
    fibo_temp : pile *(sp+8)
FIN DU CONTEXTE */
fibo:
    addi sp,sp,-24
    sd ra,16(sp)
    sd a0,0(sp)
fibo_fin_prologue:
li t1,1
if:
    bnez a0,elif
    li a0,0
    j fibo_debut_epilogue
elif:
    bne  a0, t1,else  
    li a0,1
    j fibo_debut_epilogue

else:
    addi a0,a0,-1
    jal fibo
    mv t0,a0
    sd t0,8(sp)
    ld a0,0(sp)
    addi a0,a0,-2
    jal fibo
    ld t0,8(sp)
    add a0,a0,t0



    
fibo_debut_epilogue:
    ld ra,16(sp)
    addi sp,sp,24
    ret
