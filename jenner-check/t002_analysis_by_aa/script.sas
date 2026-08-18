/* Adapted from STAT6250-01_w18-team-1_project1_data_analysis_by_AA.sas.
   The original file uses an OS shell trick (X "cd ...") plus
   %include '.\STAT6250-01_w18-team-1_project1_data_preparation.sas' to pull
   in the shared data-prep pipeline before running its own analysis; here the
   %include is inlined directly (its logic is unmodified from the source
   file) and its PROC HTTP dataset fetch is replaced by the mock data loaded
   in autoexec.sas. Every title, footnote and PROC step below -- the file's
   actual research questions and methodology notes -- is untouched. */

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


title1
'Research Question: What is the distribution of the homicides in regards to the sex of victims by state?'
;

title2
'Rationale: It would help in better gender profiling of the homicide victims.'
;

footnote1
'Based on the above output, combining all states, males are more likely to be homicide victims(almost 77%)'
;

footnote2
'Based on the above output, there are no states where female homicide victims outnumber male homicide victims.'
;

footnote3
'Based on gender profiling of homicide victims, states should take effective measures to curtail male homicides.'
;

footnote4
'Based on the above output, California ranks highest with the most number of male as well as female homicide victims.'
;

footnote5
'Further analysis is required to understand why in certain states the gender of homicide victims is unknown.'
;
*
Methodology: Use PROC FREQ to calculate the frequency of the homicide victims
in regards to Victim_Sex by State. Also, use PROC PRINT to print the top 5
states with maximum male and female homicide victims.

Limitations: This methodology does not account for states with missing data,
nor does it attempt to validate data in any way.


Possible Follow-up Steps: We need to also consider this statistics in relation
to the population of males/females in the states in terms of percentage. That
would shed more insights into profiling homicide victims per state based on
sex.
;
proc freq
        data=homicide_analytic_file
    ;
    table
        Victim_Sex*State
        / missing norow nocol
    ;
run;

proc print
    data=homicide_freq_sex_M(obs=5)
    ;
run;

proc print
    data=homicide_freq_sex_F(obs=5)
    ;
run;
title;
footnote;



title1
'Research Question: What is the distribution of the homicides in regards to the minimum age of the victim per state?'
;

title2
'Rationale: This would help identify the states having maximum homicide victims as new born/infants'
;

footnote1
'Based on the above output, California has the highest number(18,115) of homicide victims as new born/infants(age 0).'
;

footnote2
'Based on the above output, New York(11,484) and Texas(11,103) rank second and third with the highest number of homicides victims as new born/infants(age 0).'
;

footnote3
"Except, West Virginia which has the minimum homicide victim age as 1, minimum victim age is 0 for all other states."
;
*
Methodology: Compute PROC MEANS(MIN) by class State and Victim_Age variable

Limitations: This methodology does not account for states with missing data,
nor does it attempt to validate data in any way.

Possible Follow-up Steps: We need to also consider this statistics in relation
to the population of infants in the states in terms of percentage. That would
shed more information/insights into the infant homicide victims per state.
;
proc means
    min
    data=homicide_analytic_file
    ;
    class
        State
    ;
    var
        Victim_Age
	;
run;
title;
footnote;



title1
'Research Question: What is the distribution of the homicides in regards to the race/ethnicity of victims by state?'
;

title2
'Rationale: It would help in better profiling of the homicide victims in various states.'
;

footnote1
'Based on the output, the most number of homicide victims are likely to be white(54.49%), followed by black(42.65%).'
;

footnote2
'About 60% of the total homicide victims combining all states are of Non-Hispanic ethnicity.'
;
*
Methodology: Use PROC FREQ to calculate the frequency of the homicide victims
in regards to Victim_Race and Victim_Ethnicity by State. Also, use PROC PRINT
to print the top 5 states with maximum white, black, Non-Hispanic homicide
victims.

Limitations: This methodology does not account for states with missing data,
nor does it attempt to validate data in any way.

Possible Follow-up Steps: We need to also consider this statistics in relation
to total black, white and Non-Hispanic population in the states in terms of
percentage. That would shed more insights into profiling homicide victims per
state based on race and ethnicity.
;
proc freq
        data=homicide_analytic_file
    ;
    tables
        Victim_Race*State
        Victim_Ethnicity*State
        / missing norow nocol
    ;
run;

proc print
    data=homicide_freq_victim_white(obs=5)
    ;
run;

proc print
    data=homicide_freq_victim_black(obs=5)
    ;
run;

proc print
    data=homicide_freq_victim_nonhispanic(obs=5)
    ;
run;
title;
footnote;
