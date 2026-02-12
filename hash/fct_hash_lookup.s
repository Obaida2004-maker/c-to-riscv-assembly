/*****************************************
entry_t *hash_lookup(htable_t *h, const char *key)
{
    uint64_t index = hash_hash(key) % h->n;
    for (entry_t *e = h->table[index]; e; e = e->next) {
        if (!strcmp(key, e->key)) {
            return e;
        }
    }
    return NULL;
}
*****************************************/

/* DEBUT DU CONTEXTE
Fonction :
    hash_lookup :  non feuille
Contexte :
    ra : pile *(sp+32)
    h : registre a0 ; pile *(sp+0)
    key : registre a1 ; pile *(sp+8)
    index : registre t0 ; pile *(sp+16)
    e : registre t1 ; pile *(sp+24)
FIN DU CONTEXTE */

    .globl hash_lookup
    .type  hash_lookup, @function
hash_lookup:
    addi sp,sp,-40
    sd ra,32(sp)
    sd a0,0(sp)
    sd a1,8(sp)
hash_lookup_fin_prologue:
    mv a0,a1
    jal hash_hash #hash_hash(key)
    mv t5,a0 #contient le resultat 
    ld a0,0(sp)
    ld t4,8(a0) #h->n
    ld a1,8(sp)
    remu t0,t5,t4

    ld t4,0(a0)
    slli t3,t0,3
    add t4,t4,t3 #t4 c le tableau
    ld t1,0(t4)
for:
    beqz t1,fin
    sd t1,24(sp)
    sd t0,16(sp)
    sd a0,0(sp)
    sd a1,8(sp)
    mv a0,a1
    ld a1,8(t1) 
    jal strcmp
    bnez a0,boucle
    ld t1,24(sp)
    ld t0,16(sp)
    ld a0,0(sp)
    ld a1,8(sp)
    mv a0,t1
    j hash_lookup_debut_epilogue

boucle:
    ld t1,24(sp)
    ld t0,16(sp)
    ld a0,0(sp)
    ld a1,8(sp)
    ld t1,0(t1)
    j for

fin:
    mv a0,zero
    



    

hash_lookup_debut_epilogue:
    ld ra,32(sp)
    addi sp,sp,40
    ret
    .size   hash_lookup, .-hash_lookup
