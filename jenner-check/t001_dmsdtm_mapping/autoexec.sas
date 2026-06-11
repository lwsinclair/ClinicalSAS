options obs=100;

/* Mock data substituting for the external 'finalraw' library.
   Creates work datasets that the adapted script reads directly. */

data work.dm1;
  length studyid $10 subject $8 ethnic $20 race $20 sex $1 siteid $3
         datapagename $30;
  input studyid $ subject $ birthdtyy ethnic $ race $ sex $
        siteid $ datapagename $;
  datalines;
STUDY001 001 1985 Hispanic White F 101 Demographics
STUDY001 002 1978 NonHispanic Black M 101 Demographics
STUDY001 003 1990 Hispanic Asian F 102 Demographics
STUDY001 004 1982 NonHispanic White M 102 Demographics
STUDY001 005 1975 NonHispanic White F 103 Demographics
;
run;

data work.ae2;
  length subject $8 aestdtmm $3 aestdtdd $2 aestdt $10;
  input subject $ aeout saeth aestdtyy aestdtmm $ aestdtdd $ aestdt $;
  datalines;
001 1 0 2020 01 15 2020-01-15
002 2 0 2020 02 20 2020-02-20
003 5 0 2020 03 10 2020-03-10
004 1 1 2020 04 05 2020-04-05
005 3 0 2020 05 12 2020-05-12
;
run;

data work.iconsent;
  length subject $8;
  input subject $ icdt;
  format icdt yymmdd10.;
  datalines;
001 21930
002 21935
003 21940
004 21945
005 21950
;
run;

data work.trtend;
  length subject $8;
  input subject $ trtendt trtentm dose doseu $;
  format trtendt yymmdd10.;
  datalines;
001 21960 800 150 mg
002 21965 830 80  mg
003 21970 900 150 mg
004 21975 815 80  mg
005 21980 845 .   .
;
run;

data work.trtstart;
  length subject $8;
  input subject $ trtstdt trtsttm dose doseu $;
  format trtstdt yymmdd10.;
  datalines;
001 21930 800 150 mg
002 21935 830 80  mg
003 21940 900 150 mg
004 21945 815 80  mg
005 21950 845 .   .
;
run;
