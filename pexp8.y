%{
#include<stdio.h>
#include<stdlib.h>
int yylex();
int yyerror(char *s);
%}

%token NUM

%%
S   : E   {printf("result: %d\n",$1);};
E   : NUM {$$ = $1;}
    |E E '+' {$$ = $1 + $2;}
    |E E '*' {$$ = $1 * $2;}
    ;
%%

int yyerror(char *s){
    printf("invalid expression");
    exit(0);
}
int main(){
    printf("enter : ");
    yyparse();
    return 0;
}


