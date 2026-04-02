%{
#include "parser.tab.h"
#include <stdlib.h>
#include <string.h>
%}

%%
"if"        { return IF; }
"print"     { return PRINT; }

[a-zA-Z]+   { yylval.str = strdup(yytext); return ID; }
[0-9]+      { yylval.num = atoi(yytext); return NUM; }

">="        { return GE; }
"<="        { return LE; }
"=="        { return EQ; }
"!="        { return NE; }
">"         { return GT; }
"<"         { return LT; }

"&&"        { return AND; }
"||"        { return OR; }
"!"         { return NOT; }

"="         { return ASSIGN; }
"+"         { return PLUS; }
"-"         { return MINUS; }
"*"         { return MUL; }
"/"         { return DIV; }
"%"         { return MOD; }

";"         { return SEMICOLON; }
"("         { return '('; }
")"         { return ')'; }

[ \t\n]     ;
%%

int yywrap() { return 1; }