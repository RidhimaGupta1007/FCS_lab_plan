#!/bin/bash
# Practical 1: GCC compiler and makefile
gcc --version
sudo apt update
sudo apt install build-essential
gcc --version

# --- Compile and run hello.c ---
cat > hello.c <<'EOF'
#include <stdio.h>
void main() {
    printf("Hello");
}
EOF
gcc -E hello.c -o hello.i
gcc -S hello.i -o hello.s
gcc -c hello.s -o hello.o
gcc hello.o -o hello
./hello

# --- Automating the execution using makefile ---
cat > main.c <<'EOF'
#include <stdio.h>
#include "calc.h"
void main()
{
    int a, b, c;
    printf("Welcome to main\n");
    a = add(3,4);
    printf("sum is %d\n", a);
    b = sub(3,2);
    printf("sub is %d\n", b);
    c = mul(3,2);
    printf("mul is %d\n", c);
}
EOF
cat > add.c <<'EOF'
#include <stdio.h>
#include "calc.h"
int add(int a, int b)
{
    return a+b;
}
EOF
cat > sub.c <<'EOF'
#include <stdio.h>
#include "calc.h"
int sub(int a, int b)
{
    return a-b;
}
EOF
cat > mul.c <<'EOF'
#include <stdio.h>
#include "calc.h"
int mul(int a, int b)
{
    return a*b;
}
EOF
cat > calc.h <<'EOF'
int add(int,int);
int sub(int,int);
int mul(int,int);
EOF
cat > makefile <<'EOF'
test.exe: main.o add.o sub.o mul.o
	gcc -o test.exe main.o add.o sub.o mul.o
main.o: main.c calc.h
	gcc -c main.c
add.o: add.c calc.h
	gcc -c add.c
sub.o: sub.c calc.h
	gcc -c sub.c
mul.o: mul.c calc.h
	gcc -c mul.c
clean:
	rm -f *.o *.exe
EOF
make
./test.exe
make clean
