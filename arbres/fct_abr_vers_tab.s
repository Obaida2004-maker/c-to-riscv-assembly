/*
void abr_vers_tab(struct noeud_t *abr)
{
    struct noeud_t *fd;
    if (abr != NULL) {
        abr_vers_tab(abr->fg);
        *ptr = abr->val;
        ptr++;
        fd = abr->fd;
        free(abr);
        abr_vers_tab(fd);
    }
}
*/

    .text
    .globl abr_vers_tab , ptr
/* DEBUT DU CONTEXTE
Fonction :
    abr_vers_tab  : non feuille
Contexte :
    abr : registre a0 ; pile *(sp+0)
    fd : pile *(sp+8)
    ra : pile *(sp+16)
    ptr : memoire

FIN DU CONTEXTE */
abr_vers_tab:
    addi sp,sp,-24
    sd ra,16(sp)
    sd a0,0(sp)

abr_vers_tab_fin_prologue:
    beqz a0,abr_vers_tab_debut_epilogue
    ld a0,8(a0)
    
    jal abr_vers_tab
    ld a0,0(sp)
    la t0,ptr
    ld t1,0(a0) # t1 pour abr->val
    ld t3,0(t0)
    sd t1,0(t3)
    addi t3,t3,8
    sd t3,0(t0)
    ld t2,16(a0)
    
    sd t2,8(sp)
    jal free
    ld a0,8(sp)
    jal abr_vers_tab




abr_vers_tab_debut_epilogue:
    ld ra,16(sp)
    addi sp,sp,24
    ret

    .data 
ptr : .quad 0


