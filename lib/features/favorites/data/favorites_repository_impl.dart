import 'dart:async';

import 'package:drift/drift.dart';

import '../../../core/database/database.dart';
import '../../../core/database/tables.dart';
import '../../pokemon/data/pokemon_local_datasource.dart';
import '../../pokemon/domain/pokemon.dart';
import '../domain/favorites_repository.dart';

/// Favoritos sobre la base local (SQLite).
/// La tabla `favorite` es datos del usuario: no se sincroniza con PokeAPI y la
/// restauración de integridad del catálogo no la toca
class FavoritesRepositoryImpl implements FavoritesRepository {
  FavoritesRepositoryImpl({required this.database, required this.local});

  final AppDatabase database;

  /// Se reutiliza para mapear una fila de `pokemon` a la entidad de dominio y no
  /// duplicar el mapeador en dos funcionalidades
  final PokemonLocalDataSource local;

  @override
  Stream<Set<int>> watchFavoriteIds() async* {
    yield await _ids();
    await for (final int _ in database.changes) {
      yield await _ids();
    }
  }

  @override
  Stream<List<PokemonSummary>> watchFavorites() async* {
    yield await _favorites();
    await for (final int _ in database.changes) {
      yield await _favorites();
    }
  }

  @override
  Future<bool> isFavorite(int pokemonId) async {
    final QueryRow row = await database
        .customSelect(
          'SELECT COUNT(*) AS c FROM favorite WHERE pokemon_id = ?',
          variables: <Variable<Object>>[Variable<int>(pokemonId)],
          readsFrom: <ResultSetImplementation<HasResultSet, dynamic>>{
            database.favorite,
          },
        )
        .getSingle();
    return row.read<int>('c') > 0;
  }

  @override
  Future<int> count() async {
    final QueryRow row = await database
        .customSelect(
          'SELECT COUNT(*) AS c FROM favorite',
          readsFrom: <ResultSetImplementation<HasResultSet, dynamic>>{
            database.favorite,
          },
        )
        .getSingle();
    return row.read<int>('c');
  }

  @override
  Future<void> toggle(int pokemonId) async {
    if (await isFavorite(pokemonId)) {
      await (database.delete(
        database.favorite,
      )..where((Favorite f) => f.pokemonId.equals(pokemonId))).go();
    } else {
      await database
          .into(database.favorite)
          .insert(
            FavoriteCompanion(
              pokemonId: Value<int>(pokemonId),
              createdAt: Value<int>(DateTime.now().millisecondsSinceEpoch),
            ),

            /// La clave primaria es el propio Pokémon, así que un doble toque rápido es idempotente
            mode: InsertMode.insertOrIgnore,
          );
    }

    /// Un único evento: el corazón del catálogo, la pantalla de favoritos y el
    /// detalle se actualizan a la vez
    database.notifyChanged();
  }

  Future<Set<int>> _ids() async {
    final List<QueryRow> rows = await database
        .customSelect(
          'SELECT pokemon_id FROM favorite',
          readsFrom: <ResultSetImplementation<HasResultSet, dynamic>>{
            database.favorite,
          },
        )
        .get();
    return rows.map((QueryRow row) => row.read<int>('pokemon_id')).toSet();
  }

  Future<List<PokemonSummary>> _favorites() async {
    final List<QueryRow> rows = await database
        .customSelect(
          'SELECT p.*, 1 AS is_favorite FROM pokemon p '
          'JOIN favorite f ON f.pokemon_id = p.id '
          'ORDER BY f.created_at DESC, p.pokedex_number ASC',
          readsFrom: <ResultSetImplementation<HasResultSet, dynamic>>{
            database.pokemon,
            database.favorite,
          },
        )
        .get();
    return rows.map(local.summaryFromRow).toList(growable: false);
  }
}
