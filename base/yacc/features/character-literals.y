%{
#include <wchar.h>
static unsigned int scalar_a(void) { return (unsigned int)L'A'; }
static unsigned int scalar_omega(void) { return (unsigned int)L'\u03A9'; }
%}
%%
letter : 'A' { $$ = scalar_a(); }
       | 'O' { $$ = scalar_omega(); }
       ;
%%
