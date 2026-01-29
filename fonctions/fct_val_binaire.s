/*
uint16_t val_binaire(uint8_t b15, uint8_t b14, uint8_t b13, uint8_t b12,
                     uint8_t b11, uint8_t b10, uint8_t b9, uint8_t b8,
                     uint8_t b7, uint8_t b6, uint8_t b5, uint8_t b4,
                     uint8_t b3, uint8_t b2, uint8_t b1, uint8_t b0)
{
    return
      (b15 << 15) | (b14 << 14) | (b13 << 13) | (b12 << 12) | (b11 << 11) | (b10 << 10) | (b9 << 9) | (b8 << 8)
      | (b7 << 7) | (b6 << 6) | (b5 << 5) | (b4 << 4) | (b3 << 3) | (b2 << 2) | (b1 << 1) | b0;
}
*/

    .text
    .globl val_binaire
/*
uint16_t val_binaire(uint8_t b15, uint8_t b14, uint8_t b13, uint8_t b12,
                     uint8_t b11, uint8_t b10, uint8_t b9, uint8_t b8,
                     uint8_t b7, uint8_t b6, uint8_t b5, uint8_t b4,
                     uint8_t b3, uint8_t b2, uint8_t b1, uint8_t b0); */
/* DEBUT DU CONTEXTE
Fonction :
    val_binaire : feuille 
Contexte :
    b15 : registre a0 ; pile *(sp+0)
    b14 : registre a1 ; pile *(sp+8)
    b13 : registre a2 ; pile *(sp+16)
    b12 : registre a3 ; pile *(sp+24)
    b11 : registre a4 ; pile *(sp+32)
    b10 : registre a5 ; pile *(sp+40)
    b9 : registre a6 ; pile *(sp+48)
    b8 : registre a7 ; pile *(sp+56)
    b7 : pile *(sp+64)
    b6 : pile *(sp+72)
    b5 : pile *(sp+80)
    b4 : pile *(sp+88)
    b3 : pile *(sp+96)
    b2 : pile *(sp+104)
    b1 : pile *(sp+112)
    b0 : pile *(sp+120)



FIN DU CONTEXTE */
val_binaire:
    addi sp,sp,-128
    sd a0,0(sp)
    sd a1,8(sp)
    sd a2,16(sp)
    sd a3,24(sp)
    sd a4,32(sp)
    sd a5,40(sp)
    sd a6,48(sp)
    sd a7,56(sp)
val_binaire_fin_prologue:

    slli t0,a0,15
    slli t1,a1,14
    slli t2,a2,13
    slli t3,a3,12
    slli t4,a4,11
    slli t5,a5,10
    slli t6,a6,9

    or t0,t0,t1

    or t0,t0,t2

    or t0,t0,t3

    or t0,t0,t4

    or t0,t0,t5

    or t0,t0,t6

    sll t1,a7,8

    or t0,t0,t1

    ld t6,64(sp)
    slli t1,t6,7

    ld t6,72(sp)
    slli t2,t6,6

    ld t6,80(sp)
    slli t3,t6,5

    ld t6,88(sp)
    slli t4,t6,4

    ld t6,96(sp)
    slli t5,t6,3

    or t0,t0,t1
    or t0,t0,t2
    or t0,t0,t3
    or t0,t0,t4
    or t0,t0,t5

    ld t6,104(sp)
    slli t1,t6,2

    ld t6,112(sp)
    slli t2,t6,1

    or t0,t0,t1
    or t0,t0,t2

    ld t6,120(sp)
    or t0,t0,t6

    mv a0,t0




    
    
    


  


val_binaire_debut_epilogue:
    addi sp,sp,128
    ret
