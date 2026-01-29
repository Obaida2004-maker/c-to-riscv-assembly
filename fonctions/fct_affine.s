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
    a : registre a0
    b : pile *(sp+0)
    x : registre a2
    ra :  pile *(sp+8)

   
FIN DU CONTEXTE */
affine:
addi sp,sp,-16

sd ra,8(sp)
sd a1,0(sp)


affine_fin_prologue:

mv a1,a0
mv a0,a2
jal mult

li t0,0
add t0,t0,a0
ld t1,0(sp)
add t0,t0,t1

mv a0,t0







affine_debut_epilogue:
ld ra,8(sp)
addi sp,sp,16
    ret
