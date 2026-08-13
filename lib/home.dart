import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int dados = 0;

  String nome = '';
  String imagem = '';
  String status = '';
  String especie = '';
  String tipo = '';
  String genero = '';
  String origem = '';
  String localizacao = '';

  final TextEditingController personagemController =
  TextEditingController();

  Future<void> BuscarDadosApi() async {
    var nomePesquisa = personagemController.text;

    if (nomePesquisa.isEmpty) {
      return;
    }

    var url = Uri.https(
      'rickandmortyapi.com',
      '/api/character/',
      {
        'name': nomePesquisa,
      },
    );

    var response = await http.get(url);

    var dadosApi = jsonDecode(response.body);

    if (response.statusCode != 200) {
      setState(() {
        dados = response.statusCode;
        nome = 'Personagem não encontrado';
      });

      return;
    }

    if (dadosApi['results'].isEmpty) {
      setState(() {
        nome = 'Personagem não encontrado';
      });

      return;
    }

    var personagem = dadosApi['results'][0];

    setState(() {
      dados = response.statusCode;

      nome = personagem['name'];
      imagem = personagem['image'];
      status = personagem['status'];
      especie = personagem['species'];
      tipo = personagem['type'];
      genero = personagem['gender'];
      origem = personagem['origin']['name'];
      localizacao = personagem['location']['name'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rick and Morty API'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            TextField(
              controller: personagemController,

              decoration: InputDecoration(
                hintText: 'Pesquisar personagem',
                prefixIcon: const Icon(Icons.search),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: BuscarDadosApi,
                child: const Text('Buscar personagem'),
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: ListView(
                children: [
                  if (imagem.isNotEmpty)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),

                      child: Image.network(
                        imagem,
                        height: 250,
                        fit: BoxFit.cover,
                      ),
                    ),

                  const SizedBox(height: 16),

                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            nome,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 16),

                          Text('ID: ${nome.isNotEmpty ? 'Encontrado' : '-'}'),

                          Text('Status: $status'),

                          Text('Espécie: $especie'),

                          Text('Tipo: ${tipo.isEmpty ? 'Nenhum' : tipo}'),

                          Text('Gênero: $genero'),

                          Text('Origem: $origem'),

                          Text('Localização: $localizacao'),

                          const SizedBox(height: 16),

                          Text(
                            'Status da API: $dados',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}