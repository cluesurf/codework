module code;

struct MatmulSummary
{
	double trace;
	double sum;
	double corner0;
	double corner_mid;
	double corner_last;
}

fn void matmul(usz n, double* a, double* b, double* c)
{
	for (usz i = 0; i < n; i++)
	{
		double* c_row = c + i * n;
		double* a_row = a + i * n;
		for (usz k = 0; k < n; k++)
		{
			double aik = a_row[k];
			double* b_row = b + k * n;
			for (usz j = 0; j < n; j++)
			{
				c_row[j] += aik * b_row[j];
			}
		}
	}
}

fn double clean_zero(double v)
{
	return v == 0.0 ? 0.0 : v;
}

fn MatmulSummary summarize_matrix(usz n, double* c)
{
	usz count = n * n;
	double trace = 0.0;
	for (usz i = 0; i < n; i++)
	{
		trace += c[i * n + i];
	}
	double sum = 0.0;
	for (usz i = 0; i < count; i++)
	{
		sum += c[i];
	}
	usz mid = n / 2;
	return {
		clean_zero(trace),
		clean_zero(sum),
		clean_zero(c[0]),
		clean_zero(c[mid * n + mid]),
		clean_zero(c[count - 1])
	};
}
