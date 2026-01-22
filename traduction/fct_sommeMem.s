/*
uint64_t res;

void sommeMem(void)
{
 uint64_t i;
 res = 0;
 for (i = 1; i <= 10; i++) {
 res = res + i;
 }
}
*/

 .text
 .globl sommeMem, entry
/* DEBUT DU CONTEXTE
Fonction :
 sommeMem : feuille 
Contexte :
 i:registre t0
 res:memoire
FIN DU CONTEXTE */
entry:
sommeMem:
sommeMem_fin_prologue:
/* uint64_t res;*/
 la t5,res
 li t1,0
 sd t1,(t5)
/* i = 1;*/
 li t0,1
 li t2,10
 
for:
 bgt t0, t2, fin_for

 sd t1, (t5)
 add t1, t1, t0
 ld t1, (t5)

 addi t0, t0, 1
 j for
fin_for:
 
sommeMem_debut_epilogue:
 /* éteindre la machine virtuelle QEMU. */
eteindre_qemu:
 li a0, 0x100000
 li a1, 0x5555
 sw a1, 0(a0)
 ret # pour l'infrastructure d'évaluation automatique


 .data
 .weak res # A la place de .globl, pour l'évaluation automatique avec gdb
/* uint64_t res;
 La variable globale res étant définie dans ce fichier, il est nécessaire de
 la définir dans la section .data du programme assembleur.
*/
res: .quad 0xffffffffffffffff