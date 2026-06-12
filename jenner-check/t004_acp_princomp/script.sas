/* ----------- ACP AVEC PROC PRINCOMP ---------------------------------- */
/* Extrait de projet.sas — Ramdé Ismaïl et N'Doye El Hadrami             */

/* Analyse en composantes principales */
proc princomp data=WORK.DATA
    plots(only ncomp=2)=(scree score)
    out=WORK.PRINCOMP_SCORES
    outstat=WORK.PRINCOMP_STATS;
  var age bmi children charges sex_Recode smoker_Recode region_Recode;
  id region charges;
run;

/* Affichage des scores */
Title 'Scores ACP - 2 premières composantes';
proc print data=WORK.PRINCOMP_SCORES (obs=10);
  var region charges Prin1 Prin2;
run;
