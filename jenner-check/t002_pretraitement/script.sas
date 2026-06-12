/* ------------------------- PRE-TRAITEMENT --------------------------------- */
/* Extrait de projet.sas — Ramdé Ismaïl et N'Doye El Hadrami               */
/* Conversion des variables catégorielles en variables quantitatives        */

/* Recodage de la variable sex */
data WORK.DATA;
set WORK.DATA;
length sex_Recode  8;
format sex_Recode BEST12.;
informat sex_Recode BEST32.;
if      sex="female" then sex_Recode = 0;
else if sex="male" then sex_Recode = 1;
else sex_Recode = .;
run;

/* Recodage de la variable smoker */
data WORK.DATA;
set WORK.DATA;
length smoker_Recode  8;
format smoker_Recode BEST12.;
informat smoker_Recode BEST32.;
if      smoker="no" then smoker_Recode = 0;
else if smoker="yes" then smoker_Recode = 1;
else smoker_Recode = .;
run;

/* Recodage de la variable region */
data WORK.DATA;
set WORK.DATA;
length region_Recode  8;
format region_Recode BEST12.;
informat region_Recode BEST32.;
if      region="southwest" then region_Recode = 0;
else if region="southeast" then region_Recode = 1;
else if region="northwest" then region_Recode = 2;
else if region="northeast" then region_Recode = 3;
else region_Recode = .;
run;

/* Vérification du type des variables après recodage */
proc contents data=WORK.DATA;
RUN;

/* Résumé des variables recodées */
Title 'Vérification des recodages';
PROC MEANS data=WORK.DATA;
  var sex_Recode smoker_Recode region_Recode;
RUN;

/* Corrélogramme des variables numériques */
proc corr data=WORK.DATA plots=matrix(histogram);
  var age bmi children charges sex_Recode smoker_Recode region_Recode;
run;
