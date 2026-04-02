#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "jit.h"

#define MAX 100

typedef struct {
    char name[20];
    int value;
    int count;
} Var;

Var table[MAX];
int count = 0;

// Get variable value
int getVar(char* name) {
    for(int i=0;i<count;i++){
        if(strcmp(table[i].name, name)==0){
            return table[i].value;
        }
    }
    return 0;
}

// Set variable value
void setVar(char* name, int value) {
    for(int i=0;i<count;i++){
        if(strcmp(table[i].name, name)==0){
            table[i].value = value;
            table[i].count++;
            return;
        }
    }

    strcpy(table[count].name, name);
    table[count].value = value;
    table[count].count = 1;
    count++;
}

// Execute with JIT
void execute(char* var, int value) {
    setVar(var, value);

    int freq = 0;

    for(int i=0;i<count;i++){
        if(strcmp(table[i].name, var)==0){
            freq = table[i].count;
        }
    }

    if(freq > 2) {
        printf("🔥 JIT Optimized: %s = %d\n", var, value);
    } else {
        printf("Interpreting: %s = %d\n", var, value);
    }
}

// Print symbol table
void printTable() {
    printf("\n--- Symbol Table ---\n");
    for(int i=0;i<count;i++){
        printf("%s = %d (used %d times)\n",
               table[i].name,
               table[i].value,
               table[i].count);
    }
}

// Bison parser
int yyparse();
extern FILE *yyin;

// 🔥 UPDATED MAIN (Keyboard Batch Mode)
int main() {
    printf("🚀 Swift JIT Compiler (Keyboard Batch Mode)\n");
    printf("Enter your program (Press Ctrl+D to execute):\n\n");

    FILE *temp = fopen("temp.txt", "w+");
    char line[256];

    // Take full input first
    while (fgets(line, sizeof(line), stdin)) {
        fputs(line, temp);
    }

    rewind(temp);
    yyin = temp;

    printf("\n--- Executing Program ---\n\n");

    yyparse();

    printTable();

    fclose(temp);
    return 0;
}