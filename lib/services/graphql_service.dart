import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLService {

  GraphQLClient getClient() {

    final HttpLink link = HttpLink(
      'https://countries.trevorblades.com/',
    );

    return GraphQLClient(
      cache: GraphQLCache(),
      link: link,
    );
  }
}