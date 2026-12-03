library;

/// total de Pokemons (para calcular el numero de paginas)
const String kCatalogCountQuery = r'''
query CatalogCount {
  pokemon_aggregate(where: {is_default: {_eq: true}}) {
    aggregate { count }
  }
}
''';

/// Indice del catalogo: lo mínimo para listar, filtrar y ordenar en la base local
const String kCatalogIndexQuery = r'''
query CatalogIndex($limit: Int!, $offset: Int!) {
  pokemon(
    limit: $limit
    offset: $offset
    where: {is_default: {_eq: true}}
    order_by: {id: asc}
  ) {
    id
    name
    height
    weight
    pokemon_species_id
    pokemontypes(order_by: {slot: asc}) {
      slot
      type { id name }
    }
    pokemonabilities(order_by: {slot: asc}) {
      is_hidden
      slot
      ability {
        name
        abilitynames(where: {language_id: {_in: [7, 9]}}) {
          name
          language_id
        }
      }
    }
    pokemonstats {
      base_stat
      stat { name }
    }
    pokemonspecy {
      id
      generation_id
      is_legendary
      is_mythical
      evolution_chain_id
      generation { name }
      pokemonspeciesnames(where: {language_id: {_in: [7, 9]}}) {
        name
        language_id
      }
    }
  }
}
''';

/// Detalle: identidad, estadisticas, habilidades, especie y variantes
const String kDetailQuery = r'''
query PokemonDetail($id: Int!, $speciesId: Int!) {
  pokemon(where: {id: {_eq: $id}}) {
    id
    name
    height
    weight
    base_experience
    pokemon_species_id
    pokemontypes(order_by: {slot: asc}) {
      slot
      type { id name }
    }
    pokemonstats {
      base_stat
      stat { name }
    }
    pokemonabilities(order_by: {slot: asc}) {
      is_hidden
      slot
      ability {
        name
        abilitynames(where: {language_id: {_in: [7, 9]}}) {
          name
          language_id
        }
        abilityeffecttexts(where: {language_id: {_eq: 9}}, limit: 1) {
          short_effect
        }
      }
    }
    pokemonspecy {
      id
      name
      generation_id
      is_legendary
      is_mythical
      evolution_chain_id
      evolves_from_species_id
      generation { name }
      pokemonhabitat { name }
      pokemonspeciesflavortexts(where: {language_id: {_in: [7, 9]}}) {
        flavor_text
        language_id
      }
      pokemonegggroups { egggroup { name } }
      pokemonspeciesnames(where: {language_id: {_in: [7, 9]}}) {
        name
        genus
        language_id
      }
    }
  }
  variants: pokemon(
    where: {pokemon_species_id: {_eq: $speciesId}}
    order_by: {id: asc}
  ) {
    id
    name
    is_default
    pokemontypes(order_by: {slot: asc}) {
      slot
      type { id name }
    }
  }
}
''';

/// Último *version group* con movimientos registrados
const String kLatestVersionGroupQuery = r'''
query LatestVersionGroup($id: Int!) {
  pokemonmove(
    where: {pokemon_id: {_eq: $id}}
    order_by: {version_group_id: desc}
    limit: 1
  ) {
    version_group_id
    versiongroup { name }
  }
}
''';

/// Movimientos del *version group* seleccionado
const String kMovesQuery = r'''
query PokemonMoves($id: Int!, $versionGroupId: Int!, $limit: Int!) {
  pokemonmove(
    where: {pokemon_id: {_eq: $id}, version_group_id: {_eq: $versionGroupId}}
    order_by: {level: asc}
    limit: $limit
  ) {
    level
    movelearnmethod { name }
    move {
      id
      name
      power
      pp
      accuracy
      type { name }
    }
  }
}
''';

/// Linea evolutiva completa
const String kEvolutionQuery = r'''
query EvolutionChain($chainId: Int!) {
  pokemonspecies(
    where: {evolution_chain_id: {_eq: $chainId}}
    order_by: {order: asc}
  ) {
    id
    name
    evolves_from_species_id
    pokemons(where: {is_default: {_eq: true}}, limit: 1) {
      id
      name
      pokemontypes(order_by: {slot: asc}) {
        slot
        type { id name }
      }
    }
    pokemonspeciesnames(where: {language_id: {_in: [7, 9]}}) {
      name
      language_id
    }
    pokemonevolutions(where: {is_default: {_eq: true}}, limit: 1) {
      min_level
      min_happiness
      time_of_day
      needs_overworld_rain
      turn_upside_down
      known_move_id
      location { name }
      evolutiontrigger { name }
      item { name }
    }
  }
}
''';

/// Tabla completa de eficacia entre tipos
const String kTypeEfficacyQuery = r'''
query TypeEfficacy {
  typeefficacy(limit: 500) {
    damage_type_id
    target_type_id
    damage_factor
    type { name }
    TypeByTargetTypeId { name }
  }
}
''';

/// Comprobacion de salud del servicio
const String kHealthQuery = r'''
query HealthCheck {
  __typename
}
''';

/// Restauracion: trae los Pokémon indicados con la forma del catalogo
const String kPokemonByIdsQuery = r'''
query PokemonByIds($ids: [Int!]!) {
  pokemon(where: {id: {_in: $ids}}, order_by: {id: asc}) {
    id
    name
    height
    weight
    base_experience
    pokemon_species_id
    pokemontypes(order_by: {slot: asc}) {
      slot
      type { id name }
    }
    pokemonabilities(order_by: {slot: asc}) {
      is_hidden
      slot
      ability {
        name
        abilitynames(where: {language_id: {_in: [7, 9]}}) {
          name
          language_id
        }
      }
    }
    pokemonstats {
      base_stat
      stat { name }
    }
    pokemonspecy {
      id
      generation_id
      is_legendary
      is_mythical
      evolution_chain_id
      evolves_from_species_id
      generation { name }
      pokemonspeciesnames(where: {language_id: {_in: [7, 9]}}) {
        name
        language_id
      }
    }
  }
}
''';
