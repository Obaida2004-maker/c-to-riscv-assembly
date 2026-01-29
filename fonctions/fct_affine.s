/*
uint64_t affine(uint64_t a, uint64_t b, uint64_t x)
{
   return mult(x, a) + b;
}
*/

    .text
    .globl affine
    /* uint64_t affine(uint64_t a, uint64_t b, uint64_t x) */
/* DEBUT DU CONTEXTE
Fonction :
    affine:non feuille
Contexte :
    a : pile *(sp+0) ; registre a0
    b : pile *(sp+8) ; registre a1
    x : pile *(sp+16) ; registre a2
    ra :  pile *(sp+24)

   
FIN DU CONTEXTE */
affine:
addi sp,sp,-32

sd ra,24(sp)
sd a0,0(sp)
sd a1,8(sp)
sd a2,16(sp)


affine_fin_prologue:
ld a0,16(sp)
ld a1,0(sp)
jal mult

li t0,0
add t0,t0,a0
ld t1,8(sp)
add t0,t0,t1

mv a0,t0







affine_debut_epilogue:
ld ra,24(sp)
addi sp,sp,32
    ret
