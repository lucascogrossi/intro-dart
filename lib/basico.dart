import 'dart:io';

/*
1 ) Faça um algoritmo que receba os valores A, B, C e imprima na tela se a soma de
    A + B é menor que C
*/
bool ex1(int A, int B, int C) {
  return A + B < C ? true : false;
}

/*
2) Faça um algoritmo para receber um número qualquer e informar na tela se é
   par ou ímpar
*/
String ex2(int A) {
  return A % 2 == 0 ? 'Par' : 'Impar';
}

/*
3) Faça um algoritmo que leia dois valores inteiros A e B se os valores forem iguais
deverá se somar os dois, caso contrário multiplique A por B. Ao final de
qualquer um dos cálculos deve-se atribuir o resultado para uma variável C e
mostrar seu conteúdo na tela.
*/
int ex3(int A, int B) {
  int C;
  A == B ? C = A + B : C = A * B;
  return C;
}

/*
4) Escreva um algoritmo que receba três valores inteiros e diferentes e mostre-os
em ordem decrescente
*/
void ex4(int A, int B, int C) {
  var list = [A, B, C];
  print('Original: $list');

  // Bubble sort
  for (int j = 0; j < list.length - 1; j++) {
    for (int i = 1; i < list.length; i++) {
      if (list[i - 1] < list[i]) {
        // Swap
        int tmp = list[i - 1];
        list[i - 1] = list[i];
        list[i] = tmp;
      }
    }
  }

  print('Decrescente: $list');
}

/*
5) Desenvolver um algoritmo que efetue a soma de todos os números ímpares
que são múltiplos de três e que se encontram no conjunto dos números de 1
até 500.
*/
int ex5() {
  int soma = 0;
  for (int i = 1; i <= 500; i++) {
    if (i % 2 != 0 && i % 3 == 0) {
      soma += i;
    }
  }
  return soma;
}

/*
6) Escrever um algoritmo que gera e escreve os números ímpares entre 100 e 200
*/
void ex6() {
  for (int i = 100; i <= 200; i++) {
    if (i % 2 != 0) {
      print('$i');
    }
  }
}

/*
7) Escrever um algoritmo que receba um valor para uma variável N de 1 a 10 e
calcule a tabuada de N. Mostre a tabuada na forma: 0 x N = 0, 1 x N = 1N, 2 x N
= 2N, ..., 10 x N = 10N
*/
void ex7(int N) {
  for (int i = 0; i <= 10; i++) {
    print('$i x $N = ${i * N}');
  }
}

/*
8) Escreva um algoritmo que receba um valor inicial A e imprima a sequência de
valores do cálculo de A! e o seu resultado. Ex: 5! = 5 X 4 X 3 X 2 X 1 = 120
*/

void ex8(int A) {
  int fact = 1, i = 0;
  while (A > i) {
    fact = fact * (A - i);
    i++;
  }

  // https://stackoverflow.com/questions/14073217/print-without-a-newline-in-dart
  stdout.write('$A! = ');
  for (int i = A; i > 0; i--) {
    i > 1 ? stdout.write('$i X ') : stdout.write('$i');
  }
  print(' = $fact');
}
