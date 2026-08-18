/* Adapted from STAT6250-01_w18-team-1_project1_data_preparation.sas.
   The repo's original script uses PROC HTTP to pull Homicide_Dataset.xlsx
   from a github raw URL and PROC IMPORT to read it into homicide_raw. That
   network fetch is replaced here (see autoexec.sas) by a small inline
   sample of the same public dataset with an identical column layout, so
   every DATA step and PROC below -- the repo's actual logic -- runs
   unmodified. */

* check raw homicide dataset for duplicates with respect to its primary key;
proc sort
    nodupkey
    data=homicide_raw
    dupout=homicide_raw_dups
    out=_null_
    ;
    by
        Record_ID
    ;
run;


* build analytic dataset from FRPM dataset with the least number of columns and
minimal cleaning/transformation needed to address research questions in
corresponding data-analysis files;
data homicide_analytic_file;
    retain
        Record_ID
        Agency_Code
        Agency_Name
        Agency_Type
        City
        State
        Year
        Month
        Incident
        Crime_Type
        Crime_Solved
        Victim_Sex
        Victim_Age
        Victim_Race
        Victim_Ethnicity
        Perpetrator_Sex
        Perpetrator_Age
        Perpetrator_Race
        Perpetrator_Ethnicity
        Relationship
        Weapon
    ;
    keep
        Record_ID
        Agency_Code
        Agency_Name
        Agency_Type
        City
        State
        Year
        Month
        Incident
        Crime_Type
        Crime_Solved
        Victim_Sex
        Victim_Age
        Victim_Race
        Victim_Ethnicity
        Perpetrator_Sex
        Perpetrator_Age
        Perpetrator_Race
        Perpetrator_Ethnicity
        Relationship
        Weapon
    ;
    set homicide_raw;
run;


*
Use PROC FREQ to compute the frequency and percentage of subcategories, and
output the results to a temporary dataset, and use PROC SORT
to extract and sort by row percentages in both ascending and descending
order of the temporary dateset, which will be used as
part of data analysis by CL.
;

proc freq
    data=homicide_analytic_file
    noprint
    ;
    table
        agency_name*crime_solved
        / out=homicide_analytic_file_freq TOTPCT OUTPCT list
    ;
run;

proc sort
    data=homicide_analytic_file_freq
    out=homicide_freq_asc
    ;
    by
        PCT_ROW
    ;
run;

proc sort
    data=homicide_analytic_file_freq
    out=homicide_freq_desc
    ;
    by
        descending PCT_ROW
    ;
run;


*
Use PROC FREQ to compute the frequency and percentage of subcategories like
Victim_Sex, Victim_Race, Victim_Ethnicity state wise and output the results to
a temporary dataset, and use PROC SORT to extract and sort by row percentages
in descending order of the temporary dateset, which will be used as part of
data analysis by AA.
;

proc freq
    data=homicide_analytic_file
	noprint
    ;
    table
        Victim_Sex*State
		/ out=homicide_analytic_file_freq_sex
    ;
run;

proc sort
    data=homicide_analytic_file_freq_sex
    out=homicide_freq_sex_M
    ;
	where
	    Victim_Sex = 'Male'
	;
    by
        descending COUNT
    ;
run;

proc sort
    data=homicide_analytic_file_freq_sex
    out=homicide_freq_sex_F
    ;
	where
	    Victim_Sex = 'Female'
	;
    by
        descending COUNT
    ;
run;

proc freq
    data=homicide_analytic_file
	noprint
    ;
    table
        Victim_Race*State
        / out=homicide_freq_victim_race
    ;
run;

proc freq
    data=homicide_analytic_file
	noprint
    ;
    table
        Victim_Ethnicity*State
        / out=homicide_freq_victim_ethnicity
    ;
run;

proc sort
    data=homicide_freq_victim_race
    out=homicide_freq_victim_white
    ;
	where
	    Victim_Race = 'White'
	;
    by
        descending COUNT
    ;
run;

proc sort
    data=homicide_freq_victim_race
    out=homicide_freq_victim_black
    ;
	where
	    Victim_Race = 'Black'
	;
    by
        descending COUNT
    ;
run;

proc sort
    data=homicide_freq_victim_ethnicity
    out=homicide_freq_victim_nonhispanic
    ;
	where
	    Victim_Ethnicity = 'Not Hispanic'
	;
    by
        descending COUNT
    ;
run;


*
Use PROC FREQ to compute the frequency and percentage of subcategories like
State, Relationship, Crime_Soved and output the results to a temporary dataset,
and use PROC SORT to extract and sort by row percentages in descending order
of the temporary dateset, which will be used as part of data analysis by CN.
;

proc freq
        data=homicide_analytic_file
		    noprint
    ;
    table
        State / out=FreqCountState  list
    ;
run;

proc sort
    data=FreqCountState
	    out=FreqCountState_Desc
	;
	by
	    descending percent
	;
run;

proc freq
        data=homicide_analytic_file
		    noprint
    ;
    table
        Relationship / out=FreqCountRel  list
    ;
run;

proc sort
    data=FreqCountRel
	    out=FreqCountRel_Desc
	;
	by
	    descending percent
	;
run;

proc freq
    data=homicide_analytic_file
        noprint
    ;
    table
        state*crime_solved
        / out=State_Crime_Solved list
    ;
run;

proc sort
    data=State_Crime_Solved
        out=State_Crime_Solved_Desc
    ;
    by
        descending percent
    ;
run;
