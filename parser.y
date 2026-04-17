%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_VARS 100

typedef struct {
    char* name;
    double value;
} variable;

variable vars[MAX_VARS];
int var_count = 0;

double get_var(char* name) {
    for(int i = 0; i < var_count; i++) {
        if(strcmp(vars[i].name, name) == 0)
            return vars[i].value;
    }
    return 0;
}

void set_var(char* name, double value) {
    for(int i = 0; i < var_count; i++) {
        if(strcmp(vars[i].name, name) == 0) {
            vars[i].value = value;
            return;
        }
    }
    vars[var_count].name = strdup(name);
    vars[var_count].value = value;
    var_count++;
}

void yyerror(const char *s);
int yylex();

int execute = 1;
%}

%union {
    double num;
    char* id;
}

%token <num> NUMBER
%token <id> ID
%token <id> STRING
%token PRINT IF ELSE
%token GT LT GE LE EQ NE

%left '+' '-'
%left '*' '/'
%left GT LT GE LE EQ NE

%type <num> expr condition

%%

program:
    statements
    ;

statements:
    statements statement
  | statement
  ;

statement:
    ID '=' expr {
        if(execute) set_var($1, $3);
    }
  | PRINT '(' expr ')' {
        double value = $3;

        if (value == (int)value)
            printf("%d\n", (int)value);
        else
            printf("%f\n", value);
    }
  | PRINT '(' STRING ')' {
        if(execute) {
            // remove quotes before printing
            int len = strlen($3);
            if(len >= 2) {
                $3[len-1] = '\0';
                printf("%s\n", $3 + 1);
            }
        }
    }
  | IF condition ':' {
        int prev = execute;
        execute = execute && $2;
    } block ELSE ':' {
        int prev = execute;
        execute = (!execute && prev);
    } block {
        execute = 1;
    }
  ;

block:
    '{' statements '}'
  | statement
  ;

condition:
    expr GT expr { $$ = $1 > $3; }
  | expr LT expr { $$ = $1 < $3; }
  | expr GE expr { $$ = $1 >= $3; }
  | expr LE expr { $$ = $1 <= $3; }
  | expr EQ expr { $$ = $1 == $3; }
  | expr NE expr { $$ = $1 != $3; }
  ;

expr:
    expr '+' expr { $$ = $1 + $3; }
  | expr '-' expr { $$ = $1 - $3; }
  | expr '*' expr { $$ = $1 * $3; }
  | expr '/' expr { $$ = $1 / $3; }
  | '(' expr ')' { $$ = $2; }
  | NUMBER { $$ = $1; }
  | ID { $$ = get_var($1); }
  ;

%%

void yyerror(const char *s) {
    printf("Error: %s\n", s);
}

int main() {
    printf("MiniPy Running...\n");
    yyparse();
    return 0;
}