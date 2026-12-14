% Single-quoted character literals evaluate to their numeric Unicode scalar code points
variable letter = 'A';
variable omega = 'Ω';

vmessage("letter = %d (%s)", letter, typeof(letter));
vmessage("omega  = %d (%s)", omega, typeof(omega));
