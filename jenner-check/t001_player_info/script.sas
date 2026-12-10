libname Projet ".";

/**********************************************************************************/
/* 1 - Importation des données */
/***********************************************************************************/

/* Import de la table player_info */
data PROJET.player_info;
          %let _EFIERR_ = 0; /* set the ERROR detection macro variable */
          infile datalines delimiter = ',' MISSOVER DSD lrecl=32767 firstobs=2 ;
             informat player_id $9. ;
             informat firstName $16. ;
             informat lastName $21. ;
             informat nationality $5. ;
             informat birthCity $29. ;
             informat primaryPosition $4. ;
             informat birthDate anydtdtm40. ;
             informat birthStateProvince $4. ;
             informat height $9. ;
             informat height_cm $6. ;
             informat weight $3. ;
             informat shootsCatches $3. ;
             format player_id $9. ;
             format firstName $16. ;
             format lastName $21. ;
             format nationality $5. ;
             format birthCity $29. ;
             format primaryPosition $4. ;
             format birthDate datetime. ;
             format birthStateProvince $4. ;
             format height $9. ;
             format height_cm $6. ;
             format weight $3. ;
             format shootsCatches $3. ;
          input
                      player_id  $
                      firstName  $
                      lastName  $
                      nationality  $
                      birthCity  $
                      primaryPosition  $
                      birthDate
                      birthStateProvince  $
                      height  $
                      height_cm  $
                      weight  $
                      shootsCatches  $
          ;
          if _ERROR_ then call symputx('_EFIERR_',1);  /* set ERROR detection macro variable */
datalines;
"player_id","firstName","lastName","nationality","birthCity","primaryPosition","birthDate","birthStateProvince","height","height_cm","weight","shootsCatches"
"8475749","Christian","Thomas","CAN","Toronto","LW",1992-05-26 01:00:00,"ON","5' 9""",175.26,175,"R"
"8475172","Nazem","Kadri","CAN","London","C",1990-10-06 01:00:00,"ON","6' 0""",182.88,195,"L"
"8474625","Jimmy","Hayes","USA","Boston","RW",1989-11-21 00:00:00,"MA","6' 5""",195.58,215,"R"
"8466142","Eric","Brewer","CAN","Vernon","D",1979-04-17 01:00:00,"BC","6' 4""",193.04,216,"L"
"8477461","Remi","Elie","CAN","Cornwall","LW",1995-04-16 01:00:00,"ON","6' 1""",185.42,210,"L"
"8477505","Alexander","Wennberg","SWE","Stockholm","C",1994-09-22 01:00:00,NA,"6' 2""",187.96,196,"L"
"8474018","Christopher","DiDomenico","CAN","Toronto","LW",1989-02-20 00:00:00,"ON","5' 11""",180.34,174,"R"
"8471682","Devin","Setoguchi","CAN","Taber","RW",1987-01-01 00:00:00,"AB","6' 0""",182.88,205,"R"
"8476020","Andrew","Crescenzi","CAN","Thornhill","C",1992-07-29 01:00:00,"ON","6' 5""",195.58,207,"L"
"8475208","Brian","Dumoulin","USA","Biddeford","D",1991-09-06 01:00:00,"ME","6' 4""",193.04,207,"L"
"8476853","Morgan","Rielly","CAN","Vancouver","D",1994-03-09 00:00:00,"BC","6' 1""",185.42,215,"L"
"8476457","Adam","Larsson","SWE","Skellefteå","D",1992-11-12 00:00:00,NA,"6' 3""",190.5,210,"R"
"8469779","Keith","Aucoin","USA","Waltham","C",1978-11-06 00:00:00,"MA","5' 8""",172.72,171,"L"
"8476873","Mark","Jankowski","CAN","Hamilton","C",1994-09-13 01:00:00,"ON","6' 4""",193.04,202,"L"
"8459514","Jamal","Mayers","CAN","Toronto","RW",1974-10-24 01:00:00,"ON","6' 1""",185.42,222,"R"
"8480158","Andreas","Borgman","SWE","Stockholm","D",1995-06-18 01:00:00,NA,"6' 0""",182.88,212,"L"
"8477240","Carter","Rowney","CAN","Grand Prairie","RW",1989-05-10 01:00:00,"AB","6' 2""",187.96,200,"R"
;
run;
 
 
/* recodage des valeurs manquantes */ 
data PROJET.player_info;
	set PROJET.player_info;
	array char _character_;
	array num _numeric_ ;  
	do over CHAR; 
		if CHAR="NA" then call missing(CHAR);
	end;
run;
 
/* conversion des champs en format numérique, ajout du poids en kg et de shootsCatches en indicatrice */
data PROJET.player_info (DROP =height_cm weight);
	set PROJET.player_info;
	attrib
		new_height_cm format=best12.
		new_weight format=best12.
		weight_kg  format=best12.
		shootsCatches_ind label="1 pour gauchers et 0 pour droitiers" format=best12.
		IMC label="IMC (kg/m2)" format=best12.
	;
new_height_cm = input(height_cm, best12.) ; 
new_weight = input(weight, best12.) ;
weight_kg = input(round(weight/2.2046,0.3), best12.) ;
IMC = (weight_kg/((new_height_cm/100)**2));
/* gauchers (1) comme référence et (0) pour droitiers*/
if shootsCatches = "L" then shootsCatches_ind = 1;
else if shootsCatches = "R" then shootsCatches_ind = 0;
else shootsCatches_ind = .;
run;
