options obs=100;
options nofmterr;

*******************************************************************************;
* Bundle setup for t001_race_recode                                          ;
* The upstream script reads `redcap` from the external ABC libname (a BWH    ;
* network share). Here a small in-memory `redcap` stands in for that source, ;
* carrying the screening-event eligibility race/ethnicity flags the          ;
* abc_screening DATA step reads. The recoding logic below is upstream verbatim.;
*******************************************************************************;
data redcap;
  infile datalines dsd truncover;
  input elig_studyid $ redcap_event_name $ elig_ethnicity
        elig_raceamerind elig_raceasian elig_raceblack
        elig_racehawaiian elig_racewhite elig_raceother elig_raceotherspecify $;
  datalines;
ABC001,screening_arm_0,2,0,0,0,0,1,0,
ABC002,screening_arm_0,1,0,0,0,0,0,1,Brazilian
ABC003,screening_arm_0,2,0,0,1,0,0,0,
ABC004,screening_arm_0,2,0,1,0,0,0,0,
ABC005,screening_arm_0,2,1,0,0,0,0,0,
ABC006,screening_arm_0,2,0,0,0,1,0,0,
ABC007,screening_arm_0,2,0,0,1,0,1,0,
ABC008,screening_arm_0,2,1,0,0,0,1,0,
ABC009,00_bv_arm_1,2,0,0,0,0,1,0,
ABC010,screening_arm_0,.,0,0,0,0,0,1,Multiracial
;
run;
