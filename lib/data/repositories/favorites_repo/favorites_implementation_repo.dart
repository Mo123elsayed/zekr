import 'package:dart_either/dart_either.dart';
import 'package:zekr/data/datasources/favorite_local_datasource.dart';
import 'package:zekr/data/repositories/favorites_repo/favorites_abstract_repo.dart';
import 'dart:convert';

class FavoritesImplementationRepo implements FavoritesAbstractRepo {
  final FavoriteLocalDatasource _favoriteLocalDatasource =
      FavoriteLocalDatasource();

  /// this method is used to get the favorites from the list
  /// and return the list of favorites
  /// if the favorites list is empty then it will return an empty list
  /// else it will return the list of favorites from the list
  /// the favorites list is stored in the shared preferences
  ///
  @override
  Future<List<String>> getFavorites() async {
    /// get the favorites from the local datasource
    return _favoriteLocalDatasource.getFavorite();
  }

  // @override
  // Future<Map<String, dynamic>> addOrRemoveFavorite() {
  //   // TODO: implement addOrRemoveFavorite
  //   throw UnimplementedError();
  // }

  @override
  Future<Either> isFavorite(Map<String, dynamic> favoriteData) async {
    try {
      final favoriteKey = jsonEncode(favoriteData);

      /// check if the favorite is already added
      return Right(await _favoriteLocalDatasource.isFavorite(favoriteKey));
    } catch (e) {
      return Left(e.toString());
    }
  }
}
