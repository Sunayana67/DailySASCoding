/* The task: Create a test data set (Revenue) and attempt to create the cumulative sum */

data revenue; 
input Day : $3. 
Revenue : dollar6.; 
Total + Revenue; 
format Revenue Total dollar8.; 
datalines; 
 Mon $1,000 
 Tue $1,500 
 Wed . 
 Thu $2,000 
 Fri $3,000 
;
run;

title 'Using a sum statement to create a cumulative total';

proc print data= revenue;
run;



/* The task: Create counters using SUM statements.*/

data counter; 
input x; 
if missing(x) then MissCounter + 1; 
datalines; 
 2 
 . 
 7 
 . 
;
run;

title 'Using a sum statement to create a counter';

proc print data= counter;
run;



/* The task: Compute the total amount of money you will have if you start with $100 
and invest it at a 3.75% interest rate for 3 years.*/
data compound; 
Interest = .0375; 
Total = 100; 
do Year = 1 to 3; 
 Total + Interest*Total; 
 output; 
end; 
format Total dollar10.2; 
run;

title 'Total amount every year';

proc print data= compound;
run;



/*The task: Generate a table of the integers from 1 to 10, along with their squares and square
 roots using iterative DO loop.*/
data table; 
do n = 1 to 10; 
 Square = n*n; 
 SquareRoot = sqrt(n); 
 output; 
end; 
run; 

title "Table of Squares and Square Roots"; 

proc print data=table noobs; 
run;



/*The task: Demonstrate nesting of Do loops. */

data easyway; 
do Group = 'Placebo','Active'; 
do Subj = 1 to 5; 
 input Score @; 
 output; 
end; 
end; 
datalines; 
 250 222 230 210 199 
 166 183 123 129 234 
 ;
run;

title 'Nesting of Loops';

proc print data= easyway;
run;
