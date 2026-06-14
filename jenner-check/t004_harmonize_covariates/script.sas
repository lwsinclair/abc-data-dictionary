*******************************************************************************;
* Derived from scripts/prepare-abc-for-nsrr.sas                                ;
* (abc_baseline_f_harmonized DATA step + the harmonized-dataset QC checks).     ;
* Maps ABC baseline covariates onto NSRR harmonized variables: an age ceiling   ;
* at 90, the age>89 flag, sex/race/ethnicity label recodes, BMI passthrough,    ;
* and the harmonized AHI / total-sleep-duration fields. Then the upstream       ;
* PROC MEANS (continuous extremes) and PROC FREQ (categorical) QC steps.        ;
* Recodes, formats and keep are upstream verbatim.                              ;
*******************************************************************************;
data abc_baseline_f_harmonized;
	set abc_baseline_f;
*demographics
*age;
*use age;
	format nsrr_age 8.2;
 	if age gt 89 then nsrr_age=90;
	else if age le 89 then nsrr_age = age;

*age_gt89;
*use age;
	format nsrr_age_gt89 $100.;
	if age gt 89 then nsrr_age_gt89='yes';
	else if age le 89 then nsrr_age_gt89='no';

*sex;
*use gender;
	format nsrr_sex $100.;
    if gender = 1 then nsrr_sex='male';
	else if gender = 2 then nsrr_sex='female';
	else nsrr_sex = 'not reported';

*race;
*race7 created above for hbeat baseline from race variables;
	*race3: 1-->"white" 2-->"black or african american" 3-->"other" others --> "not reported";
    format nsrr_race $100.;
	if race = 1 then nsrr_race = 'white';
    else if race = 2 then nsrr_race = 'american indian or alaska native';
	else if race = 3 then nsrr_race = 'black or african american';
	else if race = 4 then nsrr_race = 'asian';
	else if race = 5 then nsrr_race = 'native hawaiian or other pacific islander';
    else if race = 6 then nsrr_race = 'other';
    else if race = 7 then nsrr_race = 'multiple';
	else nsrr_race  = 'not reported';

*ethnicity;
*use ethnicity;
	format nsrr_ethnicity $100.;
    if ethnicity = 1 then nsrr_ethnicity = 'hispanic or latino';
    else if ethnicity = 2 then nsrr_ethnicity = 'not hispanic or latino';
	else if ethnicity = . then nsrr_ethnicity = 'not reported';

*anthropometry
*bmi;
*use bmi;
	format nsrr_bmi 10.9;
 	nsrr_bmi = bmi;

*polysomnography;
*ahi_ap0uhp3x3u_f1t1;
*use ahi_ap0uhp3x3u_f1t1;
  format nsrr_ahi_hp3u 8.2;
  nsrr_ahi_hp3u = ahi_ap0uhp3x3u_f1t1;

*nsrr_ahi_hp3r_aasm15;
*use ahi_ap0uhp3x3r_f1t1;
  format nsrr_ahi_hp3r_aasm15 8.2;
  nsrr_ahi_hp3r_aasm15 = ahi_ap0uhp3x3r_f1t1;

*nsrr_ahi_hp4u_aasm15;
*use ahi_ap0uhp3x4u_f1t1;
  format nsrr_ahi_hp4u_aasm15 8.2;
  nsrr_ahi_hp4u_aasm15 = ahi_ap0uhp3x4u_f1t1;

*nsrr_ahi_hp4r;
*use ahi_ap0uhp3x4r_f1t1;
  format nsrr_ahi_hp4r 8.2;
  nsrr_ahi_hp4r = ahi_ap0uhp3x4r_f1t1;

*nsrr_ttldursp_f1;
*use ttldursp_f1t1;
  format nsrr_ttldursp_f1 8.2;
  nsrr_ttldursp_f1 = ttldursp_f1t1;

	keep
		nsrrid
		visitnumber
		nsrr_age
		nsrr_age_gt89
		nsrr_sex
		nsrr_race
		nsrr_ethnicity
		nsrr_bmi
		nsrr_ahi_hp3u
		nsrr_ahi_hp3r_aasm15
		nsrr_ahi_hp4u_aasm15
		nsrr_ahi_hp4r
		nsrr_ttldursp_f1
		;
run;

*******************************************************************************;
* checking harmonized datasets ;
*******************************************************************************;

/* Checking for extreme values for continuous variables */

proc means data=abc_baseline_f_harmonized;
VAR 	nsrr_age
		nsrr_bmi
		nsrr_ahi_hp3u
		nsrr_ahi_hp3r_aasm15
		nsrr_ahi_hp4u_aasm15
		nsrr_ahi_hp4r
		nsrr_ttldursp_f1
		;
run;

/* Checking categorical variables */

proc freq data=abc_baseline_f_harmonized;
table 	nsrr_age_gt89
		nsrr_sex
		nsrr_race
		nsrr_ethnicity;
run;
