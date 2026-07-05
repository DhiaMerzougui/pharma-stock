
close data
h=1
rest screen from ecr_ntre
setcolor(couleur2)
@ 3,2 say space(70)
DO WHILE H<>0
   SET INTENSITY ON
   **************************************
   ss=0

   *et color to w+/n,r/b+,b+/b,gr+/b
   ecr=savescreen(4,0,22,78)
   DO WHILE H<>0
      KEYBOARD CHR(13)
      set color to b/r,b+/w+*,b+/b,gr+/b
      @03,0  PROMPT  "J O U R N E E"
      @03,15  PROMPT "M.A.J STOCK"
      @03,28  PROMPT "COMPTABILITE"
      @03,42  PROMPT "D I V E R S"
      @03,55  PROMPT " EDITIONS "
      @03,70  PROMPT " A I D E "
      MENU TO H
      IF H<>0
         DO CASE
            CASE H=1
            do affg with 5,1,13
            @ 6,2 prompt "   V E N T E          "
            @ 08,2 prompt " ECHANGES             "
            @ 10,2 prompt " CONSULT. DES MANQUES "
            @ 12,2 prompt " CONSULTATION JOURNEE "
            @ 14,2 prompt " OUVERTURE/CLOT. JOUR."
            @ 16,2 prompt " TRANSFERT/INTEGRATION"
            CASE H=2
            do affg with 5,16,17
            @ 6,17 prompt "M.A.J STOCK MEDICAMENT"
            @ 08,17 prompt "M.A.J STOCK COSMETIQUE"
            @ 10,17 prompt "CONSULTATION ACHAT COS"
            @ 12,17 prompt "CONSULTATION VENTE COS"
            @ 14,17 prompt "REAJUSTEMENT COSMETIQ."
            @ 16,17 prompt "RAJUSTEMENT MEDICAMENT"
            @ 18,17 prompt "CONSULTATION VENTE MED"
            @ 20,17 prompt "CONSULTATION ACHAT MED "
            CASE H=3
            do affg with 5,31,17
            @ 6,32 prompt "   C A I S S E        "
            @ 08,32 prompt "  B A N Q U E S       "
            @ 10,32 prompt "   D E T T E S        "
            @ 12,32 prompt "RAPPROCHEMENT BANCAIRE"
            @ 14,32 prompt "DEPOUIL. MARGE ACHAT  "
            @ 16,32 prompt "DEPOUIL.VENTE MEDICAM."
            @ 18,32 prompt "DEPOUIL.VENTE COSMET. "
            @ 20,32 prompt " CONSULTATION CREDIT  "
            CASE H=4
            do affg with 5,46,17
             @ 6,47 prompt "MISE A JOUR DES TABLES"
            @ 08,47 prompt "MISE A JOUR DES TIERS "
            @ 10,47 prompt "DIFINITION DES ACCES  "
            @ 12,47 prompt "PARAMETRAGE JOURNEES  "
            @ 14,47 prompt " P A R A M E T R A G E"
            @ 16,47 prompt "MISE A JOUR MEDICAMENT"
            @ 18,47 prompt "MISE A JOUR COSMETIQUE"
            @ 20,47 prompt "MISE A JOUR PREPARAT. "
            CASE H=5
            do affg with 5,53,17
             @ 6,54 prompt " CONSULTATION FACTURE "
             @ 8,54 prompt " CONSULTATION ARRETES "
            @ 10,54 prompt " VALORISATION STOCKS  "
            @ 12,54 prompt "  STOCKS MEDICAMENTS  "
            @ 14,54 prompt " STOCKS ACCESS./COSM. "
            @ 16,54 prompt " S T A T I S T I Q U E"
            @ 18,54 prompt "PREPARATION INVENTAIRE"
            @ 20,54 prompt "CLOTURE EXERCICE      "
            CASE H=6
            do affg with 5,53,03
            @ 6,54 prompt "CONSULTATION AIDE     "
         ENDCASE
         SET KEY 19 TO KEY1
         SET KEY 4 TO KEY2
         MENU TO V
         SET KEY 19 TO
         SET KEY 4 TO
         restscreen(4,0,22,78,ecr)
         F=NEXTKEY()
         IF F=0
            EXIT
         ENDIF
      ENDIF
   ENDDO
   IF H<>0 .and. lastkey()#27
      * SET INTENSITY ON
      DO CASE
         CASE H=6 .and. v=1
         SAVE SCREEN TO EC1
         do cns_aide
         do vg
         REST SCREEN FROM EC1
         CASE H=1 .and. v=1
         SAVE SCREEN TO EC1
         do cvent
         do vg
         REST SCREEN FROM EC1
         CASE H=1 .and. v=2
         SAVE SCREEN TO EC1
            do cech
            do vg
         REST SCREEN FROM EC1
         CASE H=1 .and. v=3
         SAVE SCREEN TO EC1
         do cmd_cons
         REST SCREEN FROM EC1
         CASE H=1 .and. v=4
         SAVE SCREEN TO EC1
         do cjrs
         REST SCREEN FROM EC1
         CASE H=1 .and. v=5
         SAVE SCREEN TO EC1
         do clt_jrs
         REST SCREEN FROM EC1
         CASE H=2 .and. v=1
         SAVE SCREEN TO EC1
         do majfac
         do vg
         REST SCREEN FROM EC1
         CASE H=2 .and. v=2
         SAVE SCREEN TO EC1
         do mcos
         do vg
         REST SCREEN FROM EC1
         CASE H=2 .and. v=3
         SAVE SCREEN TO EC1
         do CS_ACHT
        *do prp_inv
         do vg
         REST SCREEN FROM EC1
         CASE H=2 .and. v=4
         SAVE SCREEN TO EC1
         do cs_vnt
         do vg
         REST SCREEN FROM EC1
         CASE H=2 .and. v=5
         SAVE SCREEN TO EC1
         DO CSCOS
          gh=0
         IF GH=30
         do val_inv
         endif
         do vg
         REST SCREEN FROM EC1
         CASE H=2 .and. v=6
         SAVE SCREEN TO EC1
         do cstk
         do vg
         REST SCREEN FROM EC1
         CASE H=3 .and. v=1
         SAVE SCREEN TO EC1
         do saisie2
         do vg
         REST SCREEN FROM EC1
         CASE H=3 .and. v=2
         SAVE SCREEN TO EC1
         do  saisie
         do vg
         REST SCREEN FROM EC1
         CASE H=3 .and. v=3
         SAVE SCREEN TO EC1
           obj_et=2
           do vfrs with obj_et
           do vg
         REST SCREEN FROM EC1
         CASE H=3 .and. v=4
         save screen to ec1
           do RAP_AUT
         do vg
         rest screen from ec1
         CASE H=3 .and. v=5
         SAVE SCREEN TO EC1
         do  dep_mrg
         do vg
         REST SCREEN FROM EC1
         CASE H=3 .and. v=6
         SAVE SCREEN TO EC1
         do  dep_vnt
         do vg
         REST SCREEN FROM EC1
         CASE H=3 .and. v=7
         SAVE SCREEN TO EC1
         do  dep_cos
         do vg
         REST SCREEN FROM EC1
         CASE H=3 .and. v=8
         SAVE SCREEN TO EC1
         do  ccre
         do vg
         REST SCREEN FROM EC1
         CASE H=2 .and. v=7
         SAVE SCREEN TO EC1
         do  c_stk
         do vg
         REST SCREEN FROM EC1
         CASE H=2 .and. v=8
         SAVE SCREEN TO EC1
         do  c_acht
         do vg
         REST SCREEN FROM EC1
         CASE H=5 .and. v=1
         SAVE SCREEN TO EC1
           obj_et=1
           do vfrs with obj_et
           do vg
         REST SCREEN FROM EC1
         CASE H=5 .and. v=2
         SAVE SCREEN TO EC1
           do mjrs
           do vg
         REST SCREEN FROM EC1
         CASE H=5 .and. v=3
         SAVE SCREEN TO EC1
         do valor
           do vg
         REST SCREEN FROM EC1
         CASE H=5 .and. v=4
         SAVE SCREEN TO EC1
           do etat_stk
           do vg
         REST SCREEN FROM EC1
         CASE H=5 .and. v=5
         SAVE SCREEN TO EC1
           do etcos
           do vg
         REST SCREEN FROM EC1
         CASE H=5 .and. v=6
         SAVE SCREEN TO EC1
           do CONS_th
           do vg
         REST SCREEN FROM EC1
         CASE H=5 .and. v=7
         SAVE SCREEN TO EC1
           do init_inv
           do vg
         REST SCREEN FROM EC1
         CASE H=5 .and. v=8
         SAVE SCREEN TO EC1
           do cloture
           do vg
         REST SCREEN FROM EC1
         CASE H=4 .and. v=1
         SAVE SCREEN TO EC1
         * do pl3
         do majtab
         do vg
         REST SCREEN FROM EC1
         CASE H=4 .and. v=2
         SAVE SCREEN TO EC1
         do tiers
         do vg
         REST SCREEN FROM EC1
         CASE H=4 .and. v=3
         SAVE SCREEN TO EC11
         do user

         do vg
         REST SCREEN FROM EC11
         CASE H=4 .and. v=4
         SAVE SCREEN TO EC1
         do jrfr
         do vg
         REST SCREEN FROM EC1
         CASE H=4 .and. v=5
         close data
         SAVE SCREEN TO EC1
         do param
         do vg
         REST SCREEN FROM EC1
         CASE H=4 .and. v=8
         close data
         SAVE SCREEN TO EC1
         do prep
         do vg
         REST SCREEN FROM EC1
         CASE H=4 .and. v=7
         close data
         SAVE SCREEN TO EC1
         use cos00 index cos_c,cos_n
         do cosm
         do vg
         REST SCREEN FROM EC1
         CASE H=4 .and. v=6
         SAVE SCREEN TO EC1
         vgapalette("1",15,18,35)
         vgapalette("2",18,21,38)
         vgapalette("3",21,25,41)
         vgapalette("4",25,28,44)
         vgapalette("p",15,32,60)
         vgapalette("s",20,41,50)
         *vgapalette("s",60,41,50)
         vgapalette("k",40,47,40)
         *vgapalette("k",01,20,01)
         *vgapalette("k",60,07,60)
        * vgapalette("w",40,40,30)
         clear
         couleur8='w+/1,k,r,,k/b'
         couleur6='w+/2,k,r,,k/b'
         couleur5='w+/3,k,r,,k/b'
         couleur4='w+/4,k,r,,k/b'
         select 8
         use ph0 index ph0_c,ph0_n
         select 1
         use ph1 index ph1_c,ph1_n
         do majp
         do vg
         REST SCREEN FROM EC1
      ENDCASE
   ELSE
    RETURN
   ENDIF
ENDDO
procedure affg
parameters li,cld,p_l
set color to w+/n,r/b+,b+/b,gr+/b
@li,cld clear to li+p_l,cld+25
@li,cld to li+p_l,cld+25
l=li+1
do while l<li+p_l
   @ l,cld+23 say "Ü"
   l=l+2
enddo
l=li+2
do while l<li+p_l
   @l, cld+2 say replicate("ß",22)
   l=l+2
enddo
*  SET COLOR TO b/r,b+/w+*,k/r
set color to b/r,b+/w+*,b+/b,gr+/b
return
********************************************
procedure vg
vgapalette("g",30,01,10)
*vgapalette("r",15,32,10)
*vgapalette("r",15,32,22)
vgapalette("r",22,35,32)
vgapalette("b",07,01,20)
*   vgapalette("b",40,10,40)
vgapalette("k",10,15,20)
vgapalette("w",11,63,31)
couleur6='r+*/b,r+*/b+,g+/b,r+/b'
couleur5='w+/b,w+/b+,g+/b,r+/b'
couleur2='w+/b,r/b+,g+/b,gr+/b'
couleur7='w+/r,r/b+,g+/b,gr+/b'
couleur8='w+/g,r+*/b+,g+/b,r+/b'
couleur9='w+*/rb,r*+/b+,g+/b,gr+/b'
couleur3='w+/rb,r/b+,g+/b,gr+/b'
SET COLOR TO b/r,b+/w+*,k/r
return

procedure key1
keyboard chr(27)+chr(13)
h=h-1
if h<1
   h=5
endif
return

procedure key2
keyboard chr(27)+chr(13)
h=h+1
if h>6
   h=1
endif
return
