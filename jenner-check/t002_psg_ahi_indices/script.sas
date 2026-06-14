*******************************************************************************;
* Derived from scripts/prepare-abc-for-nsrr.sas (abc_psg DATA step).           ;
* Computes apnea-hypopnea, obstructive, and central indices (events/hour) from ;
* PSG event counts and sleep period, then renames sleep-architecture and       ;
* saturation fields to NSRR standardized names. Index arithmetic and renames   ;
* are upstream verbatim.                                                        ;
*******************************************************************************;
  data abc_psg;
    set abcpsg;

    ahi_ap0uhp3x3u_f1t1 = 60 * (hrembp3 + hrop3 + hnrbp3 + hnrop3 + urbp3 + urop3 + unrbp3 + unrop3 + carbp + carop + canbp + canop + oarbp + oarop + oanbp + oanop) / slpprdp;
    ahi_ap0uhp3x4u_f1t1 = 60 * (hrembp4 + hrop4 + hnrbp4 + hnrop4 + urbp4 + urop4 + unrbp4 + unrop4 + carbp + carop + canbp + canop + oarbp + oarop + oanbp + oanop) / slpprdp;
    ahi_ap0uhp3x3r_f1t1 = 60 * (hremba3 + hroa3 + hnrba3 + hnroa3 + urbpa3 + uropa3 + unrbpa3 + unropa3 + carbp + carop + canbp + canop + oarbp + oarop + oanbp + oanop) / slpprdp;
    ahi_ap0uhp3x4r_f1t1 = 60 * (hremba4 + hroa4 + hnrba4 + hnroa4 + urbpa4 + uropa4 + unrbpa4 + unropa4 + carbp + carop + canbp + canop + oarbp + oarop + oanbp + oanop) / slpprdp;

    oahi_oa0uhp3x3u_f1t1 = 60 * (hrembp3 + hrop3 + hnrbp3 + hnrop3 + urbp3 + urop3 + unrbp3 + unrop3 + oarbp + oarop + oanbp + oanop) / slpprdp;
    oahi_oa0uhp3x4u_f1t1 = 60 * (hrembp4 + hrop4 + hnrbp4 + hnrop4 + urbp4 + urop4 + unrbp4 + unrop4 + oarbp + oarop + oanbp + oanop) / slpprdp;
    oahi_oa0uhp3x3r_f1t1 = 60 * (hremba3 + hroa3 + hnrba3 + hnroa3 + urbpa3 + uropa3 + unrbpa3 + unropa3 + oarbp + oarop + oanbp + oanop) / slpprdp;
    oahi_oa0uhp3x4r_f1t1 = 60 * (hremba4 + hroa4 + hnrba4 + hnroa4 + urbpa4 + uropa4 + unrbpa4 + unropa4 + oarbp + oarop + oanbp + oanop) / slpprdp;

    cahi_ca0uhp3x3u_f1t1 = 60 * (hrembp3 + hrop3 + hnrbp3 + hnrop3 + urbp3 + urop3 + unrbp3 + unrop3 + carbp + carop + canbp + canop) / slpprdp;
    cahi_ca0uhp3x4u_f1t1 = 60 * (hrembp4 + hrop4 + hnrbp4 + hnrop4 + urbp4 + urop4 + unrbp4 + unrop4 + carbp + carop + canbp + canop) / slpprdp;
    cahi_ca0uhp3x3r_f1t1 = 60 * (hremba3 + hroa3 + hnrba3 + hnroa3 + urbpa3 + uropa3 + unrbpa3 + unropa3 + carbp + carop + canbp + canop) / slpprdp;
    cahi_ca0uhp3x4r_f1t1 = 60 * (hremba4 + hroa4 + hnrba4 + hnroa4 + urbpa4 + uropa4 + unrbpa4 + unropa4 + carbp + carop + canbp + canop) / slpprdp;

    cai_ca0u_f1t1 = 60 * (carbp + carop + canbp + canop) / slpprdp;
    oai_oa0u_f1t1 = 60 * (oarbp + oarop + oanbp + oanop) / slpprdp;
    hi_hp3x0u_f1t1 = 60 * (hrembp + hrop + hnrbp + hnrop + urbp + urop + unrbp + unrop) / slpprdp;

    *rename variables;
    rename
      bpmavg = avglvlhr_f1t1
      slpprdp = ttldursp_f1t1
      timest1p = pctdursp_s1_f1t1
      timest2p = pctdursp_s2_f1t1
      times34p = pctdursp_s3_f1t1
      timeremp = pctdursp_sr_f1t1
      timest1 = ttldursp_s1_f1t1
      timest2 = ttldursp_s2_f1t1
      timest34 = ttldursp_s3_f1t1
      timerem = ttldursp_sr_f1t1
      pctlt90 = pctdursp_salt90_f1t1
      pctlt85 = pctdursp_salt85_f1t1
      pctlt80 = pctdursp_salt80_f1t1
      pctlt75 = pctdursp_salt75_f1t1
      avgsat = avglvlsa_f1t1
      minsat = minlvlsa_f1t1
      ;

    keep
      studyid
      studyvisit
      ahi_ap0uhp3x3u_f1t1
      ahi_ap0uhp3x4u_f1t1
      ahi_ap0uhp3x3r_f1t1
      ahi_ap0uhp3x4r_f1t1
      oahi_oa0uhp3x3u_f1t1
      oahi_oa0uhp3x4u_f1t1
      oahi_oa0uhp3x3r_f1t1
      oahi_oa0uhp3x4r_f1t1
      cahi_ca0uhp3x3u_f1t1
      cahi_ca0uhp3x4u_f1t1
      cahi_ca0uhp3x3r_f1t1
      cahi_ca0uhp3x4r_f1t1
      cai_ca0u_f1t1
      oai_oa0u_f1t1
      hi_hp3x0u_f1t1
	  bpmavg
	  slpprdp
	  timest1p
	  timest2p
      times34p
      timeremp
      timest1
      timest2
      timest34
      timerem
      pctlt90
      pctlt85
      pctlt80
      pctlt75
      avgsat
      minsat
      ;
  run;

  proc sort data=abc_psg;
    by
      studyid
      studyvisit
      ;
  run;

  proc print data=abc_psg (obs=6);
    var studyid studyvisit ahi_ap0uhp3x3u_f1t1 oahi_oa0uhp3x3u_f1t1 cahi_ca0uhp3x3u_f1t1 cai_ca0u_f1t1 oai_oa0u_f1t1 hi_hp3x0u_f1t1;
    title "ABC PSG: derived apnea-hypopnea indices (events/hour) by visit";
  run;

  proc means data=abc_psg n mean min max;
    var ahi_ap0uhp3x3u_f1t1 ahi_ap0uhp3x4u_f1t1 oahi_oa0uhp3x3u_f1t1 cai_ca0u_f1t1 ttldursp_f1t1;
    title "ABC PSG: distribution of harmonized indices";
  run;
