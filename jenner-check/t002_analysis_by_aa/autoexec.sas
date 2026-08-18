/* cap input rows for the captured run */
options obs=100;

/* Mock replacement for the repo's PROC HTTP fetch of Homicide_Dataset.xlsx.
   30 rows excerpted from the public Kaggle "Murder Accountability Project"
   Homicide Reports 1980-2014 dataset (FBI Supplementary Homicide Report /
   FOIA release) -- the same public source documented in this repo's own
   STAT6250-01_w18-team-1_project1_data_preparation.sas header comment
   (https://www.kaggle.com/murderaccountability/homicide-reports). Case-level
   incident records only -- no names, no direct identifiers. Column layout
   matches the raw workbook exactly, so the repo's own keep/retain DATA step
   in data_preparation.sas runs unmodified against this sample. */
data homicide_raw;
    infile datalines dsd dlm=',';
    length
        Agency_Code $10 Agency_Name $40 Agency_Type $20 City $30 State $25
        Month $10 Crime_Type $30 Crime_Solved $5 Victim_Sex $10 Victim_Race $35
        Victim_Ethnicity $15 Perpetrator_Sex $10 Perpetrator_Race $35
        Perpetrator_Ethnicity $15 Relationship $20 Weapon $20 Record_Source $5
    ;
    input
        Record_ID Agency_Code $ Agency_Name $ Agency_Type $ City $ State $
        Year Month $ Incident Crime_Type $ Crime_Solved $ Victim_Sex $
        Victim_Age Victim_Race $ Victim_Ethnicity $ Perpetrator_Sex $
        Perpetrator_Age Perpetrator_Race $ Perpetrator_Ethnicity $
        Relationship $ Weapon $ Victim_Count Perpetrator_Count Record_Source $
    ;
    datalines;
1063,"AZ01403","Somerton","Municipal Police","Yuma","Arizona",1980,"September",1,"Murder or Manslaughter","Yes","Male",24,"White","Hispanic","Male",20,"White","Hispanic","Brother","Strangulation",0,0,"FBI"
38478,"OH06200","Ottawa","Sheriff","Ottawa","Ohio",1981,"May",1,"Murder or Manslaughter","Yes","Male",54,"White","Not Hispanic","Male",23,"White","Not Hispanic","Mother","Rifle",2,0,"FBI"
31337,"IN356SP","State Police: Newton County","State Police","Newton","Indiana",1981,"September",1,"Murder or Manslaughter","No","Male",77,"White","Unknown","Unknown",0,"Unknown","Unknown","Unknown","Handgun",1,0,"FBI"
5839,"FL01306","Miami","Municipal Police","Dade","Florida",1980,"May",12,"Murder or Manslaughter","Yes","Male",22,"Black","Not Hispanic","Male",23,"Black","Not Hispanic","Acquaintance","Handgun",0,0,"FBI"
42838,"TXHPD00","Houston","Municipal Police","Harris","Texas",1981,"May",24,"Murder or Manslaughter","Yes","Male",99,"White","Not Hispanic","Male",31,"White","Not Hispanic","Unknown","Blunt Object",0,0,"FBI"
5864,"FL01306","Miami","Municipal Police","Dade","Florida",1980,"June",11,"Murder or Manslaughter","Yes","Female",29,"White","Hispanic","Male",47,"White","Hispanic","Girlfriend","Knife",0,0,"FBI"
38045,"NY03533","Greenwood Lake Village","Municipal Police","Orange","New York",1981,"August",1,"Murder or Manslaughter","Yes","Female",33,"White","Not Hispanic","Male",56,"White","Not Hispanic","Girlfriend","Handgun",0,0,"FBI"
11759,"MI82349","Detroit","Municipal Police","Wayne","Michigan",1980,"November",24,"Murder or Manslaughter","Yes","Male",26,"Black","Unknown","Male",30,"Black","Unknown","Acquaintance","Handgun",0,0,"FBI"
34860,"MS03801","Meridian","Municipal Police","Lauderdale","Mississippi",1981,"November",3,"Murder or Manslaughter","Yes","Male",35,"Black","Not Hispanic","Female",32,"Black","Not Hispanic","Acquaintance","Handgun",0,0,"FBI"
40909,"TNMPD00","Memphis","Municipal Police","Shelby","Tennessee",1981,"June",10,"Murder or Manslaughter","Yes","Male",61,"Black","Not Hispanic","Female",58,"Black","Not Hispanic","Husband","Handgun",0,0,"FBI"
58000,"NY03030","New York","Municipal Police","New York","New York",1982,"April",111,"Murder or Manslaughter","Yes","Male",28,"White","Hispanic","Male",21,"White","Unknown","Stranger","Handgun",0,0,"FBI"
59599,"OH07806","Niles","Municipal Police","Trumbull","Ohio",1982,"October",1,"Murder or Manslaughter","No","Unknown",34,"Unknown","Unknown","Unknown",39,"Unknown","Unknown","Acquaintance","Handgun",0,0,"FBI"
50922,"IA05602","Keokuk","Municipal Police","Lee","Iowa",1982,"September",1,"Murder or Manslaughter","Yes","Male",26,"Black","Not Hispanic","Male",54,"Black","Not Hispanic","Acquaintance","Handgun",0,0,"FBI"
32856,"MD01721","Prince George's County","County Police","Prince George's","Maryland",1981,"September",1,"Murder or Manslaughter","Yes","Male",32,"Black","Not Hispanic","Male",23,"Black","Not Hispanic","Acquaintance","Handgun",0,0,"FBI"
6857,"GA04701","Albany","Municipal Police","Dougherty","Georgia",1980,"February",1,"Murder or Manslaughter","Yes","Male",30,"Black","Unknown","Male",32,"Black","Unknown","Acquaintance","Knife",0,0,"FBI"
5530,"FL01300","Miami-Dade","County Police","Dade","Florida",1980,"January",6,"Murder or Manslaughter","No","Male",29,"White","Not Hispanic","Unknown",0,"Unknown","Unknown","Unknown","Handgun",0,1,"FBI"
39779,"PAPEP00","Philadelphia","Municipal Police","Philadelphia","Pennsylvania",1981,"March",4,"Murder or Manslaughter","Yes","Female",64,"White","Not Hispanic","Female",38,"White","Not Hispanic","Mother","Suffocation",0,0,"FBI"
49851,"FL03500","Lake","Sheriff","Lake","Florida",1982,"March",1,"Murder or Manslaughter","Yes","Female",42,"Native American/Alaska Native","Not Hispanic","Male",47,"Black","Not Hispanic","Girlfriend","Handgun",0,0,"FBI"
50331,"GA01101","Macon","Municipal Police","Bibb","Georgia",1982,"October",2,"Murder or Manslaughter","No","Female",63,"Black","Unknown","Unknown",0,"Unknown","Unknown","Stranger","Blunt Object",0,0,"FBI"
7819,"ILCPD00","Chicago","Municipal Police","Cook","Illinois",1980,"January",41,"Murder or Manslaughter","No","Female",22,"Black","Unknown","Unknown",0,"Unknown","Unknown","Unknown","Knife",0,0,"FBI"
49800,"FL02902","Tampa","Municipal Police","Hillsborough","Florida",1982,"July",2,"Murder or Manslaughter","Yes","Female",26,"White","Unknown","Male",31,"White","Unknown","Girlfriend","Handgun",0,0,"FBI"
23304,"AL00201","Mobile","Municipal Police","Mobile","Alabama",1981,"February",4,"Murder or Manslaughter","Yes","Male",27,"Black","Not Hispanic","Male",29,"Black","Not Hispanic","Stranger","Handgun",0,0,"FBI"
1050,"AZ01400","Yuma","Sheriff","Yuma","Arizona",1980,"January",1,"Murder or Manslaughter","Yes","Male",58,"White","Not Hispanic","Female",47,"White","Not Hispanic","Friend","Handgun",0,1,"FBI"
28332,"FL01306","Miami","Municipal Police","Dade","Florida",1981,"August",18,"Murder or Manslaughter","Yes","Female",22,"Black","Not Hispanic","Female",27,"Black","Not Hispanic","Acquaintance","Handgun",0,0,"FBI"
48278,"CO03000","Jefferson","Sheriff","Jefferson","Colorado",1982,"February",1,"Murder or Manslaughter","No","Male",36,"White","Not Hispanic","Unknown",0,"Unknown","Unknown","Unknown","Firearm",0,0,"FBI"
2068,"CA01941","Long Beach","Municipal Police","Los Angeles","California",1980,"July",5,"Murder or Manslaughter","Yes","Female",65,"Black","Not Hispanic","Male",37,"Black","Not Hispanic","Common-Law Wife","Knife",0,0,"FBI"
29782,"IA07705","West Des Moines","Municipal Police","Polk","Iowa",1981,"February",1,"Murder or Manslaughter","Yes","Female",12,"White","Not Hispanic","Male",20,"White","Not Hispanic","Stranger","Fire",1,0,"FBI"
37577,"NY03030","New York","Municipal Police","New York","New York",1981,"September",62,"Murder or Manslaughter","No","Male",57,"White","Unknown","Unknown",0,"Unknown","Unknown","Unknown","Knife",0,0,"FBI"
29506,"GAAPD00","Atlanta","Municipal Police","Fulton","Georgia",1981,"March",8,"Murder or Manslaughter","Yes","Male",19,"Black","Not Hispanic","Male",29,"Black","Not Hispanic","Sister","Handgun",1,0,"FBI"
25914,"CA03001","Anaheim","Municipal Police","Orange","California",1981,"January",4,"Murder or Manslaughter","Yes","Male",37,"White","Not Hispanic","Male",48,"White","Not Hispanic","Unknown","Handgun",0,0,"FBI"
;
run;
