/*
The Task: Reading data stored in csv file and txt file with missing data; using informats and formats
*/
* Data Used: List.csv
             list.txt;


data financial_CSV;
	infile datalines dsd;
	input Subj   : $3. 
	      Name   : $20. 
	      DOB    : mmddyy10. 
          Salary : dollar8.;
	format DOB date9. Salary dollar8.;
	datalines;
"001","Christopher Mullens",11/12/1955,"$45,200"
"002","Michelle Kwo",9/12/1955,"$78,123"
"003","Roger W. McDonald",1/1/1960,"$107,200"
;
run;

title "Reading data stored in CSV file using informats and formats";
proc print data=financial_CSV;
run;



data financial_text; 
 input Subj   : $3. 
       Name   & $20. 
       DOB    : mmddyy10. 
       Salary : dollar8.; 
 format DOB date9. Salary dollar8.;
 datalines;
001 Christopher Mullens  11/12/1955 $45,200
002 Michelle Kwo  9/12/1955 $78,123
003 Roger W. McDonald     1/1/1960 $107,200
;
run;

title "Reading data stored in text file with missing value using informats and formats";
proc print data=financial_text;
run;
