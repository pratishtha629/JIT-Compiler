%{
#include <stdio.h>
#include <stdlib.h>
#include "jit.h"

void yyerror(const char *s);
int yylex();
%}

%union {
    int num;
    char* str;
}

%token <num> NUM
%token <str> ID
%token IF PRINT
%token ASSIGN PLUS MINUS MUL DIV MOD
%token GT LT GE LE EQ NE
%token AND OR NOT
%token SEMICOLON

%type <num> expr

%left OR
%left AND
%left EQ NE
%left GT LT GE LE
%left PLUS MINUS
%left MUL DIV MOD
%right NOT

%%

program:
    program stmt
    | stmt
    ;

stmt:
    ID ASSIGN expr SEMICOLON {
        execute($1, $3);
    }
  | PRINT '(' expr ')' SEMICOLON {
        printf("Output: %d\n", $3);
    }
  | IF '(' expr ')' stmt {
        if ($3) {
            // already executed
        }
    }
  ;

expr:
    expr PLUS expr   { $$ = $1 + $3; }
  | expr MINUS expr  { $$ = $1 - $3; }
  | expr MUL expr    { $$ = $1 * $3; }
  | expr DIV expr    { $$ = $1 / $3; }
  | expr MOD expr    { $$ = $1 % $3; }

  | expr GT expr     { $$ = $1 > $3; }
  | expr LT expr     { $$ = $1 < $3; }
  | expr GE expr     { $$ = $1 >= $3; }
  | expr LE expr     { $$ = $1 <= $3; }
  | expr EQ expr     { $$ = $1 == $3; }
  | expr NE expr     { $$ = $1 != $3; }

  | expr AND expr    { $$ = $1 && $3; }
  | expr OR expr     { $$ = $1 || $3; }
  | NOT expr         { $$ = !$2; }

  | '(' expr ')'     { $$ = $2; }
  | NUM              { $$ = $1; }
  | ID               { $$ = getVar($1); }
  ;

%%

void yyerror(const char *s) {
    printf("Syntax Error: %s\n", s);
}