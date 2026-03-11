import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLScreen extends StatelessWidget {
  final String query = """
  {
    countries {
      code
      name
    }
  }
  """;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Países GraphQL")),

      body: Query(
        options: QueryOptions(document: gql(query)),

        builder: (result, {fetchMore, refetch}) {
          if (result.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (result.hasException) {
            return Center(child: Text(result.exception.toString()));
          }

          List countries = result.data!['countries'];

          return ListView.builder(
            itemCount: countries.length,
            itemBuilder: (context, index) {
              final c = countries[index];

              return Card(
                margin: EdgeInsets.all(10),
                elevation: 4,
                child: ListTile(
                  leading: Image.network(
                    "https://flagcdn.com/w40/${c['code'].toLowerCase()}.png",
                    width: 40,
                  ),
                  title: Text(
                    c['name'],
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("Código: ${c['code']}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
