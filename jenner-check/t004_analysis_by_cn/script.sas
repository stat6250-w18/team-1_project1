/* Adapted from STAT6250-01_w18-team-1_project1_data_analysis_by_CN.sas.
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


title1
'Research Question: What are the top 5 states with highest number of homicides?'
;

title2
'Rationale: This would help to understand at which states homicides happen the most, and thus the plan on police allocation could be made properly.'
;

footnote1
'Based on the above output, homicides happen the most at California, New York, Texas, Florida and Michigan.'
;
*
Methodology: Use PROC PRINT to print just the first five observations from
the temporary dataset created in the corresponding data-prep file.

Limitations: This methodology does not account for states with missing data,
nor does it attempt to validate data in any way.

Possible Follow-up Steps: Study the homicides by year at each state to see the
changes or patterns.
;
proc print
    data=FreqCountState_Desc (obs=5)
	;
run;
title;
footnote;



title1
'Research Question: What are the top five relationships between the victims and perpetrators that are involved in the incidents?'
;

title2
'Rationale: This would help to identify what types of relationships have the highest homicide rates, and could help investigators profile a likely perpetrator.'
;

footnote1
'Based on the above output, the common relationships between victims and perpetrators are unknown.'
;

footnote2
'Based on the above output, the second and third relationships that are most involved in homicides are accquaintance and strangers.'
;

footnote3
'Based on the above output, the homicides also often happen between wife-husbands, and friends.'
;
*
Methodology: Use PROC PRINT to print just the first five observations from
the temporary dataset created in the corresponding data-prep file.

Limitations: This methodology does not account for states with missing data,
nor does it attempt to validate data in any way.

Possible Follow-up Steps: Study why there are so many "unknown" relationships
in homicide cases.
;
proc print
    data=FreqCountRel_Desc (obs=5)
	;
run;
title;
footnote;



title1
'Research Question: How is the number of crimes that was solved successfully by state?'
;

title2
'Rationale: This would help to identify the performance of solving homicides at each state of all time.'
;

footnote1
'Based on the above output, California and Texas are the top two states that successfully solved homicide cases, nearly 11 percent and 7 percent respectivey.'
;

footnote2
'Based on the above output, Vermont is the state that has lowest rate of solving homicide cases with 0.03 percent.'
;
*
Methodology: Use PROC PRINT to generate a dataset with the counts of homicide by
state and crime solved.

Limitations: This methodology does not account for states with missing data,
nor does it attempt to validate data in any way.

Possible Follow-up Steps: More carefully clean the values of the variable
Crime_Solved so that the statistics computed do not include any
possible illegal values, and better handle missing data.
;
proc print
    data=State_Crime_Solved_Desc
    ;
    where
        crime_solved="Yes"
    ;
run;
title;
footnote;
