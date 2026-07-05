set talk off
store 10 to trs_cais,trs_bq0,trs_bq1
save all like trs* to regle.trs
clear all
restore from regle.trs additive
? trs_cais,trs_bq0,trs_bq1
