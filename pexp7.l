%{
#include<stdio.h> 

%}

%%
.*com$ { printf("ends with com ");}
.* {printf("not end with com ");}
%%

int main(){
    printf("enter: ");
    yylex();
    return 0;
}

int yywrap(){
    return 1;
}