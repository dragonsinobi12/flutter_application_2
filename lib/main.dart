import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pokédex',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.red,
      ),
      home: const PokemonListPage(),
    );
  }
}

/* =======================
   Pokémon List Page
======================= */

class PokemonListPage extends StatefulWidget {
  const PokemonListPage({super.key});

  @override
  State<PokemonListPage> createState() => _PokemonListPageState();
}

class _PokemonListPageState extends State<PokemonListPage> {
  List pokemons = [];
  bool isLoading = true;
  bool isGrid = false;

  @override
  void initState() {
    super.initState();
    fetchPokemons();
  }

  Future<void> fetchPokemons() async {
    final response = await http.get(
      Uri.parse("https://pokeapi.co/api/v2/pokemon?limit=50"),
    );
    final data = json.decode(response.body);
    setState(() {
      pokemons = data['results'];
      isLoading = false;
    });
  }

  void openDetail(BuildContext context, String url) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PokemonDetailPage(pokemonUrl: url),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pokédex"),
        actions: [
          IconButton(
            icon: Icon(isGrid ? Icons.list : Icons.grid_view),
            onPressed: () {
              setState(() {
                isGrid = !isGrid;
              });
            },
          )
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : isGrid
              ? GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: pokemons.length,
                  itemBuilder: (context, index) =>
                      pokemonGridItem(context, index),
                )
              : ListView.builder(
                  itemCount: pokemons.length,
                  itemBuilder: (context, index) =>
                      pokemonListItem(context, index),
                ),
    );
  }

  Widget pokemonListItem(BuildContext context, int index) {
    final pokemon = pokemons[index];
    final id = index + 1;
    final imageUrl =
        "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png";

    return ListTile(
      leading: Hero(
        tag: 'pokemon-$id',
        child: Image.network(imageUrl),
      ),
      title: Text(pokemon['name'].toUpperCase()),
      subtitle: Text("#$id"),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () => openDetail(context, pokemon['url']),
    );
  }

  Widget pokemonGridItem(BuildContext context, int index) {
    final pokemon = pokemons[index];
    final id = index + 1;
    final imageUrl =
        "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png";

    return GestureDetector(
      onTap: () => openDetail(context, pokemon['url']),
      child: Card(
        elevation: 3,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: 'pokemon-$id',
              child: Image.network(imageUrl, height: 80),
            ),
            const SizedBox(height: 8),
            Text(
              pokemon['name'].toUpperCase(),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text("#$id"),
          ],
        ),
      ),
    );
  }
}

/* =======================
   Pokémon Detail Page
======================= */

class PokemonDetailPage extends StatefulWidget {
  final String pokemonUrl;

  const PokemonDetailPage({super.key, required this.pokemonUrl});

  @override
  State<PokemonDetailPage> createState() => _PokemonDetailPageState();
}

class _PokemonDetailPageState extends State<PokemonDetailPage> {
  Map<String, dynamic>? pokemonData;
  String description = "";
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchPokemonDetail();
  }

  Future<void> fetchPokemonDetail() async {
    final response = await http.get(Uri.parse(widget.pokemonUrl));
    final data = json.decode(response.body);
    await fetchSpecies(data['species']['url']);

    setState(() {
      pokemonData = data;
      isLoading = false;
    });
  }

  Future<void> fetchSpecies(String url) async {
    final response = await http.get(Uri.parse(url));
    final speciesData = json.decode(response.body);

    final flavor = speciesData['flavor_text_entries'].firstWhere(
      (e) => e['language']['name'] == 'en',
      orElse: () => null,
    );

    if (flavor != null) {
      description = flavor['flavor_text'].replaceAll('\n', ' ');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(pokemonData!['name'].toUpperCase()),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Hero(
                tag: 'pokemon-${pokemonData!['id']}',
                child: Image.network(
                  pokemonData!['sprites']['front_default'],
                  height: 180,
                ),
              ),
            ),
            const SizedBox(height: 16),

            if (description.isNotEmpty) ...[
              const Text(
                "Description",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(description),
              const SizedBox(height: 16),
            ],

            const Text(
              "Types",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Wrap(
              spacing: 8,
              children: pokemonData!['types']
                  .map<Widget>(
                      (t) => Chip(label: Text(t['type']['name'])))
                  .toList(),
            ),

            const SizedBox(height: 16),

            const Text(
              "Abilities",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ...pokemonData!['abilities']
                .map<Widget>((a) => Text("• ${a['ability']['name']}")),

            const SizedBox(height: 16),

            const Text(
              "Stats",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ...pokemonData!['stats'].map<Widget>(
              (s) => Row(
                children: [
                  SizedBox(width: 120, child: Text(s['stat']['name'])),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: s['base_stat'] / 150,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text("${s['base_stat']}"),
                ],
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              "Moves",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Wrap(
              spacing: 6,
              children: pokemonData!['moves']
                  .take(12)
                  .map<Widget>(
                      (m) => Chip(label: Text(m['move']['name'])))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
