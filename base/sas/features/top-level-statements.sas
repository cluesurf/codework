/* Top-level SAS macro statements execute directly without main() */
%let total = %eval(6 * 7);
%put &=total;
/* Outputs: TOTAL=42 */
