import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import 'screens/rest_screen.dart';
import 'screens/graphql_screen.dart';

void main() async {

  await initHiveForFlutter();

  final HttpLink httpLink = HttpLink(
    'https://countries.trevorblades.com/',
  );

  ValueNotifier<GraphQLClient> client = ValueNotifier(
    GraphQLClient(
      link: httpLink,
      cache: GraphQLCache(store: HiveStore()),
    ),
  );

  runApp(MyApp(client));
}

class MyApp extends StatelessWidget {

  final ValueNotifier<GraphQLClient> client;

  MyApp(this.client);

  @override
  Widget build(BuildContext context) {

    return GraphQLProvider(
      client: client,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "REST vs GraphQL",
        home: HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Caso de Estudio REST vs GraphQL"),
        centerTitle: true,
      ),

      body: Container(

        padding: EdgeInsets.all(20),

        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.blue.shade200,
              Colors.purple.shade200
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Center(

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              Text(
                "Comparación de APIs",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 40),

              Card(
                elevation: 6,
                child: ListTile(
                  leading: Icon(
                    Icons.catching_pokemon,
                    size: 40,
                    color: Colors.red,
                  ),
                  title: Text("Ver Pokémon (REST)"),
                  subtitle: Text("Datos obtenidos desde una API REST"),
                  onTap: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => RestScreen(),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: 20),

              Card(
                elevation: 6,
                child: ListTile(
                  leading: Icon(
                    Icons.public,
                    size: 40,
                    color: Colors.green,
                  ),
                  title: Text("Ver Países (GraphQL)"),
                  subtitle: Text("Consulta usando GraphQL"),
                  onTap: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GraphQLScreen(),
                      ),
                    );
                  },
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}