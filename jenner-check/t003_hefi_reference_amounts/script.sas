data hefi;
	set hefi;
	if ra_g="NA" then ra_g=.;
	ra_g_numeric=input(ra_g, best5.);
	drop ra_g fdc_den;
run;

data hefi;
	set hefi;
	length fid_cde 6;
run;

proc sort data=sbgrps; by fid_cde; run;
proc sort data=hefi; by fid_cde; run;

/*Merge HEFI dataset with CCHS data*/
data fid_hefi;
	merge sbgrps hefi;
	by fid_cde;
	if suppid=. /*or suppid=2*/ then delete;
run;
/*648,495 observations (both recalls)*/
/*495,179 observations (1st recall)

/*Convert RA_g to numeric*/
/*Calculate derived variables*/
data fid_hefi;
	set fid_hefi;
	if fid_wtg ne . and ra_g_numeric ne . then ra_cnsmd=fid_wtg/ra_g_numeric;
run;

/*Comparing HEFI and protein foods group categories*/
/*data cchs_hefi_ctgry;
	set fid_hefi;
	keep fid_cde food_subgrp HEFI2019Cat;
	if HEFI2019Cat="not considered (e.g. herbs, spices, fats, oils, no RA)" then delete;
run;

proc sort data=cchs_hefi_ctgry; by HEFI2019Cat food_subgrp; run;

proc freq data=cchs_hefi_ctgry;
	table HEFI2019Cat*food_subgrp;
run;

/*What we need to do is aggregate ras for each hefi component and food_subgrp*/

/*Aggregate RAs per HEFI group*/

/***********/																
/*Vegfruits*/																
/***********/																
	data hefi_vegfruits;															
		set fid_hefi;														
		if hefi2019cat="vegfruits";														
	run;															
	proc sql;															
		create table ra_vegfruits as														
		select sampleid,														
		sum (ra_cnsmd) as vegfruits1,														
		sum (fid_wtg) as vegfruits1_wtg from hefi_vegfruits														
		group by sampleid;														
	quit;															
/*food_subgrp #13*/																
	data hefi_vegfruits_13;															
		set fid_hefi;														
		if hefi2019cat="vegfruits" and food_subgrp=13;														
	run;															
	proc sql;															
		create table ra_vegfruits_13 as														
		select sampleid,														
		sum (ra_cnsmd) as vegfruits1_13,														
		sum (fid_wtg) as vegfruits1_13_wtg from hefi_vegfruits_13														
		group by sampleid;														
	quit;															
																
/*Wholegrfoods*/																
	data hefi_wholegrfoods;															
		set fid_hefi;														
		if hefi2019cat="wholegrfoods";														
	run;															
	proc sql;															
		create table ra_wholegrfoods as														
		select sampleid,														
		sum (ra_cnsmd) as wholegrfoods1,														
		sum (fid_wtg) as wholegrfoods1_wtg from hefi_wholegrfoods														
		group by sampleid;														
	quit;															
																
/*Nonwholegrfoods*/																
	data hefi_nonwholegrfoods;															
		set fid_hefi;														
		if hefi2019cat="nonwholegrfoods";														
	run;															
	proc sql;															
		create table ra_nonwholegrfoods as														
		select sampleid,														
		sum (ra_cnsmd) as nonwholegrfoods1,														
		sum (fid_wtg) as nonwholegrfoods1_wtg from hefi_nonwholegrfoods														
		group by sampleid;														
	quit;															
																
/****************/																
