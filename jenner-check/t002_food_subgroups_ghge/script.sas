data sbgrps;
	set rclls_ghge_ovrd;

/*RED AND PROCESSED MEAT*/
	/*Beef*/
		if FID_FGR="22A" or FID_FGR="22B" or FID_FGR="22C" or FID_FGR="23A"
		or FID_FGR="23B"
			then food_subgrp=1;
	/*Lamb*/
		if FID_FGR="24A" or FID_FGR="24B"
			then food_subgrp=2;
	/*Pork*/
		if FID_FGR="25A" or FID_FGR="25B" or FID_FGR="25C" or FID_FGR="25D"
		or FID_FGR="25E"
			then food_subgrp=3;
	/*Luncheon and other meat (liver, offal, game meat)*/
		if FID_FGR="28A" or FID_FGR="28B" or FID_FGR="29A" or FID_FGR="30A"
		or FID_FGR="31A" or FID_FGR="32A"
			then food_subgrp=4;

/*DAIRY*/
	/*Milk*/
		if FID_FGR="10A" or FID_FGR="10B" or FID_FGR="10C" or FID_FGR="10D"
		or FID_FGR="10E" or FID_FGR="10F" or FID_FGR="10G" or FID_FGR="10H"
		or FID_FGR="10I" or FID_FGR="10K"
			then food_subgrp=5;
	/*Cheese*/
		if FID_FGR="14A" or FID_FGR="14B" or FID_FGR="14C" or FID_FGR="14D"
			then food_subgrp=6;
	/*Yoghurt*/	
		if FID_FGR="15A" or FID_FGR="15B"
			then food_subgrp=7;
	/*Cream*/
		if FID_FGR="13A" or FID_FGR="13B" or FID_FGR="13C" or FID_FGR="13D"
			then food_subgrp=8;
	/*Butter*/
		if FID_FGR="17A"
			then food_subgrp=9;
	/*Frozen dairy*/
		if FID_FGR="09A" or FID_FGR="09B" or FID_FGR="09C" 
			then food_subgrp=10;

/*NUTS, SEEDS, AND LEGUMES (including soy beverage)*/
	/*Nuts and nut butters*/
		if FID_FGR="33A" or FID_FGR="33C"
			then food_subgrp=11;
	/*Seeds*/
		if FID_FGR="33B"
			then food_subgrp=12;
	/*Legumes (including beans and peas)*/
		if FID_FGR="36A" or FID_FGR="36K" or FID_FGR="37A"
			then food_subgrp=13;
	/*Tofu*/
		if FID_FGR="37B"
			then food_subgrp=14;
	/*Soy beverage*/
		if fid_cde=6329 or fid_cde=6330 or fid_cde=6720
			then food_subgrp=15;

run;

proc freq data=sbgrps;
	table food_subgrp;
run;

/*Check ghge coverage*/
/*proc sort data=sbgrps; by fid_cde; run;
data cvrg;
	update sbgrps(obs=0)sbgrps;
	by fid_cde;
	if ghge_loss_kg_food=.;
	keep fid_cde fdc_den ghge_loss_kg_food;
run;
/*2,621 observations*/
/*proc means n nmiss data=cvrg;
	var ghge_loss_kg_food;
run;
/*100-(115/2,621) = 95.61% coverage*/

/***********************************************************************/
/* Step 3.2: Variable for GHGE accounting for amount of food consumed  */
/***********************************************************************/

data sbgrps; 
	set sbgrps;
		
	/*This variable will be aggregated for replacement foods per respondent*/
	/*Food grams/1000 -> kg * GHGE = X CO2-eq*/
	if fid_wtg ne . and ghge_loss_kg_food ne . then kg_x_co2eq_per_kg=(fid_wtg/1000)*ghge_loss_kg_food;

run;

proc means n nmiss min max data=sbgrps;
	var kg_x_co2eq_per_kg;
run;

