%{
#include <stdio.h>
#include <string.h>
#include "tokens.h"

int linea = 1;

void guardarToken(const char* tipo, const char* valor);
%}

%%

"if"        { guardarToken("PALABRA_CLAVE", yytext); }
"else"      { guardarToken("PALABRA_CLAVE", yytext); }
"while"     { guardarToken("PALABRA_CLAVE", yytext); }
"for"       { guardarToken("PALABRA_CLAVE", yytext); }
"int"       { guardarToken("PALABRA_CLAVE", yytext); }
"float"     { guardarToken("PALABRA_CLAVE", yytext); }
"char"      { guardarToken("PALABRA_CLAVE", yytext); }
"return"    { guardarToken("PALABRA_CLAVE", yytext); }

[0-9]+                          { guardarToken("NUMERO_DECIMAL", yytext); }
0[xX][0-9A-Fa-f]+               { guardarToken("NUMERO_HEX", yytext); }
[0-9]+"."[0-9]+                 { guardarToken("NUMERO_REAL", yytext); }

\"([^"\\]|\\.)*\"               { guardarToken("CADENA", yytext); }
[a-zA-Z_][a-zA-Z0-9_]*          { guardarToken("IDENTIFICADOR", yytext); }

"=="        { guardarToken("IGUALDAD", yytext); }
"!="        { guardarToken("DISTINTO", yytext); }
"<="        { guardarToken("MENOR_IGUAL", yytext); }
">="        { guardarToken("MAYOR_IGUAL", yytext); }
"="         { guardarToken("ASIGNACION", yytext); }
"<"         { guardarToken("MENOR", yytext); }
">"         { guardarToken("MAYOR", yytext); }

"+"         { guardarToken("MAS", yytext); }
"-"         { guardarToken("MENOS", yytext); }
"*"         { guardarToken("MULT", yytext); }
"/"         { guardarToken("DIV", yytext); }

";"         { guardarToken("PUNTO_Y_COMA", yytext); }
","         { guardarToken("COMA", yytext); }
"("         { guardarToken("PAREN_IZQ", yytext); }
")"         { guardarToken("PAREN_DER", yytext); }
"{"         { guardarToken("LLAVE_IZQ", yytext); }
"}"         { guardarToken("LLAVE_DER", yytext); }

[ \t\r]+    ;    /* ignora espacios */
\n          { linea++; }

.           { guardarToken("ERROR", yytext); }

%%

void guardarToken(const char* tipo, const char* valor) {
    Token t;
    strcpy(t.tipo, tipo);
    strcpy(t.valor, valor);
    t.linea = linea;
    printf("[LINEA %d] %-15s %s\n", t.linea, t.tipo, t.valor);
}

int yywrap() { return 1; }
