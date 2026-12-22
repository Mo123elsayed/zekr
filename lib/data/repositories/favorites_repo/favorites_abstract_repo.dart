import 'package:dart_either/dart_either.dart';

abstract class FavoritesAbstractRepo {
  Future<List<String>> getFavorites();
  // Future<Map<String,dynamic>>addOrRemoveFavorite();
}
