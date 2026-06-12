/* --------- REGRESSION LINEAIRE MULTIPLE ET SELECTION DE VARIABLES --------- */
/* Extrait de projet.sas — Ramdé Ismaïl et N'Doye El Hadrami                */

/* Macro pour la régression linéaire */
%MACRO regressionL(table=,variables=);
proc reg data=&table alpha=0.05;
    model charges=&variables.;
RUN;
%MEND regressionL;

/* Regression linéaire multiple avec toutes les variables */
%regressionL(table=WORK.train,variables=age bmi children smoker_Recode sex_Recode region_Recode);

/* Selection de variables par méthode stepwise avec critère AIC */
proc glmselect data=WORK.train
    plots=(criterionpanel);
  model charges=age bmi children smoker_Recode sex_Recode region_Recode /
    showpvalues selection=stepwise
    (select=aic);
run;

/* Régression avec les variables sélectionnées */
%regressionL(table=WORK.train,variables=age bmi children smoker_Recode region_Recode);
