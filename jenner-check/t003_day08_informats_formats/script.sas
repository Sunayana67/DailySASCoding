/*
The Task: Read data stored in txt file using informats and formats
*/
* Data Used: bank.txt;

data financial;
	input @1 Subj $3. 
          @4 DOB mmddyy10. 
          @14 Gender $1. 
          @15 Balance 7.;
	datalines;
00110/21/1955M   1145
00211/18/2001F  18722
00305/07/1944M 123.45
00407/25/1945F -12345
;
run;

title "Reading data using informats";

proc print data=financial;
run;

title "Reading data using informats and displaying using formats";

proc print data=financial;
	format DOB mmddyy10. 
           Balance dollar11.2;
run;
