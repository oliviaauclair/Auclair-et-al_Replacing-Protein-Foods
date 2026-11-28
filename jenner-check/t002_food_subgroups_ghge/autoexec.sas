options obs=100; /* cap input rows for the captured run */

/* Small stand-in for rclls_ghge_ovrd (the per-respondent food records the
   script classifies), with the variables the script reads. */
data rclls_ghge_ovrd;
  input sampleid :$8. suppid seqid fid_cde fid_fgr :$3. fid_wtg ghge_loss_kg_food;
  datalines;
S001 1 1 6001 22A 120 30.5
S001 1 2 6002 10A 250 1.4
S001 1 3 6329 36A 200 0.9
S001 2 1 6003 14B 30 11.2
S002 1 1 6004 25C 85 6.1
S002 1 2 6005 33A 20 2.3
S002 1 3 6720 36K 250 0.9
S002 2 1 6006 37B 100 2.1
S003 1 1 6007 24A 90 25.0
S003 1 2 6008 15A 150 1.8
S003 1 3 6009 17A 10 9.6
S003 2 1 6010 09B 80 .
S004 1 1 6011 33B 15 0.6
S004 1 2 6012 28A 40 7.4
S004 1 3 6013 13C 20 3.4
S004 1 4 6014 99Z 300 .
;
run;
