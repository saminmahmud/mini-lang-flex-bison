%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

#define MAX_VARS 100

typedef struct {
    char* name;
    double value;
} variable;

variable vars[MAX_VARS];
int var_count = 0;

int exec_stack[100];
int top = -1;

typedef struct {
    int parent_exec;
    int if_result;
} if_frame;

if_frame if_stack[100];
int if_top = -1;

void push(int val) {
    exec_stack[++top] = val;
}

void pop() {
    if(top >= 0) top--;
}

int current_execute() {
    if(top < 0) return 1;
    return exec_stack[top];
}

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
  | 
  ;

statement:
    ID '=' expr {
        if(current_execute())
            set_var($1, $3);
    }

  | PRINT '(' expr ')' {
        if(current_execute()) {
            double value = $3;
            if (fabs(value - (int)value) < 1e-9)
                printf("%d\n", (int)value);
            else
                printf("%f\n", value);
        }
    }

  | PRINT '(' STRING ')' {
        if(current_execute()) {
            int len = strlen($3);
            if(len >= 2) {
                $3[len-1] = '\0';
                printf("%s\n", $3 + 1);
            }
        }
        free($3);
    }

  | if_stmt
  ;

if_stmt:
    IF condition ':' 
    {
        int parent = current_execute();

        if_top++;
        if_stack[if_top].parent_exec = parent;
        if_stack[if_top].if_result = (parent && $2);

        if(parent && $2)
            push(1);
        else
            push(0);
    }
    block
    {
        pop();
    }
    optional_else
    {
        if_top--;
    }
;

optional_else:
  | ELSE ':' 
    {
        int parent = if_stack[if_top].parent_exec;
        int result = if_stack[if_top].if_result;

        if(parent && !result)
            push(1);
        else
            push(0);
    }
    block
    {
        pop();
    }
;

block:
    '{' statements '}'
  ;

condition:
    expr GT expr { $$ = $1 > $3; }
  | expr LT expr { $$ = $1 < $3; }
  | expr GE expr { $$ = $1 >= $3; }
  | expr LE expr { $$ = $1 <= $3; }
  | expr EQ expr { $$ = $1 == $3; }
  | expr NE expr { $$ = $1 != $3; }
  | '(' condition ')' { $$ = $2; }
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