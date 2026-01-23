/*
uint64_t x=5, y=16;

uint64_t mult_native(void)
{
    return x*y;
}
*/
    .text
    .globl mult_native, entry
/* DEBUT DU CONTEXTE
Fonction :
    mult_native : feuille 
Contexte :
   x:memoire
   y:memoire
FIN DU CONTEXTE */
entry:
mult_native:
mult_native_fin_prologue:

la t1,x
ld t2,(t1)


la t3,y
ld t4,(t3)

mul t5,t2,t3

mv a0,t5



mult_native_debut_epilogue:
    /* éteindre la machine virtuelle QEMU. */
eteindre_qemu:
    li   a0, 0x100000
    li   a1, 0x5555
    sw   a1, 0(a0)
    ret # pour l'infrastructure d'évaluation automatique


    .data
    .weak x, y # A la place de .globl, pour l'évaluation automatique avec gdb
/* uint64_t x=5, y=16; */
x: .quad 5
y: .quad 16
