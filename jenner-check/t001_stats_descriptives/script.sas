/* ------------------------ STATISTIQUES DESCRIPTIVES ---------------------- */
/* Extrait de projet.sas — Ramdé Ismaïl et N'Doye El Hadrami               */

/* Macro pour la statistique univariée */
%MACRO univariate(table=,variables=);
PROC UNIVARIATE DATA = &table.;
VAR &variables.;
RUN;
%MEND univariate;

/* Macro pour la corrélation */
%MACRO correlation(table=,variables=);
PROC CORR DATA=&table.;
  var &variables.;
RUN;
%MEND correlation;

/* Informations sur la data */
Title 'Informations sur le jeux de données';
PROC CONTENTS DATA=WORK.data;
RUN;

/* Résumé */
Title 'Procedures Moyenne';
PROC MEANS data=WORK.data;
RUN;

Title 'Procedure Résumé';
PROC SUMMARY data=WORK.data print;
RUN;

/* Macroprogrammes */
%univariate(table=WORK.data,variables=charges);
%correlation(table=WORK.data,variables=age bmi children charges);
