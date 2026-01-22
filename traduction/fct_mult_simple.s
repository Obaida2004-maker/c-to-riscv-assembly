/*
// dans la mémoire globale et à allouer en langage d'assemblage
uint64_t x=7, y=8;
uint64_t res=42;

uint64_t mult_simple(void)
{
    res = 0;
    while (y != 0) {
        res = res + x;
        y--;
    }
    return res;
}
*/
    .text
    .globl mult_simple, entry
/* DEBUT DU CONTEXTE
Fonction :
    mult_simple : feuille 
Contexte :
    res:memoire
    x:memoire
    y:memoire
FIN DU CONTEXTE */
entry:
mult_simple:
mult_simple_fin_prologue:
li t6,7
la t4,x
sd t6,(t4)

li t1,0
la t3,res
sd t1,(t3)

la t5,y
li t2,8
sd t2,(t5)

while:

    beqz t2,fin_while
    ld t1,(t3)
    add t1,t1,t6
    addi t2,t2,-1
    sd t2,(t5)
    sd t1,(t3)
    j while

fin_while:
    mv a0,t1

mult_simple_debut_epilogue:
    /* éteindre la machine virtuelle QEMU. */
eteindre_qemu:
    li   a0, 0x100000
    li   a1, 0x5555
    sw   a1, 0(a0)
    ret # pour l'infrastructure d'évaluation automatique


    .data
    .weak x, y, res # A la place de .globl, pour l'évaluation automatique avec gdb
/* uint64_t x=7, y=8, res=42; */

x: .quad 7
y: .quad 8
res: .quad 42
