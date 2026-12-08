data Hw4Sales;
infile datalines dlm = '09'X;
input ID $ TRANS PART_NO QUANTITY;
datalines;
A01	1	101	5
A01	2	102	3
A02	3	101	2
A02	4	789	.
A03	5	103	7
A03	6	102	4
A04	7	103	1
A01	8	103	6
;
run;

proc sort data = Hw4Sales;
by PART_NO;
run;

data Hw4Parts;
infile datalines dlm = '09'X;
input PART_NO PRICE;
datalines;
101	2.5
102	4.0
103	10.0
789	7.5
;
run;

data Hw4Employ;
infile datalines dlm = '09'X;
input ID $ GENDER $ DOB MMDDYY8.;
format DOB MMDDYY8.;
datalines;
A01	M	03/14/85
A02	F	11/02/90
A03	F	07/21/78
A04	M	01/30/95
;
run;

proc sort data = Hw4Employ;
by ID;
run;

/**1A.**/
data NEW_Hw4Sales;
merge Hw4Parts Hw4Sales;
by part_NO;
Total_Hw4Sales = QUANTITY;
keep ID TRANS Total_Hw4Sales;
*PART NO 789 does not have a quantity listed;
run;

proc sort data = NEW_Hw4Sales;
by trans;
run;

proc print data = NEW_Hw4Sales noobs;
sumby trans;
by trans;
run;

/**1B.**/
proc sort data = New_Hw4Sales;
by ID;
run;

data ZM;
merge NEW_Hw4Sales Hw4Employ;
by ID;
run;

proc sort data = ZM;
by ID;
run;

proc print data = ZM;
sumby ID;
by ID;
format DOB MMDDYY8.;
title "Question 1B.";
run;

/**1C.**/
proc sort data = ZM;
by Gender;
run;

proc print data = ZM;
sumby gender;
by gender;
format DOB MMDDYY8.;
title "Question 1C.";
run;