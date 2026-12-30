CC = gcc 

CFLAGS = -Include \
	 -Imunit \
	 -std=c99 \
	 -Wall \
	 -Wextra \

DFLAGS = -g -ggdb3 -O0 -fsanitize=undefined -fsanitize=alignment 

Build: dpool.c
	mkdir -p build
	$(CC) -c dpool.c $(CFLAGS) -o build/dpool.o
	ar rcs build/ldpool.a build/dpool.o

Release:
	tar -czvf dpool.tar.gz \
		dpool.h

Test: dpool.test.c
	mkdir -p build
	$(CC) $(DFLAGS) munit/munit.c dpool.c dpool.test.c $(CFLAGS) -o build/dpooltest
	./build/dpooltest
	$(CC) $(DFLAGS) munit/munit.c dpool.c dbump.test.c $(CFLAGS) -o build/dbumptest
	./build/dbumptest
