/*
bool abr_est_present_tail_call(uint64_t val, struct noeud_t *abr)
{
   if (abr == NULL) {
       return false;
   } else if (val == abr->val) {
       return true;
   } else if (val < abr->val) {
       return abr_est_present_tail_call(val, abr->fg);
   } else {
       return abr_est_present_tail_call(val, abr->fd);
   }
}
*/
    .text
    .globl abr_est_present_tail_call
/* DEBUT DU CONTEXTE
Fonction :
    abr_est_present_tail_call : feuille 
Contexte :
    val : registre a0 
    abr : registre a1  
FIN DU CONTEXTE */
abr_est_present_tail_call:
abr_est_present_tail_call_fin_prologue:
    bnez a1,elseifu
    li a0,0
    j abr_est_present_tail_call_debut_epilogue

elseifu:
    ld t1,0(a1)
    bne a0,t1,elseifd
    li a0,1
    j abr_est_present_tail_call_debut_epilogue

elseifd:
    ld t1,0(a1)
    bge a0,t1,else
    ld a1,8(a1)
    j abr_est_present_tail_call_fin_prologue
   

else:
    ld a1,16(a1)
    j abr_est_present_tail_call_fin_prologue
   
abr_est_present_tail_call_debut_epilogue:
    ret
