/*
bool abr_est_present(uint64_t val, struct noeud_t *abr)
{
   if (abr == NULL) {
       return false;
   } else if (val == abr->val) {
       return true;
   } else if (val < abr->val) {
       return abr_est_present(val, abr->fg);
   } else {
       return abr_est_present(val, abr->fd);
   }
}
*/

    .text
    .globl abr_est_present
/* DEBUT DU CONTEXTE
Fonction :
    abr_est_present :  non feuille
Contexte :
    val : registre a0 ; pile *(sp+0)
    abr : registre a1 ; pile *(sp+8)
    ra : pile *(sp+16)
FIN DU CONTEXTE */
abr_est_present:
    addi sp,sp,-24
    sd ra,16(sp)
abr_est_present_fin_prologue:
    bnez a1,elseifu
    li a0,0
    j abr_est_present_debut_epilogue

elseifu:
    ld t1,0(a1)
    bne a0,t1,elseifd
    li a0,1
    j abr_est_present_debut_epilogue

elseifd:
    ld t1,0(a1)
    bge a0,t1,else
    ld a1,8(a1)
    jal abr_est_present
    j abr_est_present_debut_epilogue

else:
    ld a1,16(a1)
    jal abr_est_present
    j abr_est_present_debut_epilogue


abr_est_present_debut_epilogue:
    ld ra,16(sp)
    addi sp,sp,24
    ret
