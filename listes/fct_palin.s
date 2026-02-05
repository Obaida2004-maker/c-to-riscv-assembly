/*
bool palin(const char *ch)
{
    uint64_t inf, sup;
    inf = 0;
    sup = strlen(ch) - 1;
    while (inf < sup && ch[inf] == ch[sup]) {
        inf++;
        sup--;
    }
    return inf >= sup;
}
*/
    .text
    .globl palin
	.type palin, @function
    /* bool palin(char *ch) */
/* DEBUT DU CONTEXTE
Fonction :
    palin : feuille 
Contexte :
    ch : registre a0 ; pile *(sp+0)
    inf : registre t0 ; pile *(sp+8)
    ra : pile *(sp+24)
    sup : registre t1 ; pile *(sp+16)
FIN DU CONTEXTE */
palin:
 addi sp,sp,-32
 sd ra,24(sp)
 sd a0,0(sp)
 

 
palin_fin_prologue:
li t0,0
sd t0,8(sp)

jal strlen
ld t0,8(sp)
addi t1,a0,-1

ld a0,0(sp)
while:
    bge t0,t1,fin
    add t2,a0,t0
    lbu t3,0(t2)
    add t2,a0,t1
    lbu t4,0(t2)
    bne t3,t4,fin
    addi t0,t0,1
    addi t1,t1,-1
    j while
    


fin:
    slt a0,t0,t1
    xori a0,a0,1

palin_debut_epilogue:
    ld ra,24(sp)
    addi sp,sp,32
    ret
	.size palin, . - palin
