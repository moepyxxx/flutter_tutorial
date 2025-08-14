import 'dart:convert';

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Pokemon {
  final String name;
  final int id;
  final String imageUrl;

  Pokemon({required this.name, required this.id, required this.imageUrl});

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    return Pokemon(
      name: json['name'],
      id: json['id'],
      imageUrl: json['sprites']['front_default'],
    );
  }
}

class PokemonPage extends StatefulWidget {
  const PokemonPage({super.key});

  @override
  State<PokemonPage> createState() => _PokemonPageState();
}

class _PokemonPageState extends State<PokemonPage> {
  final TextEditingController _controller = TextEditingController();
  Pokemon? _pokemon;
  bool _isLoading = false;
  String? _errorMessage;

  Future<void> _fetchPokemon(String nameOrId) async {
    if (nameOrId.isEmpty) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _pokemon = null;
    });

    final url = 'https://pokeapi.co/api/v2/pokemon/${nameOrId.toLowerCase()}';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _pokemon = Pokemon.fromJson(data);
        });
      } else {
        setState(() {
          _errorMessage = 'ポケモンが見つかりませんでした';
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'エラーが発生しました: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ポケモン図鑑')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'ポケモンの名前 OR ID',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () => _fetchPokemon(_controller.text),
                ),
              ),
              onSubmitted: (value) => _fetchPokemon(value),
            ),
            const SizedBox(height: 20),
            Expanded(child: Center(child: _buildResultView())),
          ],
        ),
      ),
    );
  }

  Widget _buildResultView() {
    if (_isLoading) {
      return const CircularProgressIndicator();
    }
    if (_errorMessage != null) {
      return Text(_errorMessage!, style: const TextStyle(color: Colors.red));
    }
    if (_pokemon != null) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(_pokemon!.imageUrl, height: 150, fit: BoxFit.contain),
          const SizedBox(height: 20),
          Text('No.${_pokemon!.id} ${_pokemon!.name}'),
        ],
      );
    }
    return const Text('ポケモンを検索してください');
  }
}
