/* Adapted from STAT6250-01_w18-team-1_project1_data_analysis_by_CL.sas.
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


title1
'Research Question: What is the distribution of the homicides in regards to the age of perpetrators?'
;

title2
'Rationale: It would help in understanding if juveniles or adults are more likely to be homicide perpetrators.'
;

footnote1
'Based on the above output, 50% of US homicide perpetrators from 1980 to 2014 are aged 23 or younger.'
;

footnote2
'Further analysis to look for shifts in typical perpetrator age over time bins may be necessary, since ideologies can change drastically over a 34 year period.'
;

*
Methodology: Use PROC UNIVARIATE and PROC MEANS to examine the  distribution of
age of perpetrator.

Limitations: This methodology does not account for observations with missing
age values. Observations with missing age may be tied to "cold cases" that were
not solved.

Possible Follow-up Steps: Carefully examine age distribution by case outcome
(i.e. whether or not the case was solved).
;
proc univariate
    data=homicide_analytic_file
    ;
    var
        perpetrator_age
    ;
    histogram;
run;

proc means
    data=homicide_analytic_file
    mean median min q1 q3 max
    ;
    var
        perpetrator_age
    ;
run;
title;
footnote;



title1
'Research Question: Which agency has the highest rate for solving homicide cases? Which has the lowest?'
;

title2
'Rationale: This would help determine whether certain agencies have particularly high number of unsolved cases and could benefit from additional training.'
;

footnote1
'Based on the above output, Abbeville and many other agencies have a 100% success rate in solving homicide cases. Harrison Town seems to have the lowest at 3.7%.'
;

footnote2
'However, the denominator varies wildly by agency, so some with only a few homicides may appear to have higher success rates (i.e. Abernathy only has 1 homicide which was solved, resulting in 100% success rate).'
;

footnote3
"In addition, more analysis is needed at a higher level of granularity."
;

*
Methodology: Calculate ratio of solved to total cases per agency and
sort data by ascending and descending order to see highest/lowest rates.

Limitations: This methodology does not account for agencies with few
instances of homicide cases, and the level of granularity is too fine
resulting in too many levels left to examine.

Possible Follow-up Steps: Examine homicide rates at the State level and
compare ratios of solved crimes, omitting areas with few counts of
homicide.
;
proc print
    data=homicide_freq_asc (obs=5)
    ;
    where
        crime_solved="Yes"
    ;
run;
proc print
    data=homicide_freq_desc (obs=5)
    ;
    where
        crime_solved="Yes"
    ;
run;
title;
footnote;



title1
'Research Question: Which weapons used and types of homicide are most prevalent in each state?'
;

title2
'Rationale: For different motives, this should identify weapons that are most easily accessible and might benefit the public by implementing heavier regulations on weapon control.'
;

footnote1
"Based on the above output, handguns have the highest prevalence in homicides in the US. Handguns were the weapon of choice for nearly half (45%) of the homicides committed across all States. Murder or manslaughter appears to be the most common type of homicide (about 99% of all homicides)."
;

footnote2
'The majority of both types of homicide (manslaughter by negligence and murder or manslaughter) involve guns (guns, firearms, handguns, rifles, and shotguns).'
;

footnote3
'Broken out by State, the majority of homicides per State involve guns (gun, firearm, handgun, rifle, or shotgun) or knives.'
;
*
Methodology: Use PROC FREQ to get frequency of weapon use, cross-tabulation
between weapon and crime type, and cross-tabulation between State and
weapon used.

Limitations: The prevalence of homicide is subjective to State populations.

Follow-up Steps: A possible follow-up to this approach is to match States to
other areas with similar demographics under gun-control regulations to
determine if regulations can impact homicide levels. Another follow-up
to this approach is to group suburban and urban areas and examine
differences in types of weapons used in homicide cases.
;
proc freq
    data=homicide_analytic_file
    ;
    table
        weapon
        crime_type
        / list
    ;
run;

proc freq
    data=homicide_analytic_file
    ;
    table
        weapon*crime_type
        / nocol norow nocum
    ;
run;

proc freq
    data=homicide_analytic_file
    ;
    table
        state*weapon
        / nocol norow nocum
    ;
run;
title;
footnote;
