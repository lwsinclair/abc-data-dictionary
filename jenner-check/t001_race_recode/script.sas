*******************************************************************************;
* Derived from scripts/prepare-abc-for-nsrr.sas (abc_screening DATA step).     ;
* Recodes REDCap eligibility race/ethnicity flags into a single 7-category     ;
* race variable using an array sum, exactly as authored upstream.              ;
*******************************************************************************;
  data abc_screening;
    set redcap;
    if redcap_event_name = 'screening_arm_0';

    *recode and create demographic variables;
    studyid = elig_studyid;
    ethnicity = elig_ethnicity;


	 *making new race with 7 categories;
    if ethnicity = 1 and elig_raceother = 1 then elig_raceother = 0;
    race_count = 0;
    array elig_race(5) elig_raceamerind elig_raceasian elig_raceblack elig_racehawaiian elig_racewhite ;
    do i = 1 to 5;
      if elig_race(i) in (0,1) then race_count = race_count + elig_race(i);
    end;
    drop i;

    if elig_racewhite = 1 and race_count = 1 then race = 1; *White;
	if elig_raceamerind = 1 and race_count = 1 then race = 2; *American indian or Alaskan native;
    if elig_raceblack = 1 and race_count = 1 then race = 3; *Black or african american;
    if elig_raceasian = 1 and race_count = 1 then race = 4; *Asian;
	if elig_racehawaii = 1 and race_count = 1 then race =5; *native hawaiian or other pacific islander;
    if elig_raceother = 1 and race_count = 0 then race = 6; *Other;
	if race_count > 1 then race = 7;  *Multiple;
    label race = "Race";

    keep studyid ethnicity race;
  run;

  proc sort data=abc_screening;
    by studyid;
  run;

  proc print data=abc_screening;
    title "ABC screening: harmonized race (7-category) by study id";
  run;

  proc freq data=abc_screening;
    table ethnicity race;
  run;
