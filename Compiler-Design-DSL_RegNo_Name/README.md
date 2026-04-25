# Compiler Design DSL

## Description
A simple DSL compiler using Flex, Bison, and C.

## Tools Used
- Flex
- Bison
- C Language

## Steps to Run
cd src
win_bison -d parser.y
win_flex lexer.l
gcc lex.yy.c parser.tab.c ast.c -o compiler
Get-Content ../test/input.txt | .\compiler

## Sample Input
a = 5 + 3;
b = a * 2;

## Output
Assignment parsed
Assignment parsed