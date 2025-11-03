#define _TIMESPEC_DEFINED 1
#include <stdio.h>
#include <stdlib.h>

extern FILE* yyin;
int yylex();

int main(int argc, char* argv[]) {
    if (argc < 2) {
        printf("Uso: %s <archivo.m0>\n", argv[0]);
        return 1;
    }

    yyin = fopen(argv[1], "r");
    if (!yyin) {
        perror("No se pudo abrir el archivo");
        return 1;
    }

    printf("=== ANALIZADOR LÉXICO MINI-0 ===\n\n");
    yylex();
    fclose(yyin);
    printf("\n=== ANÁLISIS FINALIZADO ===\n");
    return 0;
}
