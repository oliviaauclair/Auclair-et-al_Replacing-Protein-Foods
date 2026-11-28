options obs=100; /* cap input rows for the captured run */

/* Small stand-ins for the data sets the script reads: sbgrps (classified
   food records) and hefi (the hefi_2019.xlsx reference-amount table). */
data sbgrps;
  input sampleid :$8. suppid seqid fid_cde fid_wtg food_subgrp;
  datalines;
S001 1 1 1001 250 5
S001 1 2 2002 120 1
S001 1 3 5005 80 .
S001 2 1 1001 200 5
S002 1 1 3003 100 6
S002 1 2 4004 30 11
S002 1 3 5005 150 13
S002 2 1 6006 60 3
S003 1 1 5005 90 13
S003 1 2 2002 110 1
;
run;

data hefi;
  input fid_cde fdc_den :$12. ra_g :$4. HEFI2019Cat :$16.;
  datalines;
1001 milk 250 wholegrfoods
2002 beef 75 profoodsanimal
3003 cheese 50 profoodsanimal
4004 almonds 30 nonwholegrfoods
5005 lentils 175 vegfruits
6006 pork 75 profoodsanimal
7007 spice NA not_considered
;
run;
