%{
#include <stdio.h>
#include <stdlib.h>

void yyerror(const char *s);
int yylex();
%}

%union {
    int num;
}

%token NUMBER ID PLUS MUL ASSIGN SEMI

%%

program:
    program stmt
    | stmt
    ;

stmt:
    ID ASSIGN expr SEMI   { printf("Assignment parsed\n"); }
    ;

expr:
    expr PLUS term
    | term
    ;

term:
    term MUL factor
    | factor
    ;

factor:
    NUMBER
    | ID
    ;

%%

void yyerror(const char *s) {
    printf("Error: %s\n", s);
}

int main() {
    yyparse();
    return 0;
}