import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

class RestService {

  Future<List<Pokemon>> fetchPokemon() async {

    final response = await http.get(
      Uri.parse('https://pokeapi.co/api/v2/pokemon?limit=20'),
    );

    if(response.statusCode == 200){

      final data = jsonDecode(response.body);

      List list = data['results'];

      return list.map((p) => Pokemon.fromJson(p)).toList();

    }else{
      throw Exception("Error cargando pokemon");
    }
  }
}