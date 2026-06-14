*******************************************************************************;
* Derived from scripts/prepare-abc-for-nsrr.sas (abc_baseline DATA step).      ;
* Builds the baseline-visit record: BMI from paired weight/height measures,    ;
* age at randomization from dates, days-to-surgery + a surgery-occurred flag,  ;
* and an Epworth Sleepiness Scale total over the eight shq_* items (negatives  ;
* set to missing first). Derivations, renames and keeps are upstream verbatim;  ;
* the three ESS variable lists are written out as the explicit eight shq_*      ;
* items (the same contiguous block the upstream shq_sitread--shq_stoppedcar     ;
* name-range selects).                                                          ;
*******************************************************************************;
  data abc_baseline;
  retain studyid;
    set redcap;
    if redcap_event_name = '00_bv_arm_1' and hrbp_studyvisit = 0;

    visitnumber = 0;
    gender = rand_gender;
    rand_treatmentarm = tx_txarm;
    surgerydate = tx_lgbmile2;
    studyid = elig_studyid;
    rand_siteid = rand_siteid - 2;

    visitdate_base = tx_randdate;
    format visitdate_base mmddyy10.;

    age_base = (tx_randdate - rand_date_of_birth) / 365.25;

    bmi = mean(anth_weight1,anth_weight2) / ((mean(anth_heightcm1,anth_heightcm2)/100)**2);

    daystosurgery = surgerydate - visitdate_base;

    if surgerydate > . then surgery_occurred = 1;
    else surgery_occurred = 0;

    weight = mean(anth_weight1,anth_weight2);

    height = mean(anth_heightcm1,anth_heightcm2);

    visitdate = 01;

    array ess(8) shq_sitread shq_watchingtv shq_sitinactive shq_ridingforhour
                 shq_lyingdown shq_sittalk shq_afterlunch shq_stoppedcar;
    do i=1 to 8;
      if ess(i) < 0 then ess(i) = .;
    end;
    drop i;
    ess_total = sum(of shq_sitread shq_watchingtv shq_sitinactive shq_ridingforhour
                      shq_lyingdown shq_sittalk shq_afterlunch shq_stoppedcar);

    rename
        shq_sitread = ess_1sitread
        shq_watchingtv = ess_2watchingtv
        shq_sitinactive = ess_3sitinactive
        shq_ridingforhour = ess_4passenger
        shq_lyingdown = ess_5lyingdown
        shq_sittalk = ess_6sittalk
        shq_afterlunch = ess_7afterlunch
        shq_stoppedcar = ess_8stoppedcar
        ;

    keep
      studyid
      visitnumber
      visitdate
      age_base
      gender
      rand_treatmentarm
      surgery_occurred
      daystosurgery
      bmi
      visitdate_base
      surgery_occurred
      weight
      height
      rand_siteid
      shq_sitread shq_watchingtv shq_sitinactive shq_ridingforhour
      shq_lyingdown shq_sittalk shq_afterlunch shq_stoppedcar
      ess_total;
  run;

  data abc_partial_baseline;
    set abc_baseline;
    keep studyid age_base gender rand_treatmentarm visitdate_base rand_siteid;
  run;

  proc sort data = abc_baseline;
    by studyid;
  run;

  proc sort data = abc_partial_baseline;
    by studyid;
  run;

  proc print data=abc_baseline;
    var studyid visitnumber age_base gender rand_treatmentarm bmi weight height
        surgery_occurred daystosurgery rand_siteid ess_total;
    title "ABC baseline: derived demographics, BMI, surgery status, ESS total";
  run;

  proc means data=abc_baseline n mean min max;
    var age_base bmi weight height ess_total;
    title "ABC baseline: summary of derived continuous measures";
  run;
