%{
#include "parser.tab.h"
#include <stdlib.h>
%}

%%
[0-9]+      { yylval.num = atoi(yytext); return NUMBER; }
[a-zA-Z]+   { return ID; }
"+"         { return PLUS; }
"*"         { return MUL; }
"="         { return ASSIGN; }
";"         { return SEMI; }
[ \t\n]     ;
.           ;
%%

int yywrap() {
    return 1;
}