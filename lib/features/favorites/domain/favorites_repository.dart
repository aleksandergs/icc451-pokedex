import '../../pokemon/domain/pokemon.dart';

/// Datos del usuario: favoritos
/// Los favoritos viven solo en la base local
abstract class FavoritesRepository {
  Stream<Set<int>> watchFavoriteIds();

  /// Favoritos con los datos del Pokémon, del más reciente al más antiguo
  Stream<List<PokemonSummary>> watchFavorites();

  Future<bool> isFavorite(int pokemonId);

  Future<int> count();

  /// Alterna el favorito de forma idempotente: dos toques rápidos no fallan ni duplican la fila
  Future<void> toggle(int pokemonId);
}
