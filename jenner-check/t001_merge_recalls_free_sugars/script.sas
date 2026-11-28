/***********************************************************************/

/***********************************************************************/
/* Step 1.1: Merge 24-h recall files with food descriptions 		   */
/***********************************************************************/

/*FID file (24-h recalls, multiple records per respondent)*/
libname fid ".";
data fid; set fid.cchs_2015_fid_nofmt_f1_v2;
run;
	
	/*Summary FID file (only keep variables of interest for clarity)*/
	data fid_smry;
		set fid;
		keep sampleid suppid seqid fid_fid fid_cde fid_fgr fid_wtg fid_ekc fid_fas fid_pro fid_dmg fid_cal fid_iro fid_sod fid_pot fid_car fid_fap fid_fam;
	run; 

/*FDC file (food descriptions, 1 record per food)*/
libname fdc ".";
data fdc; set fdc.cchs_2015_nu_fdc_f1_nofmt_v3;
run;

	/*Summary FDC file (only keep variables of interest for clarity)*/
	data desc_smry;
		set fdc;
		keep fid_cde fdc_den /*fdc_ekc fdc_pro fdc_sug fdc_fas fdc_dmg fdc_cal fdc_iro fdc_sod fdc_pot*/;
	run;

/*Merge FID and FDC files*/
proc sort data=fid_smry; by fid_cde; run;
proc sort data=desc_smry; by fid_cde; run;

data rclls;
	merge fid_smry desc_smry;
	by fid_cde;
	if suppid=. then delete;
run;

/***********************************************************************/
/* Step 1.2: Link CCHS foods to free sugars database				   */
/***********************************************************************/

/*Free sugars database (Rana et al., 2021)*/
/*7,041 observations*/

data freesug_v2;
	set freesug;
	fid_cde=input(code, best12.);
run; 
/*7,041 observations*/

proc sort data=freesug_v2; by fid_cde; run;
proc sort data=rclls; by fid_cde; run;

data rclls_v2;
	merge rclls freesug_v2;
	by fid_cde;
	if suppid=. then delete;
	/*Set missing values for fid_wtg to .*/
	if fid_wtg > 99999 then fid_wtg=.;	
	/*Express free sugars per g (instead of per 100 g) and multiply by food weight*/					
	if free_sug ne . and free_sug ne 0 and fid_wtg ne . then free_sug_g=fid_wtg*(free_sug/100);
	if free_sug=0 then free_sug_g=0;
	if free_sug=. then free_sug_g=.;
	drop code description /*free_sug*/;
run;

proc means n nmiss mean min max data=rclls_v2;
	var free_sug free_sug_g;
run;

/***********************************************************************/
/* Step 1.3: Apply exlcusion criteria to HS file					   */
/***********************************************************************/

/*HS file (1 record per respondent)*/
libname hs ".";
data hs; set hs.cchs_2015_nu_hs_nofmt_f1_v2;
run;
/*20,487 observations*/

data hs_exclu;
	set hs;
	/*Excusion criteria*/
	if dhh_age <19 then delete;								/*Respondents <19 y*/
	if whc_03=1 then delete;								/*Pregnant women*/
	if whc_05=1 then delete;								/*Breastfeeding women*/
	/*Respondents that did not complete a 24-h recall*/
	if sampleid='1207019131002865079_'
	or sampleid='3518029531110247512_'
	or sampleid='3520483061118731181_'
	or sampleid='35D0741841124421623_' then delete;
	id=1;													/*Variable to identify sample respondents post exclusion critiera*/	
	keep sampleid id fsddfas fsddfam fsddfap fsddsod fsddekc;								
run;
/*n = 13,612 observations (Master Files)*/

/*20,487 - 13,919 (<19 y) = 6,568 (32.06%)
13,919 - 13,803 (pregnant) = 116 (0.57%)
13,803 - 13,616 (breastfeeding) = 187 (0.09%)
13,616 - 13,612 (no 24-h recall) = 4 (0.02%)

/***********************************************************************/
/* Step 1.4: Merge HS file with 24-h recalls file 					   */
/***********************************************************************/

proc sort data=hs_exclu; by sampleid; run;
proc sort data=rclls_v2; by sampleid; run;

/*This file contains the 24-h recalls of CCHS sample (exclusion criteria applied)*/
data hs_rclls;
	merge hs_exclu rclls_v2;
	by sampleid;
	if id=1;
	/*Set missing values for energy and nutrients to .*/
	if fid_ekc > 99999 then fid_ekc=.;						/*Energy*/
	/*if fid_sug > 99999 then fid_sug=.;					/*Sugar*/
	if fid_fas > 99999 then fid_fas=.;						/*Saturated fat*/
	if fid_pro > 99999 then fid_pro=.;						/*Protein*/
	if fid_dmg > 99999 then fid_dmg=.;						/*Vitamin D*/
	if fid_cal > 99999 then fid_cal=.;						/*Calcium*/
	if fid_iro > 99999 then fid_iro=.;						/*Iron*/
	if fid_sod > 99999 then fid_sod=.;						/*Sodium*/
	if fid_pot > 99999 then fid_pot=.;						/*Potassium*/
	if fid_car > 99999 then fid_car=.;						/*Carbs*/
	if fid_fam > 99999 then fid_fam=.;						/*MUFAs*/
	if fid_fap > 99999 then fid_fap=.;						/*PUFAs*/
	drop id;
run;
/*653,861 observations (PUMF)*/
/*648,495 observations (Master Files)*/

proc sort data=hs_rclls; by sampleid suppid seqid; run;

/*Check for missing values*/
proc means n nmiss min max data=hs_rclls;
	var fid_wtg fid_ekc fid_pro fid_fas fid_dmg fid_cal fid_iro fid_sod fid_pot fid_car;
run;

/***********************************************************************/
