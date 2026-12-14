forward
global type n_codework from nonvisualobject
end type
end forward

global type n_codework from nonvisualobject
end type
global n_codework n_codework

forward prototypes
public subroutine of_multiply_matrices (long al_n, double ad_a[], double ad_b[], ref double ad_trace, ref double ad_sum, ref double ad_c00, ref double ad_cmid, ref double ad_cnn)
end prototypes

public subroutine of_multiply_matrices (long al_n, double ad_a[], double ad_b[], ref double ad_trace, ref double ad_sum, ref double ad_c00, ref double ad_cmid, ref double ad_cnn);
double ld_c[]
long ll_total, ll_i, ll_j, ll_k, ll_row_i, ll_row_k, ll_mid
double ld_aik

ll_total = al_n * al_n
ld_c[ll_total] = 0.0
FOR ll_i = 1 TO ll_total
	ld_c[ll_i] = 0.0
NEXT

FOR ll_i = 0 TO al_n - 1
	ll_row_i = ll_i * al_n
	FOR ll_k = 0 TO al_n - 1
		ld_aik = ad_a[ll_row_i + ll_k + 1]
		ll_row_k = ll_k * al_n
		FOR ll_j = 0 TO al_n - 1
			ld_c[ll_row_i + ll_j + 1] += ld_aik * ad_b[ll_row_k + ll_j + 1]
		NEXT
	NEXT
NEXT

ad_trace = 0.0
ad_sum = 0.0
FOR ll_i = 0 TO al_n - 1
	ad_trace += ld_c[ll_i * al_n + ll_i + 1]
	ll_row_i = ll_i * al_n
	FOR ll_j = 0 TO al_n - 1
		ad_sum += ld_c[ll_row_i + ll_j + 1]
	NEXT
NEXT

ll_mid = al_n / 2
ad_c00 = ld_c[1]
ad_cmid = ld_c[ll_mid * al_n + ll_mid + 1]
ad_cnn = ld_c[ll_total]
end subroutine

on n_codework.create
call super::create
end on

on n_codework.destroy
call super::destroy
end on
