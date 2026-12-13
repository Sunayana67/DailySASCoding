/*
The task: you have data values in a text file. These values represent Gender (M or F),
Age, Height, and Weight. Each data value is separated from the next by one or more
blanks. You want to produce two reports: one showing the frequencies for Gender (how
many Ms and Fs); the other showing the average age, height, and weight for all the
subjects.
*/
/*
Data used: Mydata.txt
*/
*Code:;

data demographic;
	input Gender $ Age Height Weight;
	datalines;
M 50 68 155
 F 23 60 101
 M 65 72 220
 F 35 65 133
 M 15 71 166
;
run;

title "Gender Frequencies";

proc freq data=demographic;
	tables Gender;
run;

title "Summary Statistics";

proc means data=demographic;
	var Age Height Weight;
run;
