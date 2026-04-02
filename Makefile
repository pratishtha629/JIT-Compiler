all:
	bison -d parser.y
	flex lexer.l
	gcc lex.yy.c parser.tab.c jit.c -o swiftjit

run:
	./swiftjit < input.txt