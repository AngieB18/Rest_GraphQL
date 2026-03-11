import 'package:flutter/material.dart';
import '../services/rest_service.dart';
import '../models/pokemon.dart';

class RestScreen extends StatefulWidget {
  @override
  State<RestScreen> createState() => _RestScreenState();
}

class _RestScreenState extends State<RestScreen> {

  final RestService service = RestService();
  late Future<List<Pokemon>> pokemon;

  @override
  void initState() {
    super.initState();
    pokemon = service.fetchPokemon();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Pokémon REST"),
      ),

      body: FutureBuilder<List<Pokemon>>(
        future: pokemon,
        builder: (context, snapshot){

          if(snapshot.connectionState == ConnectionState.waiting){
            return Center(child: CircularProgressIndicator());
          }

          if(snapshot.hasError){
            return Center(child: Text("Error cargando Pokémon"));
          }

          final list = snapshot.data!;

          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index){

              final p = list[index];

              return Card(
                margin: EdgeInsets.all(10),
                elevation: 5,
                child: ListTile(
                  leading: Image.network(
                    "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/${index+1}.png",
                    width: 50,
                  ),
                  title: Text(
                    p.name.toUpperCase(),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text("Pokémon #${index+1}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}