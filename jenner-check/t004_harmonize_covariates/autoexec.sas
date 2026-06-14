options obs=100;
options nofmterr;

*******************************************************************************;
* Bundle setup for t004_harmonize_covariates                                  ;
* Upstream derives abc_baseline_f from a multi-source MERGE on the ABC libname.;
* This in-memory abc_baseline_f stands in for that merged baseline analysis    ;
* file, carrying exactly the inputs the harmonization DATA step reads: nsrrid, ;
* visitnumber, age, gender (1/2), race (1-7), ethnicity (1/2), bmi, the four    ;
* harmonized AHI fields and total sleep duration. Values span the category and ;
* the age>89 ceiling edges so each harmonization branch is exercised.          ;
*******************************************************************************;
data abc_baseline_f;
  infile datalines dsd truncover;
  input nsrrid visitnumber age gender race ethnicity bmi
        ahi_ap0uhp3x3u_f1t1 ahi_ap0uhp3x3r_f1t1
        ahi_ap0uhp3x4u_f1t1 ahi_ap0uhp3x4r_f1t1 ttldursp_f1t1;
  datalines;
900001,0,49.2,1,1,2,40.5,16.1,12.2,14.0,10.8,325.0
900002,0,44.1,2,3,2,41.4,23.1,17.3,20.5,15.6,308.5
900003,0,57.0,1,4,2,42.3,14.1,9.6,12.5,8.7,410.4
900004,0,91.7,2,2,1,38.5,19.6,15.2,18.2,14.0,339.4
900005,0,66.5,1,7,2,35.2,11.6,8.1,10.0,7.4,384.4
900006,0,72.3,2,6,.,29.8,9.2,6.4,8.0,5.5,459.6
900007,0,89.0,1,5,2,33.1,21.4,17.8,19.9,16.1,457.5
;
run;
