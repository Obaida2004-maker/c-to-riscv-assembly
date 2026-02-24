/*****************************************
void *hash_delete(htable_t *h, const char *key)
{
    uint64_t index = hash_hash(key) % h->n;
    entry_t **e = &h->table[index];
    while (*e != NULL && strcmp(key, (*e)->key)) {
        entry_t *ne = *e;
        e = &ne->next;
    }
    entry_t *delete = *e;
    if (delete == NULL) {
        return NULL;
    }
    void *data = delete->data;
    *e = (*e)->next;
    free(delete);
    return data;
}
*****************************************/

/* DEBUT DU CONTEXTEdonne tous le code
Fonction :
    hash_delete : non feuille
Contexte :
    h: pile *(sp+0) ; registre a0
    key : pile *(sp+8) ; registre a1


   
FIN DU CONTEXTE */

    .globl hash_delete
    .type  hash_delete, @function

hash_delete:
    addi sp,sp,-64
    sd ra,56(sp)
    sd a0,0(sp)
    sd a1,8(sp)
hash_delete_fin_prologue:
    mv a0,a1
    jal hash_hash
    ld t0,0(sp)
    ld t0,8(t0)
    remu t0,a0,t0
    sd t0,16(sp)
    ld t0,0(sp)
    ld t0,0(t0)
    ld t1,16(sp)
    slli t1,t1,3
    add t0,t1,t0
    sd t0,24(sp)
while: 
    ld t0,24(sp)
    ld t2,0(t0)
    beqz t2,fin_while
    ld a0,8(sp)
    ld a1,8(t2)
    jal strcmp
    beqz a0,fin_while
    ld t0,24(sp)
    ld t0,0(t0)
    sd t0,32(sp)
    sd t0,24(sp)
    j while
fin_while:
    ld t0,24(sp)
    ld t0,0(t0)
    sd t0,40(sp)
    bnez t0,fi
    mv a0,zero
    j hash_delete_debut_epilogue
fi:
    ld t0,40(sp)
    ld t0,16(t0)
    sd t0,48(sp)
    ld t0,24(sp)
    ld t1,0(t0) 
    ld t2,0(t1)
    sd t2,0(t0)
    ld a0,40(sp)
    jal free
    ld a0,48(sp)
hash_delete_debut_epilogue:
    ld ra,56(sp)
    addi sp,sp,64
    ret
    .size   hash_delete, .-hash_delete
