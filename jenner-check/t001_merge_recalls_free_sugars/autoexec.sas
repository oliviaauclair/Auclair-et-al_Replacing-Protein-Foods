options obs=100; /* cap input rows for the captured run */

/* Small stand-ins for the restricted CCHS 2015 files and the free sugars
   workbook, with the same variable names the script reads. */
libname fid ".";
libname fdc ".";
libname hs  ".";

data fid.cchs_2015_fid_nofmt_f1_v2;
  input sampleid :$25. suppid seqid fid_fid fid_cde fid_fgr :$3. fid_wtg fid_ekc fid_fas fid_pro fid_dmg fid_cal fid_iro fid_sod fid_pot fid_car fid_fap fid_fam;
  datalines;
S001 1 1 1 1001 01A 250 120 1.5 8.0 1.1 300 0.2 100 350 12 0.4 0.6
S001 1 2 2 2002 05B 120 300 4.0 15.0 0.0 20 2.5 400 280 1 0.5 1.8
S001 2 1 3 1001 01A 200 96 1.2 6.4 0.9 240 0.1 80 280 9.6 0.3 0.5
S002 1 1 1 3003 08A 100 250 3.2 20.0 0.0 15 1.8 300 250 0 0.2 2.2
S002 1 2 2 1001 01A 300 144 1.8 9.6 1.3 360 0.3 120 420 14.4 0.5 0.7
S002 2 1 3 3003 08A 99999.9 99999.9 99999.9 99999.9 99999.9 99999.9 99999.9 99999.9 99999.9 99999.9 99999.9 99999.9
S003 1 1 1 2002 05B 150 375 5.0 18.0 0.0 25 3.1 500 350 1 0.6 2.2
S003 2 1 2 4004 33A 30 180 1.0 7.0 0.0 40 1.0 5 180 6 3.0 4.0
S004 1 1 1 1001 01A 250 120 1.5 8.0 1.1 300 0.2 100 350 12 0.4 0.6
S005_ 1 1 1 2002 05B 120 300 4.0 15.0 0.0 20 2.5 400 280 1 0.5 1.8
S006 1 1 1 4004 33A 40 240 1.3 9.3 0.0 53 1.3 7 240 8 4.0 5.3
;
run;

data fdc.cchs_2015_nu_fdc_f1_nofmt_v3;
  input fid_cde fdc_den :$30.;
  datalines;
1001 Milk_2pct
2002 Beef_ground
3003 Cheddar_cheese
4004 Almonds
;
run;

data hs.cchs_2015_nu_hs_nofmt_f1_v2;
  input sampleid :$25. dhh_age whc_03 whc_05 fsddfas fsddfam fsddfap fsddsod fsddekc;
  datalines;
S001 34 2 2 10 12 4 2100 1800
S002 52 2 2 14 16 5 2600 2200
S003 41 1 2 9 10 3 1900 1700
S004 17 2 2 8 9 3 1500 1400
S005_ 29 2 1 11 11 4 2000 1900
S006 63 2 2 12 13 5 2300 2000
;
run;

/* free_sugars.xlsx stand-in: code is read as text and converted by the script */
data freesug;
  input code :$8. description :$30. free_sug;
  datalines;
1001 Milk_2pct 0
2002 Beef_ground 0
3003 Cheddar_cheese 0
4004 Almonds 4.5
9999 Sweet_item 62.0
;
run;
