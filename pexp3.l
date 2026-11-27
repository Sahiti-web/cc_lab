%{
#include<stdio.h>
int count=0;
%}

%%
[aA][a-zA-Z]* {count++;}
.|\n {ECHO;}
%%

int main(){
    printf("enter: ");
    yylex();

    printf("freq of words starting with A is :%d\n",count);
    return 0;
}
    int yywrap(){
        return 1;
    }

