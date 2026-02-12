/*****************************************
void hash_insert(htable_t *h, char *key, void *data)
{
    uint64_t index = hash_hash(key) % h->n;
    entry_t *e = malloc(sizeof *e);
    e->next = h->table[index];
    e->key = strdup(key);
    e->data = data;
    h->table[index] = e;
}
*****************************************/

/* DEBUT DU CONTEXTE
Fonction :
    hash_inset : non feuille
Contexte :
    ra : pile *(sp+40)
    h : registre a0 ; pile *(sp+0)
    key : registre a1 ;  pile *(sp+8)
    data : registre a2 ;  pile *(sp+16)
    index : registre t0 ; pile *(sp+24)
    e : registre t1 ; pile *(sp+32)
FIN DU CONTEXTE */
    .globl hash_insert
    .type  hash_insert, @function
hash_insert:
    addi sp,sp,-48
    sd ra,40(sp)
    sd a0,0(sp)
    sd a1,8(sp)
    sd a2,16(sp)

hash_insert_fin_prologue:
    mv a0,a1
    jal hash_hash
    mv t5,a0 # sauver la valuer de hash_hash
    ld a0,0(sp)
    ld t4,8(a0) # h->n
    remu t0,t5,t4
    li a0,24
    sd t0,24(sp)
    jal malloc
    mv t1,a0
    ld t0,24(sp)
    slli t5,t0,3
    add t6,a0,t5 # t6 represent table
    ld t4,0(t6)
    sd t4,0(t1) #  e->next = h->table[index]
    sd t1,32(sp)
    sd t0,24(sp)
    mv a0,a1
    jal strdup
    ld t1,32(sp)
    sd a0,8(t1)
    ld a2,16(sp)
    sd a2,16(t1)

    ld t0,24(sp)
    slli t5,t0,3
    add t6,a0,t5 # t6 represent table
    sd t1,0(t6)
hash_insert_debut_epilogue:
    ld ra,40(sp)
    addi sp,sp,48
    ret
    .size   hash_insert, .-hash_insert
