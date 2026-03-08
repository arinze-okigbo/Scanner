/*
 * scanner.l - a lexical analyzer for P-
 *
 * Arinze Okigbo
 *
 * Date: Feb 21 2026
 * Modification History:
 *
 */

%{

#include <stdio.h>
#include "msg.h"

int cLine = 1;
extern int cErrors;
extern char *infile;

%}

%%

[ \t\f\r]+   { /* ignore whitespace */ }

\n           { cLine++; }

"/*"         {
                 /* skip over block comments */
                 char c;
                 char prev;
                 prev = 0;
                 while (1) {
                     c = input();
                     if (c == '\n') cLine++;
                     if (prev == '*' && c == '/') break;
                     if (c == EOF) break;
                     prev = c;
                 }
             }

ARRAY        { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
BEGIN        { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
BOOL         { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
ELIF         { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
ELSE         { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
END          { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
FALSE        { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
FLOAT        { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
FOR          { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
FUNCTION     { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
IF           { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
IN           { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
INT          { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
OF           { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
PROCEDURE    { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
PROGRAM      { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
READ         { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
RECORD       { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
RETURN       { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
THEN         { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
TRUE         { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
WHILE        { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }
WRITE        { fprintf(stderr, message[mnKeywordFound], infile, cLine, yytext); }

[a-zA-Z_][a-zA-Z0-9_]*   { fprintf(stderr, message[mnIdentFound], infile, cLine, yytext); }

[0-9]+\.[0-9]+   { fprintf(stderr, message[mnFloatFound], infile, cLine, yytext); }
[0-9]+\.         { fprintf(stderr, message[mnFloatFound], infile, cLine, yytext); }
[0-9]+           { fprintf(stderr, message[mnIntFound], infile, cLine, yytext); }

\"(\\.|[^\"\\])*\"   { fprintf(stderr, message[mnStringFound], infile, cLine, yytext); }
\"(\\.|[^\"\\])*     { fprintf(stderr, message[mnIllegalString], infile, cLine); cErrors++; }

"&&"   { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
"||"   { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
">="   { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
"<="   { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
"=="   { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
"!="   { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
".."   { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }

"&"    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
"="    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
"!"    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
":"    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
","    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
"."    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
">"    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
"<"    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
"["    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
"]"    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
"("    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
")"    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
"+"    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
"-"    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
"/"    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
"*"    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }
";"    { fprintf(stderr, message[mnOpFound], infile, cLine, yytext); }

.      { fprintf(stderr, message[mnUnknownChar], infile, cLine, (unsigned char)yytext[0]); cErrors++; }

%%
