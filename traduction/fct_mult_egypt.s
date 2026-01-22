/*
uint64_t x=5, y=16;

uint64_t mult_egypt(void)
{
    uint64_t res = 0;
    while (y != 0) {
        if (y % 2 == 1) {
            res = res + x;
        }
        x = x << 1 ;
        y = y >> 1;
    }
    return res;
}
*/
    .text
    .globl mult_egypt, entry
/* Attention, res est une variable locale que l'on mettra dans t0 */
/* DEBUT DU CONTEXTE
Fonction :
    mult_egypt : feuille
Contexte :
    res: registre t1
    x:memoire
    y:memoire
FIN DU CONTEXTE */
entry:
mult_egypt:
mult_egypt_fin_prologue:

li t1,0

li t0,1

li t4,5
la t2,x
sd t4,(t2)

li t5,16
la t3,y
sd t5,(t3)

while:


beqz t5,fin_while

andi t6,t5,1

bne t6,t0,else

add t1,t1,t4

else:

sll t4,t4,1
srl t5,t5,1

sd t5,(t3)
sd t4,(t2)

j while







fin_while:

mv a0,t1




mult_egypt_debut_epilogue:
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

