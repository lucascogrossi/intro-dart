import 'package:basico/basico.dart' as basico;

// Ex10 desafio
enum Pessoa {
  ana("Ana", 19),
  bob("Bob", 18),
  caio("Caio", 17),
  daenerys("Daenerys", 16);

  final String nome;
  final int idade;

  const Pessoa(this.nome, this.idade);
}

void main(List<String> arguments) {
  // LISTA DE EXERCÍCIOS 1
  int A = 1, B = 2, C = 3;
  print(basico.ex1(A, B, C));
  print(basico.ex2(A));
  print(basico.ex3(A, B));
  basico.ex4(A, B, C);
  print(basico.ex5());
  basico.ex6();
  basico.ex7(2);
  basico.ex8(5);

  // LISTA DE EXERCÍCIOS 2

  // Ex1
  List<String> frutas = ["tomate", "banana", "maçã", "uva", "ameixa"];
  print("$frutas");

  // Ex2
  print("$frutas[2]");

  // Ex3
  frutas.add("abacaxi");
  print("$frutas");
  frutas.remove("maçã");
  print("$frutas");

  // Ex4
  for (int i = 0; i < frutas.length; i++) {
    print(frutas[i].toUpperCase());
  }

  // Ex5
  for (var f in frutas) {
    print(f.toLowerCase());
  }

  // Ex6
  List<String> frutasComA = frutas.where((f) => f.startsWith("a")).toList();
  print("$frutasComA");

  // Ex7
  Map<String, double> precosFrutas = {
    "banana": 1.0,
    "bananao": 2.0,
    "bananinha": 3.0,
    "banane": 4.0,
    "bananannnanann": 5.0,
  };
  print("$precosFrutas");

  // Ex8
  for (var entry in precosFrutas.entries) {
    print("${entry.key} = ${entry.value}");
  }

  // Ex9
  var numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  var pares = numeros.where((n) => n % 2 == 0).toList();
  print("$pares");

  // Ex10 desafio
  print("Maiores de idade:");
  for (var p in Pessoa.values) {
    if (p.idade >= 18) {
      print(p.nome);
    }
  }
}
