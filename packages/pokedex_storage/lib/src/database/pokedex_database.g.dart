// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokedex_database.dart';

// ignore_for_file: type=lint
class $ListEntriesTable extends ListEntries
    with TableInfo<$ListEntriesTable, ListEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pokemonIdMeta = const VerificationMeta(
    'pokemonId',
  );
  @override
  late final GeneratedColumn<int> pokemonId = GeneratedColumn<int>(
    'pokemon_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [position, pokemonId, name, imageUrl];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'list_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ListEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('pokemon_id')) {
      context.handle(
        _pokemonIdMeta,
        pokemonId.isAcceptableOrUnknown(data['pokemon_id']!, _pokemonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pokemonIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_imageUrlMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {position};
  @override
  ListEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ListEntryRow(
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      pokemonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pokemon_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      )!,
    );
  }

  @override
  $ListEntriesTable createAlias(String alias) {
    return $ListEntriesTable(attachedDatabase, alias);
  }
}

class ListEntryRow extends DataClass implements Insertable<ListEntryRow> {
  final int position;
  final int pokemonId;
  final String name;
  final String imageUrl;
  const ListEntryRow({
    required this.position,
    required this.pokemonId,
    required this.name,
    required this.imageUrl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['position'] = Variable<int>(position);
    map['pokemon_id'] = Variable<int>(pokemonId);
    map['name'] = Variable<String>(name);
    map['image_url'] = Variable<String>(imageUrl);
    return map;
  }

  ListEntriesCompanion toCompanion(bool nullToAbsent) {
    return ListEntriesCompanion(
      position: Value(position),
      pokemonId: Value(pokemonId),
      name: Value(name),
      imageUrl: Value(imageUrl),
    );
  }

  factory ListEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ListEntryRow(
      position: serializer.fromJson<int>(json['position']),
      pokemonId: serializer.fromJson<int>(json['pokemonId']),
      name: serializer.fromJson<String>(json['name']),
      imageUrl: serializer.fromJson<String>(json['imageUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'position': serializer.toJson<int>(position),
      'pokemonId': serializer.toJson<int>(pokemonId),
      'name': serializer.toJson<String>(name),
      'imageUrl': serializer.toJson<String>(imageUrl),
    };
  }

  ListEntryRow copyWith({
    int? position,
    int? pokemonId,
    String? name,
    String? imageUrl,
  }) => ListEntryRow(
    position: position ?? this.position,
    pokemonId: pokemonId ?? this.pokemonId,
    name: name ?? this.name,
    imageUrl: imageUrl ?? this.imageUrl,
  );
  ListEntryRow copyWithCompanion(ListEntriesCompanion data) {
    return ListEntryRow(
      position: data.position.present ? data.position.value : this.position,
      pokemonId: data.pokemonId.present ? data.pokemonId.value : this.pokemonId,
      name: data.name.present ? data.name.value : this.name,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ListEntryRow(')
          ..write('position: $position, ')
          ..write('pokemonId: $pokemonId, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(position, pokemonId, name, imageUrl);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListEntryRow &&
          other.position == this.position &&
          other.pokemonId == this.pokemonId &&
          other.name == this.name &&
          other.imageUrl == this.imageUrl);
}

class ListEntriesCompanion extends UpdateCompanion<ListEntryRow> {
  final Value<int> position;
  final Value<int> pokemonId;
  final Value<String> name;
  final Value<String> imageUrl;
  const ListEntriesCompanion({
    this.position = const Value.absent(),
    this.pokemonId = const Value.absent(),
    this.name = const Value.absent(),
    this.imageUrl = const Value.absent(),
  });
  ListEntriesCompanion.insert({
    this.position = const Value.absent(),
    required int pokemonId,
    required String name,
    required String imageUrl,
  }) : pokemonId = Value(pokemonId),
       name = Value(name),
       imageUrl = Value(imageUrl);
  static Insertable<ListEntryRow> custom({
    Expression<int>? position,
    Expression<int>? pokemonId,
    Expression<String>? name,
    Expression<String>? imageUrl,
  }) {
    return RawValuesInsertable({
      if (position != null) 'position': position,
      if (pokemonId != null) 'pokemon_id': pokemonId,
      if (name != null) 'name': name,
      if (imageUrl != null) 'image_url': imageUrl,
    });
  }

  ListEntriesCompanion copyWith({
    Value<int>? position,
    Value<int>? pokemonId,
    Value<String>? name,
    Value<String>? imageUrl,
  }) {
    return ListEntriesCompanion(
      position: position ?? this.position,
      pokemonId: pokemonId ?? this.pokemonId,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (pokemonId.present) {
      map['pokemon_id'] = Variable<int>(pokemonId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListEntriesCompanion(')
          ..write('position: $position, ')
          ..write('pokemonId: $pokemonId, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl')
          ..write(')'))
        .toString();
  }
}

class $ListPagesTable extends ListPages
    with TableInfo<$ListPagesTable, ListPageRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListPagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pageOffsetMeta = const VerificationMeta(
    'pageOffset',
  );
  @override
  late final GeneratedColumn<int> pageOffset = GeneratedColumn<int>(
    'page_offset',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pageLimitMeta = const VerificationMeta(
    'pageLimit',
  );
  @override
  late final GeneratedColumn<int> pageLimit = GeneratedColumn<int>(
    'page_limit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hasMoreMeta = const VerificationMeta(
    'hasMore',
  );
  @override
  late final GeneratedColumn<bool> hasMore = GeneratedColumn<bool>(
    'has_more',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_more" IN (0, 1))',
    ),
  );
  static const VerificationMeta _fetchedAtMeta = const VerificationMeta(
    'fetchedAt',
  );
  @override
  late final GeneratedColumn<DateTime> fetchedAt = GeneratedColumn<DateTime>(
    'fetched_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    pageOffset,
    pageLimit,
    hasMore,
    fetchedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'list_pages';
  @override
  VerificationContext validateIntegrity(
    Insertable<ListPageRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('page_offset')) {
      context.handle(
        _pageOffsetMeta,
        pageOffset.isAcceptableOrUnknown(data['page_offset']!, _pageOffsetMeta),
      );
    } else if (isInserting) {
      context.missing(_pageOffsetMeta);
    }
    if (data.containsKey('page_limit')) {
      context.handle(
        _pageLimitMeta,
        pageLimit.isAcceptableOrUnknown(data['page_limit']!, _pageLimitMeta),
      );
    } else if (isInserting) {
      context.missing(_pageLimitMeta);
    }
    if (data.containsKey('has_more')) {
      context.handle(
        _hasMoreMeta,
        hasMore.isAcceptableOrUnknown(data['has_more']!, _hasMoreMeta),
      );
    } else if (isInserting) {
      context.missing(_hasMoreMeta);
    }
    if (data.containsKey('fetched_at')) {
      context.handle(
        _fetchedAtMeta,
        fetchedAt.isAcceptableOrUnknown(data['fetched_at']!, _fetchedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_fetchedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {pageOffset, pageLimit};
  @override
  ListPageRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ListPageRow(
      pageOffset: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}page_offset'],
      )!,
      pageLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}page_limit'],
      )!,
      hasMore: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_more'],
      )!,
      fetchedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fetched_at'],
      )!,
    );
  }

  @override
  $ListPagesTable createAlias(String alias) {
    return $ListPagesTable(attachedDatabase, alias);
  }
}

class ListPageRow extends DataClass implements Insertable<ListPageRow> {
  final int pageOffset;
  final int pageLimit;
  final bool hasMore;
  final DateTime fetchedAt;
  const ListPageRow({
    required this.pageOffset,
    required this.pageLimit,
    required this.hasMore,
    required this.fetchedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['page_offset'] = Variable<int>(pageOffset);
    map['page_limit'] = Variable<int>(pageLimit);
    map['has_more'] = Variable<bool>(hasMore);
    map['fetched_at'] = Variable<DateTime>(fetchedAt);
    return map;
  }

  ListPagesCompanion toCompanion(bool nullToAbsent) {
    return ListPagesCompanion(
      pageOffset: Value(pageOffset),
      pageLimit: Value(pageLimit),
      hasMore: Value(hasMore),
      fetchedAt: Value(fetchedAt),
    );
  }

  factory ListPageRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ListPageRow(
      pageOffset: serializer.fromJson<int>(json['pageOffset']),
      pageLimit: serializer.fromJson<int>(json['pageLimit']),
      hasMore: serializer.fromJson<bool>(json['hasMore']),
      fetchedAt: serializer.fromJson<DateTime>(json['fetchedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'pageOffset': serializer.toJson<int>(pageOffset),
      'pageLimit': serializer.toJson<int>(pageLimit),
      'hasMore': serializer.toJson<bool>(hasMore),
      'fetchedAt': serializer.toJson<DateTime>(fetchedAt),
    };
  }

  ListPageRow copyWith({
    int? pageOffset,
    int? pageLimit,
    bool? hasMore,
    DateTime? fetchedAt,
  }) => ListPageRow(
    pageOffset: pageOffset ?? this.pageOffset,
    pageLimit: pageLimit ?? this.pageLimit,
    hasMore: hasMore ?? this.hasMore,
    fetchedAt: fetchedAt ?? this.fetchedAt,
  );
  ListPageRow copyWithCompanion(ListPagesCompanion data) {
    return ListPageRow(
      pageOffset: data.pageOffset.present
          ? data.pageOffset.value
          : this.pageOffset,
      pageLimit: data.pageLimit.present ? data.pageLimit.value : this.pageLimit,
      hasMore: data.hasMore.present ? data.hasMore.value : this.hasMore,
      fetchedAt: data.fetchedAt.present ? data.fetchedAt.value : this.fetchedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ListPageRow(')
          ..write('pageOffset: $pageOffset, ')
          ..write('pageLimit: $pageLimit, ')
          ..write('hasMore: $hasMore, ')
          ..write('fetchedAt: $fetchedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(pageOffset, pageLimit, hasMore, fetchedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListPageRow &&
          other.pageOffset == this.pageOffset &&
          other.pageLimit == this.pageLimit &&
          other.hasMore == this.hasMore &&
          other.fetchedAt == this.fetchedAt);
}

class ListPagesCompanion extends UpdateCompanion<ListPageRow> {
  final Value<int> pageOffset;
  final Value<int> pageLimit;
  final Value<bool> hasMore;
  final Value<DateTime> fetchedAt;
  final Value<int> rowid;
  const ListPagesCompanion({
    this.pageOffset = const Value.absent(),
    this.pageLimit = const Value.absent(),
    this.hasMore = const Value.absent(),
    this.fetchedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ListPagesCompanion.insert({
    required int pageOffset,
    required int pageLimit,
    required bool hasMore,
    required DateTime fetchedAt,
    this.rowid = const Value.absent(),
  }) : pageOffset = Value(pageOffset),
       pageLimit = Value(pageLimit),
       hasMore = Value(hasMore),
       fetchedAt = Value(fetchedAt);
  static Insertable<ListPageRow> custom({
    Expression<int>? pageOffset,
    Expression<int>? pageLimit,
    Expression<bool>? hasMore,
    Expression<DateTime>? fetchedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (pageOffset != null) 'page_offset': pageOffset,
      if (pageLimit != null) 'page_limit': pageLimit,
      if (hasMore != null) 'has_more': hasMore,
      if (fetchedAt != null) 'fetched_at': fetchedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ListPagesCompanion copyWith({
    Value<int>? pageOffset,
    Value<int>? pageLimit,
    Value<bool>? hasMore,
    Value<DateTime>? fetchedAt,
    Value<int>? rowid,
  }) {
    return ListPagesCompanion(
      pageOffset: pageOffset ?? this.pageOffset,
      pageLimit: pageLimit ?? this.pageLimit,
      hasMore: hasMore ?? this.hasMore,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pageOffset.present) {
      map['page_offset'] = Variable<int>(pageOffset.value);
    }
    if (pageLimit.present) {
      map['page_limit'] = Variable<int>(pageLimit.value);
    }
    if (hasMore.present) {
      map['has_more'] = Variable<bool>(hasMore.value);
    }
    if (fetchedAt.present) {
      map['fetched_at'] = Variable<DateTime>(fetchedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListPagesCompanion(')
          ..write('pageOffset: $pageOffset, ')
          ..write('pageLimit: $pageLimit, ')
          ..write('hasMore: $hasMore, ')
          ..write('fetchedAt: $fetchedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PokemonDetailsTable extends PokemonDetails
    with TableInfo<$PokemonDetailsTable, PokemonDetailRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PokemonDetailsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _artworkUrlMeta = const VerificationMeta(
    'artworkUrl',
  );
  @override
  late final GeneratedColumn<String> artworkUrl = GeneratedColumn<String>(
    'artwork_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightInMetersMeta = const VerificationMeta(
    'heightInMeters',
  );
  @override
  late final GeneratedColumn<double> heightInMeters = GeneratedColumn<double>(
    'height_in_meters',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightInKilogramsMeta = const VerificationMeta(
    'weightInKilograms',
  );
  @override
  late final GeneratedColumn<double> weightInKilograms =
      GeneratedColumn<double>(
        'weight_in_kilograms',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _baseExperienceMeta = const VerificationMeta(
    'baseExperience',
  );
  @override
  late final GeneratedColumn<int> baseExperience = GeneratedColumn<int>(
    'base_experience',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> types =
      GeneratedColumn<String>(
        'types',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($PokemonDetailsTable.$convertertypes);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, int>, String> stats =
      GeneratedColumn<String>(
        'stats',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Map<String, int>>($PokemonDetailsTable.$converterstats);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, bool>, String>
  abilities = GeneratedColumn<String>(
    'abilities',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<Map<String, bool>>($PokemonDetailsTable.$converterabilities);
  static const VerificationMeta _fetchedAtMeta = const VerificationMeta(
    'fetchedAt',
  );
  @override
  late final GeneratedColumn<DateTime> fetchedAt = GeneratedColumn<DateTime>(
    'fetched_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    imageUrl,
    artworkUrl,
    heightInMeters,
    weightInKilograms,
    baseExperience,
    types,
    stats,
    abilities,
    fetchedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pokemon_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<PokemonDetailRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_imageUrlMeta);
    }
    if (data.containsKey('artwork_url')) {
      context.handle(
        _artworkUrlMeta,
        artworkUrl.isAcceptableOrUnknown(data['artwork_url']!, _artworkUrlMeta),
      );
    }
    if (data.containsKey('height_in_meters')) {
      context.handle(
        _heightInMetersMeta,
        heightInMeters.isAcceptableOrUnknown(
          data['height_in_meters']!,
          _heightInMetersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_heightInMetersMeta);
    }
    if (data.containsKey('weight_in_kilograms')) {
      context.handle(
        _weightInKilogramsMeta,
        weightInKilograms.isAcceptableOrUnknown(
          data['weight_in_kilograms']!,
          _weightInKilogramsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_weightInKilogramsMeta);
    }
    if (data.containsKey('base_experience')) {
      context.handle(
        _baseExperienceMeta,
        baseExperience.isAcceptableOrUnknown(
          data['base_experience']!,
          _baseExperienceMeta,
        ),
      );
    }
    if (data.containsKey('fetched_at')) {
      context.handle(
        _fetchedAtMeta,
        fetchedAt.isAcceptableOrUnknown(data['fetched_at']!, _fetchedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_fetchedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PokemonDetailRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PokemonDetailRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      )!,
      artworkUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artwork_url'],
      ),
      heightInMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_in_meters'],
      )!,
      weightInKilograms: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_in_kilograms'],
      )!,
      baseExperience: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_experience'],
      ),
      types: $PokemonDetailsTable.$convertertypes.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}types'],
        )!,
      ),
      stats: $PokemonDetailsTable.$converterstats.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}stats'],
        )!,
      ),
      abilities: $PokemonDetailsTable.$converterabilities.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}abilities'],
        )!,
      ),
      fetchedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fetched_at'],
      )!,
    );
  }

  @override
  $PokemonDetailsTable createAlias(String alias) {
    return $PokemonDetailsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $convertertypes =
      const JsonConverter<List<String>>(decodeStringList);
  static TypeConverter<Map<String, int>, String> $converterstats =
      const JsonConverter<Map<String, int>>(decodeIntMap);
  static TypeConverter<Map<String, bool>, String> $converterabilities =
      const JsonConverter<Map<String, bool>>(decodeBoolMap);
}

class PokemonDetailRow extends DataClass
    implements Insertable<PokemonDetailRow> {
  final int id;
  final String name;
  final String imageUrl;
  final String? artworkUrl;
  final double heightInMeters;
  final double weightInKilograms;
  final int? baseExperience;
  final List<String> types;
  final Map<String, int> stats;
  final Map<String, bool> abilities;
  final DateTime fetchedAt;
  const PokemonDetailRow({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.artworkUrl,
    required this.heightInMeters,
    required this.weightInKilograms,
    this.baseExperience,
    required this.types,
    required this.stats,
    required this.abilities,
    required this.fetchedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['image_url'] = Variable<String>(imageUrl);
    if (!nullToAbsent || artworkUrl != null) {
      map['artwork_url'] = Variable<String>(artworkUrl);
    }
    map['height_in_meters'] = Variable<double>(heightInMeters);
    map['weight_in_kilograms'] = Variable<double>(weightInKilograms);
    if (!nullToAbsent || baseExperience != null) {
      map['base_experience'] = Variable<int>(baseExperience);
    }
    {
      map['types'] = Variable<String>(
        $PokemonDetailsTable.$convertertypes.toSql(types),
      );
    }
    {
      map['stats'] = Variable<String>(
        $PokemonDetailsTable.$converterstats.toSql(stats),
      );
    }
    {
      map['abilities'] = Variable<String>(
        $PokemonDetailsTable.$converterabilities.toSql(abilities),
      );
    }
    map['fetched_at'] = Variable<DateTime>(fetchedAt);
    return map;
  }

  PokemonDetailsCompanion toCompanion(bool nullToAbsent) {
    return PokemonDetailsCompanion(
      id: Value(id),
      name: Value(name),
      imageUrl: Value(imageUrl),
      artworkUrl: artworkUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(artworkUrl),
      heightInMeters: Value(heightInMeters),
      weightInKilograms: Value(weightInKilograms),
      baseExperience: baseExperience == null && nullToAbsent
          ? const Value.absent()
          : Value(baseExperience),
      types: Value(types),
      stats: Value(stats),
      abilities: Value(abilities),
      fetchedAt: Value(fetchedAt),
    );
  }

  factory PokemonDetailRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PokemonDetailRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      imageUrl: serializer.fromJson<String>(json['imageUrl']),
      artworkUrl: serializer.fromJson<String?>(json['artworkUrl']),
      heightInMeters: serializer.fromJson<double>(json['heightInMeters']),
      weightInKilograms: serializer.fromJson<double>(json['weightInKilograms']),
      baseExperience: serializer.fromJson<int?>(json['baseExperience']),
      types: serializer.fromJson<List<String>>(json['types']),
      stats: serializer.fromJson<Map<String, int>>(json['stats']),
      abilities: serializer.fromJson<Map<String, bool>>(json['abilities']),
      fetchedAt: serializer.fromJson<DateTime>(json['fetchedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'imageUrl': serializer.toJson<String>(imageUrl),
      'artworkUrl': serializer.toJson<String?>(artworkUrl),
      'heightInMeters': serializer.toJson<double>(heightInMeters),
      'weightInKilograms': serializer.toJson<double>(weightInKilograms),
      'baseExperience': serializer.toJson<int?>(baseExperience),
      'types': serializer.toJson<List<String>>(types),
      'stats': serializer.toJson<Map<String, int>>(stats),
      'abilities': serializer.toJson<Map<String, bool>>(abilities),
      'fetchedAt': serializer.toJson<DateTime>(fetchedAt),
    };
  }

  PokemonDetailRow copyWith({
    int? id,
    String? name,
    String? imageUrl,
    Value<String?> artworkUrl = const Value.absent(),
    double? heightInMeters,
    double? weightInKilograms,
    Value<int?> baseExperience = const Value.absent(),
    List<String>? types,
    Map<String, int>? stats,
    Map<String, bool>? abilities,
    DateTime? fetchedAt,
  }) => PokemonDetailRow(
    id: id ?? this.id,
    name: name ?? this.name,
    imageUrl: imageUrl ?? this.imageUrl,
    artworkUrl: artworkUrl.present ? artworkUrl.value : this.artworkUrl,
    heightInMeters: heightInMeters ?? this.heightInMeters,
    weightInKilograms: weightInKilograms ?? this.weightInKilograms,
    baseExperience: baseExperience.present
        ? baseExperience.value
        : this.baseExperience,
    types: types ?? this.types,
    stats: stats ?? this.stats,
    abilities: abilities ?? this.abilities,
    fetchedAt: fetchedAt ?? this.fetchedAt,
  );
  PokemonDetailRow copyWithCompanion(PokemonDetailsCompanion data) {
    return PokemonDetailRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      artworkUrl: data.artworkUrl.present
          ? data.artworkUrl.value
          : this.artworkUrl,
      heightInMeters: data.heightInMeters.present
          ? data.heightInMeters.value
          : this.heightInMeters,
      weightInKilograms: data.weightInKilograms.present
          ? data.weightInKilograms.value
          : this.weightInKilograms,
      baseExperience: data.baseExperience.present
          ? data.baseExperience.value
          : this.baseExperience,
      types: data.types.present ? data.types.value : this.types,
      stats: data.stats.present ? data.stats.value : this.stats,
      abilities: data.abilities.present ? data.abilities.value : this.abilities,
      fetchedAt: data.fetchedAt.present ? data.fetchedAt.value : this.fetchedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PokemonDetailRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('artworkUrl: $artworkUrl, ')
          ..write('heightInMeters: $heightInMeters, ')
          ..write('weightInKilograms: $weightInKilograms, ')
          ..write('baseExperience: $baseExperience, ')
          ..write('types: $types, ')
          ..write('stats: $stats, ')
          ..write('abilities: $abilities, ')
          ..write('fetchedAt: $fetchedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    imageUrl,
    artworkUrl,
    heightInMeters,
    weightInKilograms,
    baseExperience,
    types,
    stats,
    abilities,
    fetchedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PokemonDetailRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.imageUrl == this.imageUrl &&
          other.artworkUrl == this.artworkUrl &&
          other.heightInMeters == this.heightInMeters &&
          other.weightInKilograms == this.weightInKilograms &&
          other.baseExperience == this.baseExperience &&
          other.types == this.types &&
          other.stats == this.stats &&
          other.abilities == this.abilities &&
          other.fetchedAt == this.fetchedAt);
}

class PokemonDetailsCompanion extends UpdateCompanion<PokemonDetailRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> imageUrl;
  final Value<String?> artworkUrl;
  final Value<double> heightInMeters;
  final Value<double> weightInKilograms;
  final Value<int?> baseExperience;
  final Value<List<String>> types;
  final Value<Map<String, int>> stats;
  final Value<Map<String, bool>> abilities;
  final Value<DateTime> fetchedAt;
  const PokemonDetailsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.artworkUrl = const Value.absent(),
    this.heightInMeters = const Value.absent(),
    this.weightInKilograms = const Value.absent(),
    this.baseExperience = const Value.absent(),
    this.types = const Value.absent(),
    this.stats = const Value.absent(),
    this.abilities = const Value.absent(),
    this.fetchedAt = const Value.absent(),
  });
  PokemonDetailsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String imageUrl,
    this.artworkUrl = const Value.absent(),
    required double heightInMeters,
    required double weightInKilograms,
    this.baseExperience = const Value.absent(),
    required List<String> types,
    required Map<String, int> stats,
    required Map<String, bool> abilities,
    required DateTime fetchedAt,
  }) : name = Value(name),
       imageUrl = Value(imageUrl),
       heightInMeters = Value(heightInMeters),
       weightInKilograms = Value(weightInKilograms),
       types = Value(types),
       stats = Value(stats),
       abilities = Value(abilities),
       fetchedAt = Value(fetchedAt);
  static Insertable<PokemonDetailRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? imageUrl,
    Expression<String>? artworkUrl,
    Expression<double>? heightInMeters,
    Expression<double>? weightInKilograms,
    Expression<int>? baseExperience,
    Expression<String>? types,
    Expression<String>? stats,
    Expression<String>? abilities,
    Expression<DateTime>? fetchedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (imageUrl != null) 'image_url': imageUrl,
      if (artworkUrl != null) 'artwork_url': artworkUrl,
      if (heightInMeters != null) 'height_in_meters': heightInMeters,
      if (weightInKilograms != null) 'weight_in_kilograms': weightInKilograms,
      if (baseExperience != null) 'base_experience': baseExperience,
      if (types != null) 'types': types,
      if (stats != null) 'stats': stats,
      if (abilities != null) 'abilities': abilities,
      if (fetchedAt != null) 'fetched_at': fetchedAt,
    });
  }

  PokemonDetailsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? imageUrl,
    Value<String?>? artworkUrl,
    Value<double>? heightInMeters,
    Value<double>? weightInKilograms,
    Value<int?>? baseExperience,
    Value<List<String>>? types,
    Value<Map<String, int>>? stats,
    Value<Map<String, bool>>? abilities,
    Value<DateTime>? fetchedAt,
  }) {
    return PokemonDetailsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      artworkUrl: artworkUrl ?? this.artworkUrl,
      heightInMeters: heightInMeters ?? this.heightInMeters,
      weightInKilograms: weightInKilograms ?? this.weightInKilograms,
      baseExperience: baseExperience ?? this.baseExperience,
      types: types ?? this.types,
      stats: stats ?? this.stats,
      abilities: abilities ?? this.abilities,
      fetchedAt: fetchedAt ?? this.fetchedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (artworkUrl.present) {
      map['artwork_url'] = Variable<String>(artworkUrl.value);
    }
    if (heightInMeters.present) {
      map['height_in_meters'] = Variable<double>(heightInMeters.value);
    }
    if (weightInKilograms.present) {
      map['weight_in_kilograms'] = Variable<double>(weightInKilograms.value);
    }
    if (baseExperience.present) {
      map['base_experience'] = Variable<int>(baseExperience.value);
    }
    if (types.present) {
      map['types'] = Variable<String>(
        $PokemonDetailsTable.$convertertypes.toSql(types.value),
      );
    }
    if (stats.present) {
      map['stats'] = Variable<String>(
        $PokemonDetailsTable.$converterstats.toSql(stats.value),
      );
    }
    if (abilities.present) {
      map['abilities'] = Variable<String>(
        $PokemonDetailsTable.$converterabilities.toSql(abilities.value),
      );
    }
    if (fetchedAt.present) {
      map['fetched_at'] = Variable<DateTime>(fetchedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PokemonDetailsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('artworkUrl: $artworkUrl, ')
          ..write('heightInMeters: $heightInMeters, ')
          ..write('weightInKilograms: $weightInKilograms, ')
          ..write('baseExperience: $baseExperience, ')
          ..write('types: $types, ')
          ..write('stats: $stats, ')
          ..write('abilities: $abilities, ')
          ..write('fetchedAt: $fetchedAt')
          ..write(')'))
        .toString();
  }
}

class $FavoritesTable extends Favorites
    with TableInfo<$FavoritesTable, FavoriteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoritesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, imageUrl, addedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorites';
  @override
  VerificationContext validateIntegrity(
    Insertable<FavoriteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_imageUrlMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FavoriteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $FavoritesTable createAlias(String alias) {
    return $FavoritesTable(attachedDatabase, alias);
  }
}

class FavoriteRow extends DataClass implements Insertable<FavoriteRow> {
  final int id;
  final String name;
  final String imageUrl;
  final DateTime addedAt;
  const FavoriteRow({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.addedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['image_url'] = Variable<String>(imageUrl);
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  FavoritesCompanion toCompanion(bool nullToAbsent) {
    return FavoritesCompanion(
      id: Value(id),
      name: Value(name),
      imageUrl: Value(imageUrl),
      addedAt: Value(addedAt),
    );
  }

  factory FavoriteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      imageUrl: serializer.fromJson<String>(json['imageUrl']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'imageUrl': serializer.toJson<String>(imageUrl),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  FavoriteRow copyWith({
    int? id,
    String? name,
    String? imageUrl,
    DateTime? addedAt,
  }) => FavoriteRow(
    id: id ?? this.id,
    name: name ?? this.name,
    imageUrl: imageUrl ?? this.imageUrl,
    addedAt: addedAt ?? this.addedAt,
  );
  FavoriteRow copyWithCompanion(FavoritesCompanion data) {
    return FavoriteRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, imageUrl, addedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.imageUrl == this.imageUrl &&
          other.addedAt == this.addedAt);
}

class FavoritesCompanion extends UpdateCompanion<FavoriteRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> imageUrl;
  final Value<DateTime> addedAt;
  const FavoritesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.addedAt = const Value.absent(),
  });
  FavoritesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String imageUrl,
    required DateTime addedAt,
  }) : name = Value(name),
       imageUrl = Value(imageUrl),
       addedAt = Value(addedAt);
  static Insertable<FavoriteRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? imageUrl,
    Expression<DateTime>? addedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (imageUrl != null) 'image_url': imageUrl,
      if (addedAt != null) 'added_at': addedAt,
    });
  }

  FavoritesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? imageUrl,
    Value<DateTime>? addedAt,
  }) {
    return FavoritesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoritesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$PokedexDatabase extends GeneratedDatabase {
  _$PokedexDatabase(QueryExecutor e) : super(e);
  $PokedexDatabaseManager get managers => $PokedexDatabaseManager(this);
  late final $ListEntriesTable listEntries = $ListEntriesTable(this);
  late final $ListPagesTable listPages = $ListPagesTable(this);
  late final $PokemonDetailsTable pokemonDetails = $PokemonDetailsTable(this);
  late final $FavoritesTable favorites = $FavoritesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    listEntries,
    listPages,
    pokemonDetails,
    favorites,
  ];
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$ListEntriesTableCreateCompanionBuilder =
    ListEntriesCompanion Function({
      Value<int> position,
      required int pokemonId,
      required String name,
      required String imageUrl,
    });
typedef $$ListEntriesTableUpdateCompanionBuilder =
    ListEntriesCompanion Function({
      Value<int> position,
      Value<int> pokemonId,
      Value<String> name,
      Value<String> imageUrl,
    });

class $$ListEntriesTableFilterComposer
    extends Composer<_$PokedexDatabase, $ListEntriesTable> {
  $$ListEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pokemonId => $composableBuilder(
    column: $table.pokemonId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ListEntriesTableOrderingComposer
    extends Composer<_$PokedexDatabase, $ListEntriesTable> {
  $$ListEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pokemonId => $composableBuilder(
    column: $table.pokemonId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ListEntriesTableAnnotationComposer
    extends Composer<_$PokedexDatabase, $ListEntriesTable> {
  $$ListEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get pokemonId =>
      $composableBuilder(column: $table.pokemonId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);
}

class $$ListEntriesTableTableManager
    extends
        RootTableManager<
          _$PokedexDatabase,
          $ListEntriesTable,
          ListEntryRow,
          $$ListEntriesTableFilterComposer,
          $$ListEntriesTableOrderingComposer,
          $$ListEntriesTableAnnotationComposer,
          $$ListEntriesTableCreateCompanionBuilder,
          $$ListEntriesTableUpdateCompanionBuilder,
          (
            ListEntryRow,
            BaseReferences<_$PokedexDatabase, $ListEntriesTable, ListEntryRow>,
          ),
          ListEntryRow,
          PrefetchHooks Function()
        > {
  $$ListEntriesTableTableManager(_$PokedexDatabase db, $ListEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> position = const Value.absent(),
                Value<int> pokemonId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> imageUrl = const Value.absent(),
              }) => ListEntriesCompanion(
                position: position,
                pokemonId: pokemonId,
                name: name,
                imageUrl: imageUrl,
              ),
          createCompanionCallback:
              ({
                Value<int> position = const Value.absent(),
                required int pokemonId,
                required String name,
                required String imageUrl,
              }) => ListEntriesCompanion.insert(
                position: position,
                pokemonId: pokemonId,
                name: name,
                imageUrl: imageUrl,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ListEntriesTable, ListEntryRow>(table),
                  BaseReferences<
                    _$PokedexDatabase,
                    $ListEntriesTable,
                    ListEntryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ListEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$PokedexDatabase,
      $ListEntriesTable,
      ListEntryRow,
      $$ListEntriesTableFilterComposer,
      $$ListEntriesTableOrderingComposer,
      $$ListEntriesTableAnnotationComposer,
      $$ListEntriesTableCreateCompanionBuilder,
      $$ListEntriesTableUpdateCompanionBuilder,
      (
        ListEntryRow,
        BaseReferences<_$PokedexDatabase, $ListEntriesTable, ListEntryRow>,
      ),
      ListEntryRow,
      PrefetchHooks Function()
    >;
typedef $$ListPagesTableCreateCompanionBuilder = ListPagesCompanion Function({
  required int pageOffset,
  required int pageLimit,
  required bool hasMore,
  required DateTime fetchedAt,
  Value<int> rowid,
});
typedef $$ListPagesTableUpdateCompanionBuilder = ListPagesCompanion Function({
  Value<int> pageOffset,
  Value<int> pageLimit,
  Value<bool> hasMore,
  Value<DateTime> fetchedAt,
  Value<int> rowid,
});

class $$ListPagesTableFilterComposer
    extends Composer<_$PokedexDatabase, $ListPagesTable> {
  $$ListPagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get pageOffset => $composableBuilder(
    column: $table.pageOffset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pageLimit => $composableBuilder(
    column: $table.pageLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasMore => $composableBuilder(
    column: $table.hasMore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ListPagesTableOrderingComposer
    extends Composer<_$PokedexDatabase, $ListPagesTable> {
  $$ListPagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get pageOffset => $composableBuilder(
    column: $table.pageOffset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pageLimit => $composableBuilder(
    column: $table.pageLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasMore => $composableBuilder(
    column: $table.hasMore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ListPagesTableAnnotationComposer
    extends Composer<_$PokedexDatabase, $ListPagesTable> {
  $$ListPagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get pageOffset => $composableBuilder(
    column: $table.pageOffset,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pageLimit =>
      $composableBuilder(column: $table.pageLimit, builder: (column) => column);

  GeneratedColumn<bool> get hasMore =>
      $composableBuilder(column: $table.hasMore, builder: (column) => column);

  GeneratedColumn<DateTime> get fetchedAt =>
      $composableBuilder(column: $table.fetchedAt, builder: (column) => column);
}

class $$ListPagesTableTableManager
    extends
        RootTableManager<
          _$PokedexDatabase,
          $ListPagesTable,
          ListPageRow,
          $$ListPagesTableFilterComposer,
          $$ListPagesTableOrderingComposer,
          $$ListPagesTableAnnotationComposer,
          $$ListPagesTableCreateCompanionBuilder,
          $$ListPagesTableUpdateCompanionBuilder,
          (
            ListPageRow,
            BaseReferences<_$PokedexDatabase, $ListPagesTable, ListPageRow>,
          ),
          ListPageRow,
          PrefetchHooks Function()
        > {
  $$ListPagesTableTableManager(_$PokedexDatabase db, $ListPagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListPagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListPagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListPagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> pageOffset = const Value.absent(),
                Value<int> pageLimit = const Value.absent(),
                Value<bool> hasMore = const Value.absent(),
                Value<DateTime> fetchedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ListPagesCompanion(
                pageOffset: pageOffset,
                pageLimit: pageLimit,
                hasMore: hasMore,
                fetchedAt: fetchedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int pageOffset,
                required int pageLimit,
                required bool hasMore,
                required DateTime fetchedAt,
                Value<int> rowid = const Value.absent(),
              }) => ListPagesCompanion.insert(
                pageOffset: pageOffset,
                pageLimit: pageLimit,
                hasMore: hasMore,
                fetchedAt: fetchedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ListPagesTable, ListPageRow>(table),
                  BaseReferences<
                    _$PokedexDatabase,
                    $ListPagesTable,
                    ListPageRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ListPagesTableProcessedTableManager =
    ProcessedTableManager<
      _$PokedexDatabase,
      $ListPagesTable,
      ListPageRow,
      $$ListPagesTableFilterComposer,
      $$ListPagesTableOrderingComposer,
      $$ListPagesTableAnnotationComposer,
      $$ListPagesTableCreateCompanionBuilder,
      $$ListPagesTableUpdateCompanionBuilder,
      (
        ListPageRow,
        BaseReferences<_$PokedexDatabase, $ListPagesTable, ListPageRow>,
      ),
      ListPageRow,
      PrefetchHooks Function()
    >;
typedef $$PokemonDetailsTableCreateCompanionBuilder =
    PokemonDetailsCompanion Function({
      Value<int> id,
      required String name,
      required String imageUrl,
      Value<String?> artworkUrl,
      required double heightInMeters,
      required double weightInKilograms,
      Value<int?> baseExperience,
      required List<String> types,
      required Map<String, int> stats,
      required Map<String, bool> abilities,
      required DateTime fetchedAt,
    });
typedef $$PokemonDetailsTableUpdateCompanionBuilder =
    PokemonDetailsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> imageUrl,
      Value<String?> artworkUrl,
      Value<double> heightInMeters,
      Value<double> weightInKilograms,
      Value<int?> baseExperience,
      Value<List<String>> types,
      Value<Map<String, int>> stats,
      Value<Map<String, bool>> abilities,
      Value<DateTime> fetchedAt,
    });

class $$PokemonDetailsTableFilterComposer
    extends Composer<_$PokedexDatabase, $PokemonDetailsTable> {
  $$PokemonDetailsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get artworkUrl => $composableBuilder(
    column: $table.artworkUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightInMeters => $composableBuilder(
    column: $table.heightInMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightInKilograms => $composableBuilder(
    column: $table.weightInKilograms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseExperience => $composableBuilder(
    column: $table.baseExperience,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get types => $composableBuilder(
    column: $table.types,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, int>, Map<String, int>, String>
  get stats => $composableBuilder(
    column: $table.stats,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, bool>, Map<String, bool>, String>
  get abilities => $composableBuilder(
    column: $table.abilities,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PokemonDetailsTableOrderingComposer
    extends Composer<_$PokedexDatabase, $PokemonDetailsTable> {
  $$PokemonDetailsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get artworkUrl => $composableBuilder(
    column: $table.artworkUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightInMeters => $composableBuilder(
    column: $table.heightInMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightInKilograms => $composableBuilder(
    column: $table.weightInKilograms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseExperience => $composableBuilder(
    column: $table.baseExperience,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get types => $composableBuilder(
    column: $table.types,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stats => $composableBuilder(
    column: $table.stats,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get abilities => $composableBuilder(
    column: $table.abilities,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PokemonDetailsTableAnnotationComposer
    extends Composer<_$PokedexDatabase, $PokemonDetailsTable> {
  $$PokemonDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<String> get artworkUrl => $composableBuilder(
    column: $table.artworkUrl,
    builder: (column) => column,
  );

  GeneratedColumn<double> get heightInMeters => $composableBuilder(
    column: $table.heightInMeters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weightInKilograms => $composableBuilder(
    column: $table.weightInKilograms,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseExperience => $composableBuilder(
    column: $table.baseExperience,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get types =>
      $composableBuilder(column: $table.types, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, int>, String> get stats =>
      $composableBuilder(column: $table.stats, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, bool>, String> get abilities =>
      $composableBuilder(column: $table.abilities, builder: (column) => column);

  GeneratedColumn<DateTime> get fetchedAt =>
      $composableBuilder(column: $table.fetchedAt, builder: (column) => column);
}

class $$PokemonDetailsTableTableManager
    extends
        RootTableManager<
          _$PokedexDatabase,
          $PokemonDetailsTable,
          PokemonDetailRow,
          $$PokemonDetailsTableFilterComposer,
          $$PokemonDetailsTableOrderingComposer,
          $$PokemonDetailsTableAnnotationComposer,
          $$PokemonDetailsTableCreateCompanionBuilder,
          $$PokemonDetailsTableUpdateCompanionBuilder,
          (
            PokemonDetailRow,
            BaseReferences<
              _$PokedexDatabase,
              $PokemonDetailsTable,
              PokemonDetailRow
            >,
          ),
          PokemonDetailRow,
          PrefetchHooks Function()
        > {
  $$PokemonDetailsTableTableManager(
    _$PokedexDatabase db,
    $PokemonDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PokemonDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PokemonDetailsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PokemonDetailsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> imageUrl = const Value.absent(),
                Value<String?> artworkUrl = const Value.absent(),
                Value<double> heightInMeters = const Value.absent(),
                Value<double> weightInKilograms = const Value.absent(),
                Value<int?> baseExperience = const Value.absent(),
                Value<List<String>> types = const Value.absent(),
                Value<Map<String, int>> stats = const Value.absent(),
                Value<Map<String, bool>> abilities = const Value.absent(),
                Value<DateTime> fetchedAt = const Value.absent(),
              }) => PokemonDetailsCompanion(
                id: id,
                name: name,
                imageUrl: imageUrl,
                artworkUrl: artworkUrl,
                heightInMeters: heightInMeters,
                weightInKilograms: weightInKilograms,
                baseExperience: baseExperience,
                types: types,
                stats: stats,
                abilities: abilities,
                fetchedAt: fetchedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String imageUrl,
                Value<String?> artworkUrl = const Value.absent(),
                required double heightInMeters,
                required double weightInKilograms,
                Value<int?> baseExperience = const Value.absent(),
                required List<String> types,
                required Map<String, int> stats,
                required Map<String, bool> abilities,
                required DateTime fetchedAt,
              }) => PokemonDetailsCompanion.insert(
                id: id,
                name: name,
                imageUrl: imageUrl,
                artworkUrl: artworkUrl,
                heightInMeters: heightInMeters,
                weightInKilograms: weightInKilograms,
                baseExperience: baseExperience,
                types: types,
                stats: stats,
                abilities: abilities,
                fetchedAt: fetchedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PokemonDetailsTable, PokemonDetailRow>(table),
                  BaseReferences<
                    _$PokedexDatabase,
                    $PokemonDetailsTable,
                    PokemonDetailRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PokemonDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$PokedexDatabase,
      $PokemonDetailsTable,
      PokemonDetailRow,
      $$PokemonDetailsTableFilterComposer,
      $$PokemonDetailsTableOrderingComposer,
      $$PokemonDetailsTableAnnotationComposer,
      $$PokemonDetailsTableCreateCompanionBuilder,
      $$PokemonDetailsTableUpdateCompanionBuilder,
      (
        PokemonDetailRow,
        BaseReferences<
          _$PokedexDatabase,
          $PokemonDetailsTable,
          PokemonDetailRow
        >,
      ),
      PokemonDetailRow,
      PrefetchHooks Function()
    >;
typedef $$FavoritesTableCreateCompanionBuilder = FavoritesCompanion Function({
  Value<int> id,
  required String name,
  required String imageUrl,
  required DateTime addedAt,
});
typedef $$FavoritesTableUpdateCompanionBuilder = FavoritesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> imageUrl,
  Value<DateTime> addedAt,
});

class $$FavoritesTableFilterComposer
    extends Composer<_$PokedexDatabase, $FavoritesTable> {
  $$FavoritesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoritesTableOrderingComposer
    extends Composer<_$PokedexDatabase, $FavoritesTable> {
  $$FavoritesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoritesTableAnnotationComposer
    extends Composer<_$PokedexDatabase, $FavoritesTable> {
  $$FavoritesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);
}

class $$FavoritesTableTableManager
    extends
        RootTableManager<
          _$PokedexDatabase,
          $FavoritesTable,
          FavoriteRow,
          $$FavoritesTableFilterComposer,
          $$FavoritesTableOrderingComposer,
          $$FavoritesTableAnnotationComposer,
          $$FavoritesTableCreateCompanionBuilder,
          $$FavoritesTableUpdateCompanionBuilder,
          (
            FavoriteRow,
            BaseReferences<_$PokedexDatabase, $FavoritesTable, FavoriteRow>,
          ),
          FavoriteRow,
          PrefetchHooks Function()
        > {
  $$FavoritesTableTableManager(_$PokedexDatabase db, $FavoritesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoritesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoritesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoritesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> imageUrl = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
              }) => FavoritesCompanion(
                id: id,
                name: name,
                imageUrl: imageUrl,
                addedAt: addedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String imageUrl,
                required DateTime addedAt,
              }) => FavoritesCompanion.insert(
                id: id,
                name: name,
                imageUrl: imageUrl,
                addedAt: addedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FavoritesTable, FavoriteRow>(table),
                  BaseReferences<
                    _$PokedexDatabase,
                    $FavoritesTable,
                    FavoriteRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoritesTableProcessedTableManager =
    ProcessedTableManager<
      _$PokedexDatabase,
      $FavoritesTable,
      FavoriteRow,
      $$FavoritesTableFilterComposer,
      $$FavoritesTableOrderingComposer,
      $$FavoritesTableAnnotationComposer,
      $$FavoritesTableCreateCompanionBuilder,
      $$FavoritesTableUpdateCompanionBuilder,
      (
        FavoriteRow,
        BaseReferences<_$PokedexDatabase, $FavoritesTable, FavoriteRow>,
      ),
      FavoriteRow,
      PrefetchHooks Function()
    >;

class $PokedexDatabaseManager {
  final _$PokedexDatabase _db;
  $PokedexDatabaseManager(this._db);
  $$ListEntriesTableTableManager get listEntries =>
      $$ListEntriesTableTableManager(_db, _db.listEntries);
  $$ListPagesTableTableManager get listPages =>
      $$ListPagesTableTableManager(_db, _db.listPages);
  $$PokemonDetailsTableTableManager get pokemonDetails =>
      $$PokemonDetailsTableTableManager(_db, _db.pokemonDetails);
  $$FavoritesTableTableManager get favorites =>
      $$FavoritesTableTableManager(_db, _db.favorites);
}
