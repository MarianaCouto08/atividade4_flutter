import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo de Filmes',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        primaryColor: const Color(0xFFE50914),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFE50914),
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFE50914),
          ),
        ),
      ),
      home: const FilmCatalogScreen(),
    );
  }
}

class Film {
  String name;
  String authors;
  int year;
  String description;
  String imageUrl;

  Film({required this.name, required this.authors, required this.year, required this.description, required this.imageUrl});
}

class FilmCatalogScreen extends StatefulWidget {
  const FilmCatalogScreen({super.key});

  @override
  State<FilmCatalogScreen> createState() => _FilmCatalogScreenState();
}

class _FilmCatalogScreenState extends State<FilmCatalogScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Film> _films = [
    Film(
      name: 'Minions',
      authors: 'Pierre Coffin, Kyle Balda',
      year: 2015,
      description: 'Seres amarelos milenares, os minions têm uma missão: servir aos maiores vilões. Em depressão desde a morte de seu antigo mestre, eles tentam encontrar um novo chefe. Três voluntários, Kevin, Stuart e Bob vão até uma convenção de vilões nos Estados Unidos e lá se encantam com Scarlet Overkill, que ambiciona ser a primeira mulher a dominar o mundo.',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/en/7/7a/Minions_film_poster.jpg',
    ),
    Film(
      name: 'Hotel Transilvânia',
      authors: 'Genndy Tartakovsky',
      year: 2012,
      description: 'O Hotel Transilvânia é um resort cinco estrelas que serve de refúgio para que os monstros possam descansar do árduo trabalho de perseguir e assustar os humanos. O local é comandado pelo Conde Drácula, que resolve convidar os amigos para comemorar, ao longo de um fim de semana, o 118º aniversário de sua filha Mavis. Ele só não espera a chegada de um humano sem noção chamado Jonathan, que aparece no local justo quando o hotel está repleto de convidados e, ainda por cima, se apaixona por Mavis.',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/pt/c/c9/Hotel_Transylvania_poster.jpg',
    ),
    Film(
      name: 'Tá Chovendo Hambúrguer',
      authors: 'Phil Lord, Christopher Miller',
      year: 2009,
      description: 'Flint Lockwood, um inventor atrapalhado que cria uma máquina capaz de transformar água em comida para salvar sua cidade decadente. A invenção funciona, mas o uso excessivo causa "tempestades de comida" perigosas, forçando Flint e seus amigos a pararem a máquina para salvar o mundo',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/pt/2/28/T%C3%A1_Chovendo_Hamb%C3%BArguer_-_Poster.jpg',
    ),
    Film(
      name: 'Barbie',
      authors: 'Greta Gerwig',
      year: 2023,
      description: 'Após ser expulsa da Barbieland por ser uma boneca de aparência menos do que perfeita, Barbie parte para o mundo humano em busca da verdadeira felicidade.',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/en/9/9f/Barbie_2023_film_poster.jpg',
    ),
    Film(
      name: 'Toy Story',
      authors: 'John Lasseter',
      year: 1995,
      description: 'O aniversário do garoto Andy está chegando e seus brinquedos ficam nervosos, temendo que ele ganhe novos brinquedos que possam substituí-los. Liderados pelo caubói Woody, o brinquedo predileto de Andy, eles recebem Buzz Lightyear, o boneco de um patrulheiro espacial, que logo passa a receber mais atenção do garoto. Com ciúmes, Woody tenta ensiná-lo uma lição, mas Buzz cai pela janela. É o início da aventura do caubói, que precisa resgatar Buzz para limpar sua barra com os outros brinquedos.',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/en/1/13/Toy_Story.jpg',
    ),
  ];

  Color _backgroundColor = Colors.black;
  final List<Color> _colors = [Colors.black, Colors.grey.shade900, Colors.grey.shade800];
  int _colorIndex = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addFilm() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _films.add(Film(
        name: text,
        authors: 'Desconhecido',
        year: 0,
        description: 'Sem descrição',
        imageUrl: 'https://via.placeholder.com/72x100.png?text=Sem+imagem',
      ));
      _controller.clear();
    });
  }

  void _removeFilm(int index) {
    setState(() {
      _films.removeAt(index);
    });
  }

  void _changeBackgroundColor() {
    setState(() {
      _colorIndex = (_colorIndex + 1) % _colors.length;
      _backgroundColor = _colors[_colorIndex];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Filmes'),
        actions: [
          IconButton(
            tooltip: 'Mudar cor de fundo',
            icon: const Icon(Icons.color_lens),
            onPressed: _changeBackgroundColor,
          ),
        ],
      ),
      body: Container(
        color: _backgroundColor,
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Nome do filme',
                      labelStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.grey.shade900,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
                    ),
                    onSubmitted: (_) => _addFilm(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addFilm,
                  child: const Text('Adicionar'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _films.isEmpty
                  ? const Center(child: Text('Nenhum filme cadastrado.', style: TextStyle(color: Colors.white70)))
                  : ListView.builder(
                      itemCount: _films.length,
                      itemBuilder: (context, index) {
                        final film = _films[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6.0),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                    
                            context,
                                MaterialPageRoute(
                                  builder: (context) => FilmDetailScreen(film: film),
                                ),
                              );
                            },
                            child: Card(
                              color: Colors.grey.shade900,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8.0),
                                      child: Image.network(
                                        film.imageUrl,
                                        width: 72,
                                        height: 100,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            width: 72,
                                            height: 100,
                                            color: Colors.grey.shade700,
                                            child: const Icon(Icons.movie, size: 40, color: Colors.white54),
                                          );
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(film.name, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                                          const SizedBox(height: 6),
                                          Text('${film.authors} • ${film.year == 0 ? '' : film.year}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete, color: Colors.white),
                                      onPressed: () => _removeFilm(index),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class FilmDetailScreen extends StatelessWidget {
  final Film film;
  const FilmDetailScreen({super.key, required this.film});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(film.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image.network(
                film.imageUrl,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: double.infinity,
                    height: 200,
                    color: Colors.grey.shade700,
                    child: const Icon(Icons.movie, size: 60, color: Colors.white54),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Text(film.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Autores: ${film.authors}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 6),
            Text('Ano: ${film.year == 0 ? 'Desconhecido' : film.year}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 12),
            Text(film.description, style: const TextStyle(fontSize: 14)),
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Voltar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
