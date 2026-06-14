options obs=100;
options nofmterr;

*******************************************************************************;
* Bundle setup for t003_baseline_derive                                       ;
* Upstream reads `redcap` from the external ABC libname. This in-memory redcap ;
* stands in for the baseline-visit records the abc_baseline DATA step selects  ;
* (redcap_event_name = '00_bv_arm_1' and hrbp_studyvisit = 0): randomization   ;
* fields, anthropometry, randomization/birth/surgery dates, and the eight      ;
* Epworth Sleepiness Scale (shq_*) items. The shq_* items are laid out in the  ;
* same contiguous order the upstream ESS array name-range relies on.           ;
* Dates are SAS date values (days since 1960-01-01).                           ;
*******************************************************************************;
data redcap;
  infile datalines dsd truncover;
  input elig_studyid $ redcap_event_name $ hrbp_studyvisit
        rand_gender tx_txarm rand_siteid
        tx_randdate rand_date_of_birth tx_lgbmile2
        anth_weight1 anth_weight2 anth_heightcm1 anth_heightcm2
        shq_sitread shq_watchingtv shq_sitinactive shq_ridingforhour
        shq_lyingdown shq_sittalk shq_afterlunch shq_stoppedcar;
  datalines;
ABC001,00_bv_arm_1,0,1,1,3,19875,1897,19981,128.4,129.0,178.0,178.5,2,1,3,2,0,1,2,3
ABC002,00_bv_arm_1,0,2,0,4,19945,3855,.,112.7,113.1,165.2,165.0,1,0,2,1,1,0,1,2
ABC003,00_bv_arm_1,0,1,1,5,20108,-726,.,140.2,139.8,182.1,181.7,3,3,2,3,2,2,3,1
ABC004,09_fu_arm_1,9,1,1,3,19875,1897,19981,120.0,120.5,178.0,178.5,1,1,1,0,0,1,1,1
ABC005,00_bv_arm_1,0,2,0,4,19980,2000,.,98.6,99.0,160.0,160.5,-9,2,2,1,1,1,0,1
;
run;
