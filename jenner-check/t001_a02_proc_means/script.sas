/* From assignment-02/program-02.sas (problems 1-3).
   PROC MEANS summaries over the built-in SASHELP demo tables —
   runs as written, no external data needed. */

/* problem 1 */
proc means data=sashelp.cars mean std maxdec=0;
var msrp;
class type;
run;

/* problem 2 */
proc means data=sashelp.heart mean maxdec=0 n nmiss;
var cholesterol;
class sex;
run;

/* problem 3 */
proc means data=sashelp.heart mean min max maxdec=0 nonobs;
WHERE (chol_status='Borderline') or (chol_status='High');
var cholesterol;
class chol_status;
run;
