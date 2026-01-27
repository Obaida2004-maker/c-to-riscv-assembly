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
    x:registre a0
    a:registre a1
    b:registre a2
    ra: pile *(sp+0)

   
FIN DU CONTEXTE */
affine:
addi sp,sp,-32

sd ra,24(sp)
sd a0,0(sp)
sd a1,8(sp)
sd a2,16(sp)


affine_fin_prologue:
jal mult

li t0,0
add t0,t0,a0
add t0,t0,a2

mv a0,t0







affine_debut_epilogue:
ld ra,24(sp)
addi sp,sp,32
    ret
