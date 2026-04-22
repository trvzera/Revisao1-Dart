abstract class ItemColecao {
  int id;
  String titulo;
  String _autor = '';

  ItemColecao(this.id, this.titulo);

  String get autor => _autor;

  set autor(String autor) {
    if (autor.length < 3 || autor == "") {
      throw ArgumentError("Nome inválido");
    }
    _autor = autor;
  }

  Map<String, dynamic> toJson();
}

class Livro extends ItemColecao {
  int paginas;
  Livro(this.paginas, int id, String titulo) : super(id, titulo);

  @override
  Map<String, dynamic> toJson() {
    return {'id': id, 'titulo': titulo, 'autor': autor, 'paginas': paginas};
  }
}
