%{
#include "parser.tab.h"
#include <stdlib.h>
#include <string.h>
%}

%%

[0-9]+\.[0-9]+      { yylval.num = atof(yytext); return NUMBER; }
[0-9]+              { yylval.num = atof(yytext); return NUMBER; }

\"[^\"]*\"          { yylval.id = strdup(yytext); return STRING; }

"print"             { return PRINT; }
"if"                { return IF; }
"else"              { return ELSE; }

[a-zA-Z_][a-zA-Z0-9_]*  { yylval.id = strdup(yytext); return ID; }

"=="                { return EQ; }
"!="                { return NE; }
">="                { return GE; }
"<="                { return LE; }
">"                 { return GT; }
"<"                 { return LT; }

"+"                 { return '+'; }
"-"                 { return '-'; }
"*"                 { return '*'; }
"/"                 { return '/'; }
"="                 { return '='; }
":"                 { return ':'; }
"("                 { return '('; }
")"                 { return ')'; }
"{"                 { return '{'; }
"}"                 { return '}'; }

[ \t\r\n]+          ;
"#".*               ;

.                   { return yytext[0]; }

%%

int yywrap(void) {
    return 1;
}