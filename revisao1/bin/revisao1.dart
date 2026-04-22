import 'package:revisao1/revisao1.dart';
import 'dart:io';
import 'dart:convert';

void salvar(List<ItemColecao> item) {
  final arquivo = File('../biblioteca.json');
  List<Map<String, dynamic>> listaParaSalvar =
      item.map((dados) => dados.toJson()).toList();
  arquivo.writeAsStringSync(jsonEncode(listaParaSalvar));
}

void main() {
  List<ItemColecao> biblioteca = [];

  while (true) {
    print('=== BIBLIOTECA ===');
    print('-------------------------------------');
    print(
      'Insira os dados do livro',
    );
    stdout.write('ID do Novo Livro: ');
    int id = int.parse(stdin.readLineSync()!);
    stdout.write('Nome do Novo Livro: ');
    String nome = stdin.readLineSync()!;
    stdout.write('Nome do Autor do Novo Livro: ');
    String autor = stdin.readLineSync()!;
    stdout.write('Número de páginas do Novo Livro: ');
    int paginas = int.parse(stdin.readLineSync()!);
    if (paginas > 500) {
      print("Este é um livro denso!");
    }
    biblioteca.add(Livro(
      paginas,
      id,
      nome,
    ));
    print('✅ Conta de $nome criada com sucesso!');
    salvar(biblioteca);
  }
}
