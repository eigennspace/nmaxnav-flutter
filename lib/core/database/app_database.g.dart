// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FavoritesTable extends Favorites
    with TableInfo<$FavoritesTable, FavoriteData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoritesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('location'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        address,
        latitude,
        longitude,
        type,
        createdAt,
        updatedAt,
        notes
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorites';
  @override
  VerificationContext validateIntegrity(Insertable<FavoriteData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FavoriteData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address'])!,
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude'])!,
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
    );
  }

  @override
  $FavoritesTable createAlias(String alias) {
    return $FavoritesTable(attachedDatabase, alias);
  }
}

class FavoriteData extends DataClass implements Insertable<FavoriteData> {
  final int id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final String type;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? notes;
  const FavoriteData(
      {required this.id,
      required this.name,
      required this.address,
      required this.latitude,
      required this.longitude,
      required this.type,
      required this.createdAt,
      required this.updatedAt,
      this.notes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['address'] = Variable<String>(address);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['type'] = Variable<String>(type);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  FavoritesCompanion toCompanion(bool nullToAbsent) {
    return FavoritesCompanion(
      id: Value(id),
      name: Value(name),
      address: Value(address),
      latitude: Value(latitude),
      longitude: Value(longitude),
      type: Value(type),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
    );
  }

  factory FavoriteData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      address: serializer.fromJson<String>(json['address']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      type: serializer.fromJson<String>(json['type']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'address': serializer.toJson<String>(address),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'type': serializer.toJson<String>(type),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  FavoriteData copyWith(
          {int? id,
          String? name,
          String? address,
          double? latitude,
          double? longitude,
          String? type,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<String?> notes = const Value.absent()}) =>
      FavoriteData(
        id: id ?? this.id,
        name: name ?? this.name,
        address: address ?? this.address,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        type: type ?? this.type,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        notes: notes.present ? notes.value : this.notes,
      );
  FavoriteData copyWithCompanion(FavoritesCompanion data) {
    return FavoriteData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      address: data.address.present ? data.address.value : this.address,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      type: data.type.present ? data.type.value : this.type,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('type: $type, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, address, latitude, longitude, type,
      createdAt, updatedAt, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteData &&
          other.id == this.id &&
          other.name == this.name &&
          other.address == this.address &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.type == this.type &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.notes == this.notes);
}

class FavoritesCompanion extends UpdateCompanion<FavoriteData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> address;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<String> type;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String?> notes;
  const FavoritesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.address = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.type = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.notes = const Value.absent(),
  });
  FavoritesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String address,
    required double latitude,
    required double longitude,
    this.type = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.notes = const Value.absent(),
  })  : name = Value(name),
        address = Value(address),
        latitude = Value(latitude),
        longitude = Value(longitude);
  static Insertable<FavoriteData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? address,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? type,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (address != null) 'address': address,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (type != null) 'type': type,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (notes != null) 'notes': notes,
    });
  }

  FavoritesCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? address,
      Value<double>? latitude,
      Value<double>? longitude,
      Value<String>? type,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<String?>? notes}) {
    return FavoritesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      notes: notes ?? this.notes,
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
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoritesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('type: $type, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $RideHistoryTable extends RideHistory
    with TableInfo<$RideHistoryTable, RideData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RideHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _startNameMeta =
      const VerificationMeta('startName');
  @override
  late final GeneratedColumn<String> startName = GeneratedColumn<String>(
      'start_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _endNameMeta =
      const VerificationMeta('endName');
  @override
  late final GeneratedColumn<String> endName = GeneratedColumn<String>(
      'end_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _startLatMeta =
      const VerificationMeta('startLat');
  @override
  late final GeneratedColumn<double> startLat = GeneratedColumn<double>(
      'start_lat', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _startLonMeta =
      const VerificationMeta('startLon');
  @override
  late final GeneratedColumn<double> startLon = GeneratedColumn<double>(
      'start_lon', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _endLatMeta = const VerificationMeta('endLat');
  @override
  late final GeneratedColumn<double> endLat = GeneratedColumn<double>(
      'end_lat', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _endLonMeta = const VerificationMeta('endLon');
  @override
  late final GeneratedColumn<double> endLon = GeneratedColumn<double>(
      'end_lon', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _distanceMeta =
      const VerificationMeta('distance');
  @override
  late final GeneratedColumn<int> distance = GeneratedColumn<int>(
      'distance', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _durationMeta =
      const VerificationMeta('duration');
  @override
  late final GeneratedColumn<int> duration = GeneratedColumn<int>(
      'duration', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _startTimeMeta =
      const VerificationMeta('startTime');
  @override
  late final GeneratedColumn<DateTime> startTime = GeneratedColumn<DateTime>(
      'start_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endTimeMeta =
      const VerificationMeta('endTime');
  @override
  late final GeneratedColumn<DateTime> endTime = GeneratedColumn<DateTime>(
      'end_time', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _routeJsonMeta =
      const VerificationMeta('routeJson');
  @override
  late final GeneratedColumn<String> routeJson = GeneratedColumn<String>(
      'route_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _averageSpeedMeta =
      const VerificationMeta('averageSpeed');
  @override
  late final GeneratedColumn<double> averageSpeed = GeneratedColumn<double>(
      'average_speed', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _navigationDataMeta =
      const VerificationMeta('navigationData');
  @override
  late final GeneratedColumn<String> navigationData = GeneratedColumn<String>(
      'navigation_data', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _completedMeta =
      const VerificationMeta('completed');
  @override
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
      'completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        startName,
        endName,
        startLat,
        startLon,
        endLat,
        endLon,
        distance,
        duration,
        startTime,
        endTime,
        routeJson,
        averageSpeed,
        navigationData,
        completed
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ride_history';
  @override
  VerificationContext validateIntegrity(Insertable<RideData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('start_name')) {
      context.handle(_startNameMeta,
          startName.isAcceptableOrUnknown(data['start_name']!, _startNameMeta));
    } else if (isInserting) {
      context.missing(_startNameMeta);
    }
    if (data.containsKey('end_name')) {
      context.handle(_endNameMeta,
          endName.isAcceptableOrUnknown(data['end_name']!, _endNameMeta));
    } else if (isInserting) {
      context.missing(_endNameMeta);
    }
    if (data.containsKey('start_lat')) {
      context.handle(_startLatMeta,
          startLat.isAcceptableOrUnknown(data['start_lat']!, _startLatMeta));
    } else if (isInserting) {
      context.missing(_startLatMeta);
    }
    if (data.containsKey('start_lon')) {
      context.handle(_startLonMeta,
          startLon.isAcceptableOrUnknown(data['start_lon']!, _startLonMeta));
    } else if (isInserting) {
      context.missing(_startLonMeta);
    }
    if (data.containsKey('end_lat')) {
      context.handle(_endLatMeta,
          endLat.isAcceptableOrUnknown(data['end_lat']!, _endLatMeta));
    } else if (isInserting) {
      context.missing(_endLatMeta);
    }
    if (data.containsKey('end_lon')) {
      context.handle(_endLonMeta,
          endLon.isAcceptableOrUnknown(data['end_lon']!, _endLonMeta));
    } else if (isInserting) {
      context.missing(_endLonMeta);
    }
    if (data.containsKey('distance')) {
      context.handle(_distanceMeta,
          distance.isAcceptableOrUnknown(data['distance']!, _distanceMeta));
    } else if (isInserting) {
      context.missing(_distanceMeta);
    }
    if (data.containsKey('duration')) {
      context.handle(_durationMeta,
          duration.isAcceptableOrUnknown(data['duration']!, _durationMeta));
    } else if (isInserting) {
      context.missing(_durationMeta);
    }
    if (data.containsKey('start_time')) {
      context.handle(_startTimeMeta,
          startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta));
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(_endTimeMeta,
          endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta));
    }
    if (data.containsKey('route_json')) {
      context.handle(_routeJsonMeta,
          routeJson.isAcceptableOrUnknown(data['route_json']!, _routeJsonMeta));
    }
    if (data.containsKey('average_speed')) {
      context.handle(
          _averageSpeedMeta,
          averageSpeed.isAcceptableOrUnknown(
              data['average_speed']!, _averageSpeedMeta));
    }
    if (data.containsKey('navigation_data')) {
      context.handle(
          _navigationDataMeta,
          navigationData.isAcceptableOrUnknown(
              data['navigation_data']!, _navigationDataMeta));
    }
    if (data.containsKey('completed')) {
      context.handle(_completedMeta,
          completed.isAcceptableOrUnknown(data['completed']!, _completedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RideData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RideData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      startName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}start_name'])!,
      endName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}end_name'])!,
      startLat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}start_lat'])!,
      startLon: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}start_lon'])!,
      endLat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}end_lat'])!,
      endLon: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}end_lon'])!,
      distance: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}distance'])!,
      duration: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration'])!,
      startTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_time'])!,
      endTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_time']),
      routeJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}route_json']),
      averageSpeed: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}average_speed']),
      navigationData: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}navigation_data']),
      completed: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}completed'])!,
    );
  }

  @override
  $RideHistoryTable createAlias(String alias) {
    return $RideHistoryTable(attachedDatabase, alias);
  }
}

class RideData extends DataClass implements Insertable<RideData> {
  final int id;
  final String startName;
  final String endName;
  final double startLat;
  final double startLon;
  final double endLat;
  final double endLon;
  final int distance;
  final int duration;
  final DateTime startTime;
  final DateTime? endTime;
  final String? routeJson;
  final double? averageSpeed;
  final String? navigationData;
  final bool completed;
  const RideData(
      {required this.id,
      required this.startName,
      required this.endName,
      required this.startLat,
      required this.startLon,
      required this.endLat,
      required this.endLon,
      required this.distance,
      required this.duration,
      required this.startTime,
      this.endTime,
      this.routeJson,
      this.averageSpeed,
      this.navigationData,
      required this.completed});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['start_name'] = Variable<String>(startName);
    map['end_name'] = Variable<String>(endName);
    map['start_lat'] = Variable<double>(startLat);
    map['start_lon'] = Variable<double>(startLon);
    map['end_lat'] = Variable<double>(endLat);
    map['end_lon'] = Variable<double>(endLon);
    map['distance'] = Variable<int>(distance);
    map['duration'] = Variable<int>(duration);
    map['start_time'] = Variable<DateTime>(startTime);
    if (!nullToAbsent || endTime != null) {
      map['end_time'] = Variable<DateTime>(endTime);
    }
    if (!nullToAbsent || routeJson != null) {
      map['route_json'] = Variable<String>(routeJson);
    }
    if (!nullToAbsent || averageSpeed != null) {
      map['average_speed'] = Variable<double>(averageSpeed);
    }
    if (!nullToAbsent || navigationData != null) {
      map['navigation_data'] = Variable<String>(navigationData);
    }
    map['completed'] = Variable<bool>(completed);
    return map;
  }

  RideHistoryCompanion toCompanion(bool nullToAbsent) {
    return RideHistoryCompanion(
      id: Value(id),
      startName: Value(startName),
      endName: Value(endName),
      startLat: Value(startLat),
      startLon: Value(startLon),
      endLat: Value(endLat),
      endLon: Value(endLon),
      distance: Value(distance),
      duration: Value(duration),
      startTime: Value(startTime),
      endTime: endTime == null && nullToAbsent
          ? const Value.absent()
          : Value(endTime),
      routeJson: routeJson == null && nullToAbsent
          ? const Value.absent()
          : Value(routeJson),
      averageSpeed: averageSpeed == null && nullToAbsent
          ? const Value.absent()
          : Value(averageSpeed),
      navigationData: navigationData == null && nullToAbsent
          ? const Value.absent()
          : Value(navigationData),
      completed: Value(completed),
    );
  }

  factory RideData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RideData(
      id: serializer.fromJson<int>(json['id']),
      startName: serializer.fromJson<String>(json['startName']),
      endName: serializer.fromJson<String>(json['endName']),
      startLat: serializer.fromJson<double>(json['startLat']),
      startLon: serializer.fromJson<double>(json['startLon']),
      endLat: serializer.fromJson<double>(json['endLat']),
      endLon: serializer.fromJson<double>(json['endLon']),
      distance: serializer.fromJson<int>(json['distance']),
      duration: serializer.fromJson<int>(json['duration']),
      startTime: serializer.fromJson<DateTime>(json['startTime']),
      endTime: serializer.fromJson<DateTime?>(json['endTime']),
      routeJson: serializer.fromJson<String?>(json['routeJson']),
      averageSpeed: serializer.fromJson<double?>(json['averageSpeed']),
      navigationData: serializer.fromJson<String?>(json['navigationData']),
      completed: serializer.fromJson<bool>(json['completed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startName': serializer.toJson<String>(startName),
      'endName': serializer.toJson<String>(endName),
      'startLat': serializer.toJson<double>(startLat),
      'startLon': serializer.toJson<double>(startLon),
      'endLat': serializer.toJson<double>(endLat),
      'endLon': serializer.toJson<double>(endLon),
      'distance': serializer.toJson<int>(distance),
      'duration': serializer.toJson<int>(duration),
      'startTime': serializer.toJson<DateTime>(startTime),
      'endTime': serializer.toJson<DateTime?>(endTime),
      'routeJson': serializer.toJson<String?>(routeJson),
      'averageSpeed': serializer.toJson<double?>(averageSpeed),
      'navigationData': serializer.toJson<String?>(navigationData),
      'completed': serializer.toJson<bool>(completed),
    };
  }

  RideData copyWith(
          {int? id,
          String? startName,
          String? endName,
          double? startLat,
          double? startLon,
          double? endLat,
          double? endLon,
          int? distance,
          int? duration,
          DateTime? startTime,
          Value<DateTime?> endTime = const Value.absent(),
          Value<String?> routeJson = const Value.absent(),
          Value<double?> averageSpeed = const Value.absent(),
          Value<String?> navigationData = const Value.absent(),
          bool? completed}) =>
      RideData(
        id: id ?? this.id,
        startName: startName ?? this.startName,
        endName: endName ?? this.endName,
        startLat: startLat ?? this.startLat,
        startLon: startLon ?? this.startLon,
        endLat: endLat ?? this.endLat,
        endLon: endLon ?? this.endLon,
        distance: distance ?? this.distance,
        duration: duration ?? this.duration,
        startTime: startTime ?? this.startTime,
        endTime: endTime.present ? endTime.value : this.endTime,
        routeJson: routeJson.present ? routeJson.value : this.routeJson,
        averageSpeed:
            averageSpeed.present ? averageSpeed.value : this.averageSpeed,
        navigationData:
            navigationData.present ? navigationData.value : this.navigationData,
        completed: completed ?? this.completed,
      );
  RideData copyWithCompanion(RideHistoryCompanion data) {
    return RideData(
      id: data.id.present ? data.id.value : this.id,
      startName: data.startName.present ? data.startName.value : this.startName,
      endName: data.endName.present ? data.endName.value : this.endName,
      startLat: data.startLat.present ? data.startLat.value : this.startLat,
      startLon: data.startLon.present ? data.startLon.value : this.startLon,
      endLat: data.endLat.present ? data.endLat.value : this.endLat,
      endLon: data.endLon.present ? data.endLon.value : this.endLon,
      distance: data.distance.present ? data.distance.value : this.distance,
      duration: data.duration.present ? data.duration.value : this.duration,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      routeJson: data.routeJson.present ? data.routeJson.value : this.routeJson,
      averageSpeed: data.averageSpeed.present
          ? data.averageSpeed.value
          : this.averageSpeed,
      navigationData: data.navigationData.present
          ? data.navigationData.value
          : this.navigationData,
      completed: data.completed.present ? data.completed.value : this.completed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RideData(')
          ..write('id: $id, ')
          ..write('startName: $startName, ')
          ..write('endName: $endName, ')
          ..write('startLat: $startLat, ')
          ..write('startLon: $startLon, ')
          ..write('endLat: $endLat, ')
          ..write('endLon: $endLon, ')
          ..write('distance: $distance, ')
          ..write('duration: $duration, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('routeJson: $routeJson, ')
          ..write('averageSpeed: $averageSpeed, ')
          ..write('navigationData: $navigationData, ')
          ..write('completed: $completed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      startName,
      endName,
      startLat,
      startLon,
      endLat,
      endLon,
      distance,
      duration,
      startTime,
      endTime,
      routeJson,
      averageSpeed,
      navigationData,
      completed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RideData &&
          other.id == this.id &&
          other.startName == this.startName &&
          other.endName == this.endName &&
          other.startLat == this.startLat &&
          other.startLon == this.startLon &&
          other.endLat == this.endLat &&
          other.endLon == this.endLon &&
          other.distance == this.distance &&
          other.duration == this.duration &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.routeJson == this.routeJson &&
          other.averageSpeed == this.averageSpeed &&
          other.navigationData == this.navigationData &&
          other.completed == this.completed);
}

class RideHistoryCompanion extends UpdateCompanion<RideData> {
  final Value<int> id;
  final Value<String> startName;
  final Value<String> endName;
  final Value<double> startLat;
  final Value<double> startLon;
  final Value<double> endLat;
  final Value<double> endLon;
  final Value<int> distance;
  final Value<int> duration;
  final Value<DateTime> startTime;
  final Value<DateTime?> endTime;
  final Value<String?> routeJson;
  final Value<double?> averageSpeed;
  final Value<String?> navigationData;
  final Value<bool> completed;
  const RideHistoryCompanion({
    this.id = const Value.absent(),
    this.startName = const Value.absent(),
    this.endName = const Value.absent(),
    this.startLat = const Value.absent(),
    this.startLon = const Value.absent(),
    this.endLat = const Value.absent(),
    this.endLon = const Value.absent(),
    this.distance = const Value.absent(),
    this.duration = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.routeJson = const Value.absent(),
    this.averageSpeed = const Value.absent(),
    this.navigationData = const Value.absent(),
    this.completed = const Value.absent(),
  });
  RideHistoryCompanion.insert({
    this.id = const Value.absent(),
    required String startName,
    required String endName,
    required double startLat,
    required double startLon,
    required double endLat,
    required double endLon,
    required int distance,
    required int duration,
    required DateTime startTime,
    this.endTime = const Value.absent(),
    this.routeJson = const Value.absent(),
    this.averageSpeed = const Value.absent(),
    this.navigationData = const Value.absent(),
    this.completed = const Value.absent(),
  })  : startName = Value(startName),
        endName = Value(endName),
        startLat = Value(startLat),
        startLon = Value(startLon),
        endLat = Value(endLat),
        endLon = Value(endLon),
        distance = Value(distance),
        duration = Value(duration),
        startTime = Value(startTime);
  static Insertable<RideData> custom({
    Expression<int>? id,
    Expression<String>? startName,
    Expression<String>? endName,
    Expression<double>? startLat,
    Expression<double>? startLon,
    Expression<double>? endLat,
    Expression<double>? endLon,
    Expression<int>? distance,
    Expression<int>? duration,
    Expression<DateTime>? startTime,
    Expression<DateTime>? endTime,
    Expression<String>? routeJson,
    Expression<double>? averageSpeed,
    Expression<String>? navigationData,
    Expression<bool>? completed,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startName != null) 'start_name': startName,
      if (endName != null) 'end_name': endName,
      if (startLat != null) 'start_lat': startLat,
      if (startLon != null) 'start_lon': startLon,
      if (endLat != null) 'end_lat': endLat,
      if (endLon != null) 'end_lon': endLon,
      if (distance != null) 'distance': distance,
      if (duration != null) 'duration': duration,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (routeJson != null) 'route_json': routeJson,
      if (averageSpeed != null) 'average_speed': averageSpeed,
      if (navigationData != null) 'navigation_data': navigationData,
      if (completed != null) 'completed': completed,
    });
  }

  RideHistoryCompanion copyWith(
      {Value<int>? id,
      Value<String>? startName,
      Value<String>? endName,
      Value<double>? startLat,
      Value<double>? startLon,
      Value<double>? endLat,
      Value<double>? endLon,
      Value<int>? distance,
      Value<int>? duration,
      Value<DateTime>? startTime,
      Value<DateTime?>? endTime,
      Value<String?>? routeJson,
      Value<double?>? averageSpeed,
      Value<String?>? navigationData,
      Value<bool>? completed}) {
    return RideHistoryCompanion(
      id: id ?? this.id,
      startName: startName ?? this.startName,
      endName: endName ?? this.endName,
      startLat: startLat ?? this.startLat,
      startLon: startLon ?? this.startLon,
      endLat: endLat ?? this.endLat,
      endLon: endLon ?? this.endLon,
      distance: distance ?? this.distance,
      duration: duration ?? this.duration,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      routeJson: routeJson ?? this.routeJson,
      averageSpeed: averageSpeed ?? this.averageSpeed,
      navigationData: navigationData ?? this.navigationData,
      completed: completed ?? this.completed,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startName.present) {
      map['start_name'] = Variable<String>(startName.value);
    }
    if (endName.present) {
      map['end_name'] = Variable<String>(endName.value);
    }
    if (startLat.present) {
      map['start_lat'] = Variable<double>(startLat.value);
    }
    if (startLon.present) {
      map['start_lon'] = Variable<double>(startLon.value);
    }
    if (endLat.present) {
      map['end_lat'] = Variable<double>(endLat.value);
    }
    if (endLon.present) {
      map['end_lon'] = Variable<double>(endLon.value);
    }
    if (distance.present) {
      map['distance'] = Variable<int>(distance.value);
    }
    if (duration.present) {
      map['duration'] = Variable<int>(duration.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<DateTime>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<DateTime>(endTime.value);
    }
    if (routeJson.present) {
      map['route_json'] = Variable<String>(routeJson.value);
    }
    if (averageSpeed.present) {
      map['average_speed'] = Variable<double>(averageSpeed.value);
    }
    if (navigationData.present) {
      map['navigation_data'] = Variable<String>(navigationData.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RideHistoryCompanion(')
          ..write('id: $id, ')
          ..write('startName: $startName, ')
          ..write('endName: $endName, ')
          ..write('startLat: $startLat, ')
          ..write('startLon: $startLon, ')
          ..write('endLat: $endLat, ')
          ..write('endLon: $endLon, ')
          ..write('distance: $distance, ')
          ..write('duration: $duration, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('routeJson: $routeJson, ')
          ..write('averageSpeed: $averageSpeed, ')
          ..write('navigationData: $navigationData, ')
          ..write('completed: $completed')
          ..write(')'))
        .toString();
  }
}

class $SearchHistoryTable extends SearchHistory
    with TableInfo<$SearchHistoryTable, SearchHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SearchHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _queryMeta = const VerificationMeta('query');
  @override
  late final GeneratedColumn<String> query = GeneratedColumn<String>(
      'query', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _resultJsonMeta =
      const VerificationMeta('resultJson');
  @override
  late final GeneratedColumn<String> resultJson = GeneratedColumn<String>(
      'result_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _timestampMeta =
      const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
      'timestamp', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _locationTypeMeta =
      const VerificationMeta('locationType');
  @override
  late final GeneratedColumn<String> locationType = GeneratedColumn<String>(
      'location_type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, query, resultJson, timestamp, locationType, latitude, longitude];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'search_history';
  @override
  VerificationContext validateIntegrity(Insertable<SearchHistoryData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('query')) {
      context.handle(
          _queryMeta, query.isAcceptableOrUnknown(data['query']!, _queryMeta));
    } else if (isInserting) {
      context.missing(_queryMeta);
    }
    if (data.containsKey('result_json')) {
      context.handle(
          _resultJsonMeta,
          resultJson.isAcceptableOrUnknown(
              data['result_json']!, _resultJsonMeta));
    } else if (isInserting) {
      context.missing(_resultJsonMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(_timestampMeta,
          timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta));
    }
    if (data.containsKey('location_type')) {
      context.handle(
          _locationTypeMeta,
          locationType.isAcceptableOrUnknown(
              data['location_type']!, _locationTypeMeta));
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SearchHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SearchHistoryData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      query: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}query'])!,
      resultJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}result_json'])!,
      timestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}timestamp'])!,
      locationType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}location_type']),
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude']),
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude']),
    );
  }

  @override
  $SearchHistoryTable createAlias(String alias) {
    return $SearchHistoryTable(attachedDatabase, alias);
  }
}

class SearchHistoryData extends DataClass
    implements Insertable<SearchHistoryData> {
  final int id;
  final String query;
  final String resultJson;
  final DateTime timestamp;
  final String? locationType;
  final double? latitude;
  final double? longitude;
  const SearchHistoryData(
      {required this.id,
      required this.query,
      required this.resultJson,
      required this.timestamp,
      this.locationType,
      this.latitude,
      this.longitude});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['query'] = Variable<String>(query);
    map['result_json'] = Variable<String>(resultJson);
    map['timestamp'] = Variable<DateTime>(timestamp);
    if (!nullToAbsent || locationType != null) {
      map['location_type'] = Variable<String>(locationType);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    return map;
  }

  SearchHistoryCompanion toCompanion(bool nullToAbsent) {
    return SearchHistoryCompanion(
      id: Value(id),
      query: Value(query),
      resultJson: Value(resultJson),
      timestamp: Value(timestamp),
      locationType: locationType == null && nullToAbsent
          ? const Value.absent()
          : Value(locationType),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
    );
  }

  factory SearchHistoryData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SearchHistoryData(
      id: serializer.fromJson<int>(json['id']),
      query: serializer.fromJson<String>(json['query']),
      resultJson: serializer.fromJson<String>(json['resultJson']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      locationType: serializer.fromJson<String?>(json['locationType']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'query': serializer.toJson<String>(query),
      'resultJson': serializer.toJson<String>(resultJson),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'locationType': serializer.toJson<String?>(locationType),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
    };
  }

  SearchHistoryData copyWith(
          {int? id,
          String? query,
          String? resultJson,
          DateTime? timestamp,
          Value<String?> locationType = const Value.absent(),
          Value<double?> latitude = const Value.absent(),
          Value<double?> longitude = const Value.absent()}) =>
      SearchHistoryData(
        id: id ?? this.id,
        query: query ?? this.query,
        resultJson: resultJson ?? this.resultJson,
        timestamp: timestamp ?? this.timestamp,
        locationType:
            locationType.present ? locationType.value : this.locationType,
        latitude: latitude.present ? latitude.value : this.latitude,
        longitude: longitude.present ? longitude.value : this.longitude,
      );
  SearchHistoryData copyWithCompanion(SearchHistoryCompanion data) {
    return SearchHistoryData(
      id: data.id.present ? data.id.value : this.id,
      query: data.query.present ? data.query.value : this.query,
      resultJson:
          data.resultJson.present ? data.resultJson.value : this.resultJson,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      locationType: data.locationType.present
          ? data.locationType.value
          : this.locationType,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SearchHistoryData(')
          ..write('id: $id, ')
          ..write('query: $query, ')
          ..write('resultJson: $resultJson, ')
          ..write('timestamp: $timestamp, ')
          ..write('locationType: $locationType, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, query, resultJson, timestamp, locationType, latitude, longitude);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SearchHistoryData &&
          other.id == this.id &&
          other.query == this.query &&
          other.resultJson == this.resultJson &&
          other.timestamp == this.timestamp &&
          other.locationType == this.locationType &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude);
}

class SearchHistoryCompanion extends UpdateCompanion<SearchHistoryData> {
  final Value<int> id;
  final Value<String> query;
  final Value<String> resultJson;
  final Value<DateTime> timestamp;
  final Value<String?> locationType;
  final Value<double?> latitude;
  final Value<double?> longitude;
  const SearchHistoryCompanion({
    this.id = const Value.absent(),
    this.query = const Value.absent(),
    this.resultJson = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.locationType = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
  });
  SearchHistoryCompanion.insert({
    this.id = const Value.absent(),
    required String query,
    required String resultJson,
    this.timestamp = const Value.absent(),
    this.locationType = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
  })  : query = Value(query),
        resultJson = Value(resultJson);
  static Insertable<SearchHistoryData> custom({
    Expression<int>? id,
    Expression<String>? query,
    Expression<String>? resultJson,
    Expression<DateTime>? timestamp,
    Expression<String>? locationType,
    Expression<double>? latitude,
    Expression<double>? longitude,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (query != null) 'query': query,
      if (resultJson != null) 'result_json': resultJson,
      if (timestamp != null) 'timestamp': timestamp,
      if (locationType != null) 'location_type': locationType,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
    });
  }

  SearchHistoryCompanion copyWith(
      {Value<int>? id,
      Value<String>? query,
      Value<String>? resultJson,
      Value<DateTime>? timestamp,
      Value<String?>? locationType,
      Value<double?>? latitude,
      Value<double?>? longitude}) {
    return SearchHistoryCompanion(
      id: id ?? this.id,
      query: query ?? this.query,
      resultJson: resultJson ?? this.resultJson,
      timestamp: timestamp ?? this.timestamp,
      locationType: locationType ?? this.locationType,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (query.present) {
      map['query'] = Variable<String>(query.value);
    }
    if (resultJson.present) {
      map['result_json'] = Variable<String>(resultJson.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (locationType.present) {
      map['location_type'] = Variable<String>(locationType.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SearchHistoryCompanion(')
          ..write('id: $id, ')
          ..write('query: $query, ')
          ..write('resultJson: $resultJson, ')
          ..write('timestamp: $timestamp, ')
          ..write('locationType: $locationType, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude')
          ..write(')'))
        .toString();
  }
}

class $BleDevicesTable extends BleDevices
    with TableInfo<$BleDevicesTable, BleDeviceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BleDevicesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _deviceIdMeta =
      const VerificationMeta('deviceId');
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
      'device_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lastConnectedMeta =
      const VerificationMeta('lastConnected');
  @override
  late final GeneratedColumn<DateTime> lastConnected =
      GeneratedColumn<DateTime>('last_connected', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isFavoriteMeta =
      const VerificationMeta('isFavorite');
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
      'is_favorite', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_favorite" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _rssiMeta = const VerificationMeta('rssi');
  @override
  late final GeneratedColumn<int> rssi = GeneratedColumn<int>(
      'rssi', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _serviceUuidMeta =
      const VerificationMeta('serviceUuid');
  @override
  late final GeneratedColumn<String> serviceUuid = GeneratedColumn<String>(
      'service_uuid', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _firstDiscoveredMeta =
      const VerificationMeta('firstDiscovered');
  @override
  late final GeneratedColumn<DateTime> firstDiscovered =
      GeneratedColumn<DateTime>('first_discovered', aliasedName, false,
          type: DriftSqlType.dateTime,
          requiredDuringInsert: false,
          defaultValue: currentDateAndTime);
  static const VerificationMeta _connectionCountMeta =
      const VerificationMeta('connectionCount');
  @override
  late final GeneratedColumn<int> connectionCount = GeneratedColumn<int>(
      'connection_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        deviceId,
        name,
        lastConnected,
        isFavorite,
        rssi,
        serviceUuid,
        firstDiscovered,
        connectionCount
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ble_devices';
  @override
  VerificationContext validateIntegrity(Insertable<BleDeviceData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('device_id')) {
      context.handle(_deviceIdMeta,
          deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta));
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('last_connected')) {
      context.handle(
          _lastConnectedMeta,
          lastConnected.isAcceptableOrUnknown(
              data['last_connected']!, _lastConnectedMeta));
    } else if (isInserting) {
      context.missing(_lastConnectedMeta);
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
          _isFavoriteMeta,
          isFavorite.isAcceptableOrUnknown(
              data['is_favorite']!, _isFavoriteMeta));
    }
    if (data.containsKey('rssi')) {
      context.handle(
          _rssiMeta, rssi.isAcceptableOrUnknown(data['rssi']!, _rssiMeta));
    }
    if (data.containsKey('service_uuid')) {
      context.handle(
          _serviceUuidMeta,
          serviceUuid.isAcceptableOrUnknown(
              data['service_uuid']!, _serviceUuidMeta));
    }
    if (data.containsKey('first_discovered')) {
      context.handle(
          _firstDiscoveredMeta,
          firstDiscovered.isAcceptableOrUnknown(
              data['first_discovered']!, _firstDiscoveredMeta));
    }
    if (data.containsKey('connection_count')) {
      context.handle(
          _connectionCountMeta,
          connectionCount.isAcceptableOrUnknown(
              data['connection_count']!, _connectionCountMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {deviceId};
  @override
  BleDeviceData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BleDeviceData(
      deviceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      lastConnected: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_connected'])!,
      isFavorite: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_favorite'])!,
      rssi: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rssi']),
      serviceUuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}service_uuid']),
      firstDiscovered: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}first_discovered'])!,
      connectionCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}connection_count'])!,
    );
  }

  @override
  $BleDevicesTable createAlias(String alias) {
    return $BleDevicesTable(attachedDatabase, alias);
  }
}

class BleDeviceData extends DataClass implements Insertable<BleDeviceData> {
  final String deviceId;
  final String name;
  final DateTime lastConnected;
  final bool isFavorite;
  final int? rssi;
  final String? serviceUuid;
  final DateTime firstDiscovered;
  final int connectionCount;
  const BleDeviceData(
      {required this.deviceId,
      required this.name,
      required this.lastConnected,
      required this.isFavorite,
      this.rssi,
      this.serviceUuid,
      required this.firstDiscovered,
      required this.connectionCount});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['device_id'] = Variable<String>(deviceId);
    map['name'] = Variable<String>(name);
    map['last_connected'] = Variable<DateTime>(lastConnected);
    map['is_favorite'] = Variable<bool>(isFavorite);
    if (!nullToAbsent || rssi != null) {
      map['rssi'] = Variable<int>(rssi);
    }
    if (!nullToAbsent || serviceUuid != null) {
      map['service_uuid'] = Variable<String>(serviceUuid);
    }
    map['first_discovered'] = Variable<DateTime>(firstDiscovered);
    map['connection_count'] = Variable<int>(connectionCount);
    return map;
  }

  BleDevicesCompanion toCompanion(bool nullToAbsent) {
    return BleDevicesCompanion(
      deviceId: Value(deviceId),
      name: Value(name),
      lastConnected: Value(lastConnected),
      isFavorite: Value(isFavorite),
      rssi: rssi == null && nullToAbsent ? const Value.absent() : Value(rssi),
      serviceUuid: serviceUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(serviceUuid),
      firstDiscovered: Value(firstDiscovered),
      connectionCount: Value(connectionCount),
    );
  }

  factory BleDeviceData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BleDeviceData(
      deviceId: serializer.fromJson<String>(json['deviceId']),
      name: serializer.fromJson<String>(json['name']),
      lastConnected: serializer.fromJson<DateTime>(json['lastConnected']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      rssi: serializer.fromJson<int?>(json['rssi']),
      serviceUuid: serializer.fromJson<String?>(json['serviceUuid']),
      firstDiscovered: serializer.fromJson<DateTime>(json['firstDiscovered']),
      connectionCount: serializer.fromJson<int>(json['connectionCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'deviceId': serializer.toJson<String>(deviceId),
      'name': serializer.toJson<String>(name),
      'lastConnected': serializer.toJson<DateTime>(lastConnected),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'rssi': serializer.toJson<int?>(rssi),
      'serviceUuid': serializer.toJson<String?>(serviceUuid),
      'firstDiscovered': serializer.toJson<DateTime>(firstDiscovered),
      'connectionCount': serializer.toJson<int>(connectionCount),
    };
  }

  BleDeviceData copyWith(
          {String? deviceId,
          String? name,
          DateTime? lastConnected,
          bool? isFavorite,
          Value<int?> rssi = const Value.absent(),
          Value<String?> serviceUuid = const Value.absent(),
          DateTime? firstDiscovered,
          int? connectionCount}) =>
      BleDeviceData(
        deviceId: deviceId ?? this.deviceId,
        name: name ?? this.name,
        lastConnected: lastConnected ?? this.lastConnected,
        isFavorite: isFavorite ?? this.isFavorite,
        rssi: rssi.present ? rssi.value : this.rssi,
        serviceUuid: serviceUuid.present ? serviceUuid.value : this.serviceUuid,
        firstDiscovered: firstDiscovered ?? this.firstDiscovered,
        connectionCount: connectionCount ?? this.connectionCount,
      );
  BleDeviceData copyWithCompanion(BleDevicesCompanion data) {
    return BleDeviceData(
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      name: data.name.present ? data.name.value : this.name,
      lastConnected: data.lastConnected.present
          ? data.lastConnected.value
          : this.lastConnected,
      isFavorite:
          data.isFavorite.present ? data.isFavorite.value : this.isFavorite,
      rssi: data.rssi.present ? data.rssi.value : this.rssi,
      serviceUuid:
          data.serviceUuid.present ? data.serviceUuid.value : this.serviceUuid,
      firstDiscovered: data.firstDiscovered.present
          ? data.firstDiscovered.value
          : this.firstDiscovered,
      connectionCount: data.connectionCount.present
          ? data.connectionCount.value
          : this.connectionCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BleDeviceData(')
          ..write('deviceId: $deviceId, ')
          ..write('name: $name, ')
          ..write('lastConnected: $lastConnected, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('rssi: $rssi, ')
          ..write('serviceUuid: $serviceUuid, ')
          ..write('firstDiscovered: $firstDiscovered, ')
          ..write('connectionCount: $connectionCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(deviceId, name, lastConnected, isFavorite,
      rssi, serviceUuid, firstDiscovered, connectionCount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BleDeviceData &&
          other.deviceId == this.deviceId &&
          other.name == this.name &&
          other.lastConnected == this.lastConnected &&
          other.isFavorite == this.isFavorite &&
          other.rssi == this.rssi &&
          other.serviceUuid == this.serviceUuid &&
          other.firstDiscovered == this.firstDiscovered &&
          other.connectionCount == this.connectionCount);
}

class BleDevicesCompanion extends UpdateCompanion<BleDeviceData> {
  final Value<String> deviceId;
  final Value<String> name;
  final Value<DateTime> lastConnected;
  final Value<bool> isFavorite;
  final Value<int?> rssi;
  final Value<String?> serviceUuid;
  final Value<DateTime> firstDiscovered;
  final Value<int> connectionCount;
  final Value<int> rowid;
  const BleDevicesCompanion({
    this.deviceId = const Value.absent(),
    this.name = const Value.absent(),
    this.lastConnected = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.rssi = const Value.absent(),
    this.serviceUuid = const Value.absent(),
    this.firstDiscovered = const Value.absent(),
    this.connectionCount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BleDevicesCompanion.insert({
    required String deviceId,
    required String name,
    required DateTime lastConnected,
    this.isFavorite = const Value.absent(),
    this.rssi = const Value.absent(),
    this.serviceUuid = const Value.absent(),
    this.firstDiscovered = const Value.absent(),
    this.connectionCount = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : deviceId = Value(deviceId),
        name = Value(name),
        lastConnected = Value(lastConnected);
  static Insertable<BleDeviceData> custom({
    Expression<String>? deviceId,
    Expression<String>? name,
    Expression<DateTime>? lastConnected,
    Expression<bool>? isFavorite,
    Expression<int>? rssi,
    Expression<String>? serviceUuid,
    Expression<DateTime>? firstDiscovered,
    Expression<int>? connectionCount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (deviceId != null) 'device_id': deviceId,
      if (name != null) 'name': name,
      if (lastConnected != null) 'last_connected': lastConnected,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (rssi != null) 'rssi': rssi,
      if (serviceUuid != null) 'service_uuid': serviceUuid,
      if (firstDiscovered != null) 'first_discovered': firstDiscovered,
      if (connectionCount != null) 'connection_count': connectionCount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BleDevicesCompanion copyWith(
      {Value<String>? deviceId,
      Value<String>? name,
      Value<DateTime>? lastConnected,
      Value<bool>? isFavorite,
      Value<int?>? rssi,
      Value<String?>? serviceUuid,
      Value<DateTime>? firstDiscovered,
      Value<int>? connectionCount,
      Value<int>? rowid}) {
    return BleDevicesCompanion(
      deviceId: deviceId ?? this.deviceId,
      name: name ?? this.name,
      lastConnected: lastConnected ?? this.lastConnected,
      isFavorite: isFavorite ?? this.isFavorite,
      rssi: rssi ?? this.rssi,
      serviceUuid: serviceUuid ?? this.serviceUuid,
      firstDiscovered: firstDiscovered ?? this.firstDiscovered,
      connectionCount: connectionCount ?? this.connectionCount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (lastConnected.present) {
      map['last_connected'] = Variable<DateTime>(lastConnected.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (rssi.present) {
      map['rssi'] = Variable<int>(rssi.value);
    }
    if (serviceUuid.present) {
      map['service_uuid'] = Variable<String>(serviceUuid.value);
    }
    if (firstDiscovered.present) {
      map['first_discovered'] = Variable<DateTime>(firstDiscovered.value);
    }
    if (connectionCount.present) {
      map['connection_count'] = Variable<int>(connectionCount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BleDevicesCompanion(')
          ..write('deviceId: $deviceId, ')
          ..write('name: $name, ')
          ..write('lastConnected: $lastConnected, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('rssi: $rssi, ')
          ..write('serviceUuid: $serviceUuid, ')
          ..write('firstDiscovered: $firstDiscovered, ')
          ..write('connectionCount: $connectionCount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings
    with TableInfo<$SettingsTable, SettingsData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [key, value, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(Insertable<SettingsData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SettingsData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingsData(
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class SettingsData extends DataClass implements Insertable<SettingsData> {
  final String key;
  final String value;
  final DateTime updatedAt;
  const SettingsData(
      {required this.key, required this.value, required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      key: Value(key),
      value: Value(value),
      updatedAt: Value(updatedAt),
    );
  }

  factory SettingsData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingsData(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SettingsData copyWith({String? key, String? value, DateTime? updatedAt}) =>
      SettingsData(
        key: key ?? this.key,
        value: value ?? this.value,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  SettingsData copyWithCompanion(SettingsCompanion data) {
    return SettingsData(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingsData(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingsData &&
          other.key == this.key &&
          other.value == this.value &&
          other.updatedAt == this.updatedAt);
}

class SettingsCompanion extends UpdateCompanion<SettingsData> {
  final Value<String> key;
  final Value<String> value;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    required String value,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : key = Value(key),
        value = Value(value);
  static Insertable<SettingsData> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith(
      {Value<String>? key,
      Value<String>? value,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return SettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedRoutesTable extends CachedRoutes
    with TableInfo<$CachedRoutesTable, CachedRouteData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedRoutesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _startLatMeta =
      const VerificationMeta('startLat');
  @override
  late final GeneratedColumn<double> startLat = GeneratedColumn<double>(
      'start_lat', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _startLonMeta =
      const VerificationMeta('startLon');
  @override
  late final GeneratedColumn<double> startLon = GeneratedColumn<double>(
      'start_lon', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _endLatMeta = const VerificationMeta('endLat');
  @override
  late final GeneratedColumn<double> endLat = GeneratedColumn<double>(
      'end_lat', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _endLonMeta = const VerificationMeta('endLon');
  @override
  late final GeneratedColumn<double> endLon = GeneratedColumn<double>(
      'end_lon', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _profileMeta =
      const VerificationMeta('profile');
  @override
  late final GeneratedColumn<String> profile = GeneratedColumn<String>(
      'profile', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('driving'));
  static const VerificationMeta _polylineMeta =
      const VerificationMeta('polyline');
  @override
  late final GeneratedColumn<String> polyline = GeneratedColumn<String>(
      'polyline', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _distanceMeta =
      const VerificationMeta('distance');
  @override
  late final GeneratedColumn<int> distance = GeneratedColumn<int>(
      'distance', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _durationMeta =
      const VerificationMeta('duration');
  @override
  late final GeneratedColumn<int> duration = GeneratedColumn<int>(
      'duration', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _instructionsJsonMeta =
      const VerificationMeta('instructionsJson');
  @override
  late final GeneratedColumn<String> instructionsJson = GeneratedColumn<String>(
      'instructions_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _expiresAtMeta =
      const VerificationMeta('expiresAt');
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
      'expires_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _accessCountMeta =
      const VerificationMeta('accessCount');
  @override
  late final GeneratedColumn<int> accessCount = GeneratedColumn<int>(
      'access_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastAccessedMeta =
      const VerificationMeta('lastAccessed');
  @override
  late final GeneratedColumn<DateTime> lastAccessed = GeneratedColumn<DateTime>(
      'last_accessed', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        startLat,
        startLon,
        endLat,
        endLon,
        profile,
        polyline,
        distance,
        duration,
        instructionsJson,
        createdAt,
        expiresAt,
        accessCount,
        lastAccessed
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_routes';
  @override
  VerificationContext validateIntegrity(Insertable<CachedRouteData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('start_lat')) {
      context.handle(_startLatMeta,
          startLat.isAcceptableOrUnknown(data['start_lat']!, _startLatMeta));
    } else if (isInserting) {
      context.missing(_startLatMeta);
    }
    if (data.containsKey('start_lon')) {
      context.handle(_startLonMeta,
          startLon.isAcceptableOrUnknown(data['start_lon']!, _startLonMeta));
    } else if (isInserting) {
      context.missing(_startLonMeta);
    }
    if (data.containsKey('end_lat')) {
      context.handle(_endLatMeta,
          endLat.isAcceptableOrUnknown(data['end_lat']!, _endLatMeta));
    } else if (isInserting) {
      context.missing(_endLatMeta);
    }
    if (data.containsKey('end_lon')) {
      context.handle(_endLonMeta,
          endLon.isAcceptableOrUnknown(data['end_lon']!, _endLonMeta));
    } else if (isInserting) {
      context.missing(_endLonMeta);
    }
    if (data.containsKey('profile')) {
      context.handle(_profileMeta,
          profile.isAcceptableOrUnknown(data['profile']!, _profileMeta));
    }
    if (data.containsKey('polyline')) {
      context.handle(_polylineMeta,
          polyline.isAcceptableOrUnknown(data['polyline']!, _polylineMeta));
    } else if (isInserting) {
      context.missing(_polylineMeta);
    }
    if (data.containsKey('distance')) {
      context.handle(_distanceMeta,
          distance.isAcceptableOrUnknown(data['distance']!, _distanceMeta));
    } else if (isInserting) {
      context.missing(_distanceMeta);
    }
    if (data.containsKey('duration')) {
      context.handle(_durationMeta,
          duration.isAcceptableOrUnknown(data['duration']!, _durationMeta));
    } else if (isInserting) {
      context.missing(_durationMeta);
    }
    if (data.containsKey('instructions_json')) {
      context.handle(
          _instructionsJsonMeta,
          instructionsJson.isAcceptableOrUnknown(
              data['instructions_json']!, _instructionsJsonMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('expires_at')) {
      context.handle(_expiresAtMeta,
          expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta));
    } else if (isInserting) {
      context.missing(_expiresAtMeta);
    }
    if (data.containsKey('access_count')) {
      context.handle(
          _accessCountMeta,
          accessCount.isAcceptableOrUnknown(
              data['access_count']!, _accessCountMeta));
    }
    if (data.containsKey('last_accessed')) {
      context.handle(
          _lastAccessedMeta,
          lastAccessed.isAcceptableOrUnknown(
              data['last_accessed']!, _lastAccessedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  CachedRouteData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedRouteData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      startLat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}start_lat'])!,
      startLon: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}start_lon'])!,
      endLat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}end_lat'])!,
      endLon: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}end_lon'])!,
      profile: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile'])!,
      polyline: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}polyline'])!,
      distance: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}distance'])!,
      duration: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration'])!,
      instructionsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}instructions_json']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      expiresAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}expires_at'])!,
      accessCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}access_count'])!,
      lastAccessed: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_accessed']),
    );
  }

  @override
  $CachedRoutesTable createAlias(String alias) {
    return $CachedRoutesTable(attachedDatabase, alias);
  }
}

class CachedRouteData extends DataClass implements Insertable<CachedRouteData> {
  final String id;
  final double startLat;
  final double startLon;
  final double endLat;
  final double endLon;
  final String profile;
  final String polyline;
  final int distance;
  final int duration;
  final String? instructionsJson;
  final DateTime createdAt;
  final DateTime expiresAt;
  final int accessCount;
  final DateTime? lastAccessed;
  const CachedRouteData(
      {required this.id,
      required this.startLat,
      required this.startLon,
      required this.endLat,
      required this.endLon,
      required this.profile,
      required this.polyline,
      required this.distance,
      required this.duration,
      this.instructionsJson,
      required this.createdAt,
      required this.expiresAt,
      required this.accessCount,
      this.lastAccessed});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['start_lat'] = Variable<double>(startLat);
    map['start_lon'] = Variable<double>(startLon);
    map['end_lat'] = Variable<double>(endLat);
    map['end_lon'] = Variable<double>(endLon);
    map['profile'] = Variable<String>(profile);
    map['polyline'] = Variable<String>(polyline);
    map['distance'] = Variable<int>(distance);
    map['duration'] = Variable<int>(duration);
    if (!nullToAbsent || instructionsJson != null) {
      map['instructions_json'] = Variable<String>(instructionsJson);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['expires_at'] = Variable<DateTime>(expiresAt);
    map['access_count'] = Variable<int>(accessCount);
    if (!nullToAbsent || lastAccessed != null) {
      map['last_accessed'] = Variable<DateTime>(lastAccessed);
    }
    return map;
  }

  CachedRoutesCompanion toCompanion(bool nullToAbsent) {
    return CachedRoutesCompanion(
      id: Value(id),
      startLat: Value(startLat),
      startLon: Value(startLon),
      endLat: Value(endLat),
      endLon: Value(endLon),
      profile: Value(profile),
      polyline: Value(polyline),
      distance: Value(distance),
      duration: Value(duration),
      instructionsJson: instructionsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(instructionsJson),
      createdAt: Value(createdAt),
      expiresAt: Value(expiresAt),
      accessCount: Value(accessCount),
      lastAccessed: lastAccessed == null && nullToAbsent
          ? const Value.absent()
          : Value(lastAccessed),
    );
  }

  factory CachedRouteData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedRouteData(
      id: serializer.fromJson<String>(json['id']),
      startLat: serializer.fromJson<double>(json['startLat']),
      startLon: serializer.fromJson<double>(json['startLon']),
      endLat: serializer.fromJson<double>(json['endLat']),
      endLon: serializer.fromJson<double>(json['endLon']),
      profile: serializer.fromJson<String>(json['profile']),
      polyline: serializer.fromJson<String>(json['polyline']),
      distance: serializer.fromJson<int>(json['distance']),
      duration: serializer.fromJson<int>(json['duration']),
      instructionsJson: serializer.fromJson<String?>(json['instructionsJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      expiresAt: serializer.fromJson<DateTime>(json['expiresAt']),
      accessCount: serializer.fromJson<int>(json['accessCount']),
      lastAccessed: serializer.fromJson<DateTime?>(json['lastAccessed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'startLat': serializer.toJson<double>(startLat),
      'startLon': serializer.toJson<double>(startLon),
      'endLat': serializer.toJson<double>(endLat),
      'endLon': serializer.toJson<double>(endLon),
      'profile': serializer.toJson<String>(profile),
      'polyline': serializer.toJson<String>(polyline),
      'distance': serializer.toJson<int>(distance),
      'duration': serializer.toJson<int>(duration),
      'instructionsJson': serializer.toJson<String?>(instructionsJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'expiresAt': serializer.toJson<DateTime>(expiresAt),
      'accessCount': serializer.toJson<int>(accessCount),
      'lastAccessed': serializer.toJson<DateTime?>(lastAccessed),
    };
  }

  CachedRouteData copyWith(
          {String? id,
          double? startLat,
          double? startLon,
          double? endLat,
          double? endLon,
          String? profile,
          String? polyline,
          int? distance,
          int? duration,
          Value<String?> instructionsJson = const Value.absent(),
          DateTime? createdAt,
          DateTime? expiresAt,
          int? accessCount,
          Value<DateTime?> lastAccessed = const Value.absent()}) =>
      CachedRouteData(
        id: id ?? this.id,
        startLat: startLat ?? this.startLat,
        startLon: startLon ?? this.startLon,
        endLat: endLat ?? this.endLat,
        endLon: endLon ?? this.endLon,
        profile: profile ?? this.profile,
        polyline: polyline ?? this.polyline,
        distance: distance ?? this.distance,
        duration: duration ?? this.duration,
        instructionsJson: instructionsJson.present
            ? instructionsJson.value
            : this.instructionsJson,
        createdAt: createdAt ?? this.createdAt,
        expiresAt: expiresAt ?? this.expiresAt,
        accessCount: accessCount ?? this.accessCount,
        lastAccessed:
            lastAccessed.present ? lastAccessed.value : this.lastAccessed,
      );
  CachedRouteData copyWithCompanion(CachedRoutesCompanion data) {
    return CachedRouteData(
      id: data.id.present ? data.id.value : this.id,
      startLat: data.startLat.present ? data.startLat.value : this.startLat,
      startLon: data.startLon.present ? data.startLon.value : this.startLon,
      endLat: data.endLat.present ? data.endLat.value : this.endLat,
      endLon: data.endLon.present ? data.endLon.value : this.endLon,
      profile: data.profile.present ? data.profile.value : this.profile,
      polyline: data.polyline.present ? data.polyline.value : this.polyline,
      distance: data.distance.present ? data.distance.value : this.distance,
      duration: data.duration.present ? data.duration.value : this.duration,
      instructionsJson: data.instructionsJson.present
          ? data.instructionsJson.value
          : this.instructionsJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
      accessCount:
          data.accessCount.present ? data.accessCount.value : this.accessCount,
      lastAccessed: data.lastAccessed.present
          ? data.lastAccessed.value
          : this.lastAccessed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedRouteData(')
          ..write('id: $id, ')
          ..write('startLat: $startLat, ')
          ..write('startLon: $startLon, ')
          ..write('endLat: $endLat, ')
          ..write('endLon: $endLon, ')
          ..write('profile: $profile, ')
          ..write('polyline: $polyline, ')
          ..write('distance: $distance, ')
          ..write('duration: $duration, ')
          ..write('instructionsJson: $instructionsJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('accessCount: $accessCount, ')
          ..write('lastAccessed: $lastAccessed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      startLat,
      startLon,
      endLat,
      endLon,
      profile,
      polyline,
      distance,
      duration,
      instructionsJson,
      createdAt,
      expiresAt,
      accessCount,
      lastAccessed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedRouteData &&
          other.id == this.id &&
          other.startLat == this.startLat &&
          other.startLon == this.startLon &&
          other.endLat == this.endLat &&
          other.endLon == this.endLon &&
          other.profile == this.profile &&
          other.polyline == this.polyline &&
          other.distance == this.distance &&
          other.duration == this.duration &&
          other.instructionsJson == this.instructionsJson &&
          other.createdAt == this.createdAt &&
          other.expiresAt == this.expiresAt &&
          other.accessCount == this.accessCount &&
          other.lastAccessed == this.lastAccessed);
}

class CachedRoutesCompanion extends UpdateCompanion<CachedRouteData> {
  final Value<String> id;
  final Value<double> startLat;
  final Value<double> startLon;
  final Value<double> endLat;
  final Value<double> endLon;
  final Value<String> profile;
  final Value<String> polyline;
  final Value<int> distance;
  final Value<int> duration;
  final Value<String?> instructionsJson;
  final Value<DateTime> createdAt;
  final Value<DateTime> expiresAt;
  final Value<int> accessCount;
  final Value<DateTime?> lastAccessed;
  final Value<int> rowid;
  const CachedRoutesCompanion({
    this.id = const Value.absent(),
    this.startLat = const Value.absent(),
    this.startLon = const Value.absent(),
    this.endLat = const Value.absent(),
    this.endLon = const Value.absent(),
    this.profile = const Value.absent(),
    this.polyline = const Value.absent(),
    this.distance = const Value.absent(),
    this.duration = const Value.absent(),
    this.instructionsJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.accessCount = const Value.absent(),
    this.lastAccessed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedRoutesCompanion.insert({
    required String id,
    required double startLat,
    required double startLon,
    required double endLat,
    required double endLon,
    this.profile = const Value.absent(),
    required String polyline,
    required int distance,
    required int duration,
    this.instructionsJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    required DateTime expiresAt,
    this.accessCount = const Value.absent(),
    this.lastAccessed = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        startLat = Value(startLat),
        startLon = Value(startLon),
        endLat = Value(endLat),
        endLon = Value(endLon),
        polyline = Value(polyline),
        distance = Value(distance),
        duration = Value(duration),
        expiresAt = Value(expiresAt);
  static Insertable<CachedRouteData> custom({
    Expression<String>? id,
    Expression<double>? startLat,
    Expression<double>? startLon,
    Expression<double>? endLat,
    Expression<double>? endLon,
    Expression<String>? profile,
    Expression<String>? polyline,
    Expression<int>? distance,
    Expression<int>? duration,
    Expression<String>? instructionsJson,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? expiresAt,
    Expression<int>? accessCount,
    Expression<DateTime>? lastAccessed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startLat != null) 'start_lat': startLat,
      if (startLon != null) 'start_lon': startLon,
      if (endLat != null) 'end_lat': endLat,
      if (endLon != null) 'end_lon': endLon,
      if (profile != null) 'profile': profile,
      if (polyline != null) 'polyline': polyline,
      if (distance != null) 'distance': distance,
      if (duration != null) 'duration': duration,
      if (instructionsJson != null) 'instructions_json': instructionsJson,
      if (createdAt != null) 'created_at': createdAt,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (accessCount != null) 'access_count': accessCount,
      if (lastAccessed != null) 'last_accessed': lastAccessed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedRoutesCompanion copyWith(
      {Value<String>? id,
      Value<double>? startLat,
      Value<double>? startLon,
      Value<double>? endLat,
      Value<double>? endLon,
      Value<String>? profile,
      Value<String>? polyline,
      Value<int>? distance,
      Value<int>? duration,
      Value<String?>? instructionsJson,
      Value<DateTime>? createdAt,
      Value<DateTime>? expiresAt,
      Value<int>? accessCount,
      Value<DateTime?>? lastAccessed,
      Value<int>? rowid}) {
    return CachedRoutesCompanion(
      id: id ?? this.id,
      startLat: startLat ?? this.startLat,
      startLon: startLon ?? this.startLon,
      endLat: endLat ?? this.endLat,
      endLon: endLon ?? this.endLon,
      profile: profile ?? this.profile,
      polyline: polyline ?? this.polyline,
      distance: distance ?? this.distance,
      duration: duration ?? this.duration,
      instructionsJson: instructionsJson ?? this.instructionsJson,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      accessCount: accessCount ?? this.accessCount,
      lastAccessed: lastAccessed ?? this.lastAccessed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (startLat.present) {
      map['start_lat'] = Variable<double>(startLat.value);
    }
    if (startLon.present) {
      map['start_lon'] = Variable<double>(startLon.value);
    }
    if (endLat.present) {
      map['end_lat'] = Variable<double>(endLat.value);
    }
    if (endLon.present) {
      map['end_lon'] = Variable<double>(endLon.value);
    }
    if (profile.present) {
      map['profile'] = Variable<String>(profile.value);
    }
    if (polyline.present) {
      map['polyline'] = Variable<String>(polyline.value);
    }
    if (distance.present) {
      map['distance'] = Variable<int>(distance.value);
    }
    if (duration.present) {
      map['duration'] = Variable<int>(duration.value);
    }
    if (instructionsJson.present) {
      map['instructions_json'] = Variable<String>(instructionsJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (accessCount.present) {
      map['access_count'] = Variable<int>(accessCount.value);
    }
    if (lastAccessed.present) {
      map['last_accessed'] = Variable<DateTime>(lastAccessed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedRoutesCompanion(')
          ..write('id: $id, ')
          ..write('startLat: $startLat, ')
          ..write('startLon: $startLon, ')
          ..write('endLat: $endLat, ')
          ..write('endLon: $endLon, ')
          ..write('profile: $profile, ')
          ..write('polyline: $polyline, ')
          ..write('distance: $distance, ')
          ..write('duration: $duration, ')
          ..write('instructionsJson: $instructionsJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('accessCount: $accessCount, ')
          ..write('lastAccessed: $lastAccessed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FavoritesTable favorites = $FavoritesTable(this);
  late final $RideHistoryTable rideHistory = $RideHistoryTable(this);
  late final $SearchHistoryTable searchHistory = $SearchHistoryTable(this);
  late final $BleDevicesTable bleDevices = $BleDevicesTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final $CachedRoutesTable cachedRoutes = $CachedRoutesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        favorites,
        rideHistory,
        searchHistory,
        bleDevices,
        settings,
        cachedRoutes
      ];
}

typedef $$FavoritesTableCreateCompanionBuilder = FavoritesCompanion Function({
  Value<int> id,
  required String name,
  required String address,
  required double latitude,
  required double longitude,
  Value<String> type,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> notes,
});
typedef $$FavoritesTableUpdateCompanionBuilder = FavoritesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> address,
  Value<double> latitude,
  Value<double> longitude,
  Value<String> type,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> notes,
});

class $$FavoritesTableFilterComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));
}

class $$FavoritesTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));
}

class $$FavoritesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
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

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$FavoritesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FavoritesTable,
    FavoriteData,
    $$FavoritesTableFilterComposer,
    $$FavoritesTableOrderingComposer,
    $$FavoritesTableAnnotationComposer,
    $$FavoritesTableCreateCompanionBuilder,
    $$FavoritesTableUpdateCompanionBuilder,
    (
      FavoriteData,
      BaseReferences<_$AppDatabase, $FavoritesTable, FavoriteData>
    ),
    FavoriteData,
    PrefetchHooks Function()> {
  $$FavoritesTableTableManager(_$AppDatabase db, $FavoritesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoritesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoritesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoritesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> address = const Value.absent(),
            Value<double> latitude = const Value.absent(),
            Value<double> longitude = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> notes = const Value.absent(),
          }) =>
              FavoritesCompanion(
            id: id,
            name: name,
            address: address,
            latitude: latitude,
            longitude: longitude,
            type: type,
            createdAt: createdAt,
            updatedAt: updatedAt,
            notes: notes,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String address,
            required double latitude,
            required double longitude,
            Value<String> type = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> notes = const Value.absent(),
          }) =>
              FavoritesCompanion.insert(
            id: id,
            name: name,
            address: address,
            latitude: latitude,
            longitude: longitude,
            type: type,
            createdAt: createdAt,
            updatedAt: updatedAt,
            notes: notes,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FavoritesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FavoritesTable,
    FavoriteData,
    $$FavoritesTableFilterComposer,
    $$FavoritesTableOrderingComposer,
    $$FavoritesTableAnnotationComposer,
    $$FavoritesTableCreateCompanionBuilder,
    $$FavoritesTableUpdateCompanionBuilder,
    (
      FavoriteData,
      BaseReferences<_$AppDatabase, $FavoritesTable, FavoriteData>
    ),
    FavoriteData,
    PrefetchHooks Function()>;
typedef $$RideHistoryTableCreateCompanionBuilder = RideHistoryCompanion
    Function({
  Value<int> id,
  required String startName,
  required String endName,
  required double startLat,
  required double startLon,
  required double endLat,
  required double endLon,
  required int distance,
  required int duration,
  required DateTime startTime,
  Value<DateTime?> endTime,
  Value<String?> routeJson,
  Value<double?> averageSpeed,
  Value<String?> navigationData,
  Value<bool> completed,
});
typedef $$RideHistoryTableUpdateCompanionBuilder = RideHistoryCompanion
    Function({
  Value<int> id,
  Value<String> startName,
  Value<String> endName,
  Value<double> startLat,
  Value<double> startLon,
  Value<double> endLat,
  Value<double> endLon,
  Value<int> distance,
  Value<int> duration,
  Value<DateTime> startTime,
  Value<DateTime?> endTime,
  Value<String?> routeJson,
  Value<double?> averageSpeed,
  Value<String?> navigationData,
  Value<bool> completed,
});

class $$RideHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $RideHistoryTable> {
  $$RideHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get startName => $composableBuilder(
      column: $table.startName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get endName => $composableBuilder(
      column: $table.endName, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get startLat => $composableBuilder(
      column: $table.startLat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get startLon => $composableBuilder(
      column: $table.startLon, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get endLat => $composableBuilder(
      column: $table.endLat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get endLon => $composableBuilder(
      column: $table.endLon, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get distance => $composableBuilder(
      column: $table.distance, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get duration => $composableBuilder(
      column: $table.duration, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startTime => $composableBuilder(
      column: $table.startTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endTime => $composableBuilder(
      column: $table.endTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get routeJson => $composableBuilder(
      column: $table.routeJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get averageSpeed => $composableBuilder(
      column: $table.averageSpeed, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get navigationData => $composableBuilder(
      column: $table.navigationData,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get completed => $composableBuilder(
      column: $table.completed, builder: (column) => ColumnFilters(column));
}

class $$RideHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $RideHistoryTable> {
  $$RideHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get startName => $composableBuilder(
      column: $table.startName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get endName => $composableBuilder(
      column: $table.endName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get startLat => $composableBuilder(
      column: $table.startLat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get startLon => $composableBuilder(
      column: $table.startLon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get endLat => $composableBuilder(
      column: $table.endLat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get endLon => $composableBuilder(
      column: $table.endLon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get distance => $composableBuilder(
      column: $table.distance, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get duration => $composableBuilder(
      column: $table.duration, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startTime => $composableBuilder(
      column: $table.startTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endTime => $composableBuilder(
      column: $table.endTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get routeJson => $composableBuilder(
      column: $table.routeJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get averageSpeed => $composableBuilder(
      column: $table.averageSpeed,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get navigationData => $composableBuilder(
      column: $table.navigationData,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get completed => $composableBuilder(
      column: $table.completed, builder: (column) => ColumnOrderings(column));
}

class $$RideHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $RideHistoryTable> {
  $$RideHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get startName =>
      $composableBuilder(column: $table.startName, builder: (column) => column);

  GeneratedColumn<String> get endName =>
      $composableBuilder(column: $table.endName, builder: (column) => column);

  GeneratedColumn<double> get startLat =>
      $composableBuilder(column: $table.startLat, builder: (column) => column);

  GeneratedColumn<double> get startLon =>
      $composableBuilder(column: $table.startLon, builder: (column) => column);

  GeneratedColumn<double> get endLat =>
      $composableBuilder(column: $table.endLat, builder: (column) => column);

  GeneratedColumn<double> get endLon =>
      $composableBuilder(column: $table.endLon, builder: (column) => column);

  GeneratedColumn<int> get distance =>
      $composableBuilder(column: $table.distance, builder: (column) => column);

  GeneratedColumn<int> get duration =>
      $composableBuilder(column: $table.duration, builder: (column) => column);

  GeneratedColumn<DateTime> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<DateTime> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<String> get routeJson =>
      $composableBuilder(column: $table.routeJson, builder: (column) => column);

  GeneratedColumn<double> get averageSpeed => $composableBuilder(
      column: $table.averageSpeed, builder: (column) => column);

  GeneratedColumn<String> get navigationData => $composableBuilder(
      column: $table.navigationData, builder: (column) => column);

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);
}

class $$RideHistoryTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RideHistoryTable,
    RideData,
    $$RideHistoryTableFilterComposer,
    $$RideHistoryTableOrderingComposer,
    $$RideHistoryTableAnnotationComposer,
    $$RideHistoryTableCreateCompanionBuilder,
    $$RideHistoryTableUpdateCompanionBuilder,
    (RideData, BaseReferences<_$AppDatabase, $RideHistoryTable, RideData>),
    RideData,
    PrefetchHooks Function()> {
  $$RideHistoryTableTableManager(_$AppDatabase db, $RideHistoryTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RideHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RideHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RideHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> startName = const Value.absent(),
            Value<String> endName = const Value.absent(),
            Value<double> startLat = const Value.absent(),
            Value<double> startLon = const Value.absent(),
            Value<double> endLat = const Value.absent(),
            Value<double> endLon = const Value.absent(),
            Value<int> distance = const Value.absent(),
            Value<int> duration = const Value.absent(),
            Value<DateTime> startTime = const Value.absent(),
            Value<DateTime?> endTime = const Value.absent(),
            Value<String?> routeJson = const Value.absent(),
            Value<double?> averageSpeed = const Value.absent(),
            Value<String?> navigationData = const Value.absent(),
            Value<bool> completed = const Value.absent(),
          }) =>
              RideHistoryCompanion(
            id: id,
            startName: startName,
            endName: endName,
            startLat: startLat,
            startLon: startLon,
            endLat: endLat,
            endLon: endLon,
            distance: distance,
            duration: duration,
            startTime: startTime,
            endTime: endTime,
            routeJson: routeJson,
            averageSpeed: averageSpeed,
            navigationData: navigationData,
            completed: completed,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String startName,
            required String endName,
            required double startLat,
            required double startLon,
            required double endLat,
            required double endLon,
            required int distance,
            required int duration,
            required DateTime startTime,
            Value<DateTime?> endTime = const Value.absent(),
            Value<String?> routeJson = const Value.absent(),
            Value<double?> averageSpeed = const Value.absent(),
            Value<String?> navigationData = const Value.absent(),
            Value<bool> completed = const Value.absent(),
          }) =>
              RideHistoryCompanion.insert(
            id: id,
            startName: startName,
            endName: endName,
            startLat: startLat,
            startLon: startLon,
            endLat: endLat,
            endLon: endLon,
            distance: distance,
            duration: duration,
            startTime: startTime,
            endTime: endTime,
            routeJson: routeJson,
            averageSpeed: averageSpeed,
            navigationData: navigationData,
            completed: completed,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$RideHistoryTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RideHistoryTable,
    RideData,
    $$RideHistoryTableFilterComposer,
    $$RideHistoryTableOrderingComposer,
    $$RideHistoryTableAnnotationComposer,
    $$RideHistoryTableCreateCompanionBuilder,
    $$RideHistoryTableUpdateCompanionBuilder,
    (RideData, BaseReferences<_$AppDatabase, $RideHistoryTable, RideData>),
    RideData,
    PrefetchHooks Function()>;
typedef $$SearchHistoryTableCreateCompanionBuilder = SearchHistoryCompanion
    Function({
  Value<int> id,
  required String query,
  required String resultJson,
  Value<DateTime> timestamp,
  Value<String?> locationType,
  Value<double?> latitude,
  Value<double?> longitude,
});
typedef $$SearchHistoryTableUpdateCompanionBuilder = SearchHistoryCompanion
    Function({
  Value<int> id,
  Value<String> query,
  Value<String> resultJson,
  Value<DateTime> timestamp,
  Value<String?> locationType,
  Value<double?> latitude,
  Value<double?> longitude,
});

class $$SearchHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $SearchHistoryTable> {
  $$SearchHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get query => $composableBuilder(
      column: $table.query, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get resultJson => $composableBuilder(
      column: $table.resultJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get locationType => $composableBuilder(
      column: $table.locationType, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));
}

class $$SearchHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $SearchHistoryTable> {
  $$SearchHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get query => $composableBuilder(
      column: $table.query, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get resultJson => $composableBuilder(
      column: $table.resultJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get locationType => $composableBuilder(
      column: $table.locationType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));
}

class $$SearchHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $SearchHistoryTable> {
  $$SearchHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get query =>
      $composableBuilder(column: $table.query, builder: (column) => column);

  GeneratedColumn<String> get resultJson => $composableBuilder(
      column: $table.resultJson, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get locationType => $composableBuilder(
      column: $table.locationType, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);
}

class $$SearchHistoryTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SearchHistoryTable,
    SearchHistoryData,
    $$SearchHistoryTableFilterComposer,
    $$SearchHistoryTableOrderingComposer,
    $$SearchHistoryTableAnnotationComposer,
    $$SearchHistoryTableCreateCompanionBuilder,
    $$SearchHistoryTableUpdateCompanionBuilder,
    (
      SearchHistoryData,
      BaseReferences<_$AppDatabase, $SearchHistoryTable, SearchHistoryData>
    ),
    SearchHistoryData,
    PrefetchHooks Function()> {
  $$SearchHistoryTableTableManager(_$AppDatabase db, $SearchHistoryTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SearchHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SearchHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SearchHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> query = const Value.absent(),
            Value<String> resultJson = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<String?> locationType = const Value.absent(),
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
          }) =>
              SearchHistoryCompanion(
            id: id,
            query: query,
            resultJson: resultJson,
            timestamp: timestamp,
            locationType: locationType,
            latitude: latitude,
            longitude: longitude,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String query,
            required String resultJson,
            Value<DateTime> timestamp = const Value.absent(),
            Value<String?> locationType = const Value.absent(),
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
          }) =>
              SearchHistoryCompanion.insert(
            id: id,
            query: query,
            resultJson: resultJson,
            timestamp: timestamp,
            locationType: locationType,
            latitude: latitude,
            longitude: longitude,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SearchHistoryTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SearchHistoryTable,
    SearchHistoryData,
    $$SearchHistoryTableFilterComposer,
    $$SearchHistoryTableOrderingComposer,
    $$SearchHistoryTableAnnotationComposer,
    $$SearchHistoryTableCreateCompanionBuilder,
    $$SearchHistoryTableUpdateCompanionBuilder,
    (
      SearchHistoryData,
      BaseReferences<_$AppDatabase, $SearchHistoryTable, SearchHistoryData>
    ),
    SearchHistoryData,
    PrefetchHooks Function()>;
typedef $$BleDevicesTableCreateCompanionBuilder = BleDevicesCompanion Function({
  required String deviceId,
  required String name,
  required DateTime lastConnected,
  Value<bool> isFavorite,
  Value<int?> rssi,
  Value<String?> serviceUuid,
  Value<DateTime> firstDiscovered,
  Value<int> connectionCount,
  Value<int> rowid,
});
typedef $$BleDevicesTableUpdateCompanionBuilder = BleDevicesCompanion Function({
  Value<String> deviceId,
  Value<String> name,
  Value<DateTime> lastConnected,
  Value<bool> isFavorite,
  Value<int?> rssi,
  Value<String?> serviceUuid,
  Value<DateTime> firstDiscovered,
  Value<int> connectionCount,
  Value<int> rowid,
});

class $$BleDevicesTableFilterComposer
    extends Composer<_$AppDatabase, $BleDevicesTable> {
  $$BleDevicesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastConnected => $composableBuilder(
      column: $table.lastConnected, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get rssi => $composableBuilder(
      column: $table.rssi, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get serviceUuid => $composableBuilder(
      column: $table.serviceUuid, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get firstDiscovered => $composableBuilder(
      column: $table.firstDiscovered,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get connectionCount => $composableBuilder(
      column: $table.connectionCount,
      builder: (column) => ColumnFilters(column));
}

class $$BleDevicesTableOrderingComposer
    extends Composer<_$AppDatabase, $BleDevicesTable> {
  $$BleDevicesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastConnected => $composableBuilder(
      column: $table.lastConnected,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get rssi => $composableBuilder(
      column: $table.rssi, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get serviceUuid => $composableBuilder(
      column: $table.serviceUuid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get firstDiscovered => $composableBuilder(
      column: $table.firstDiscovered,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get connectionCount => $composableBuilder(
      column: $table.connectionCount,
      builder: (column) => ColumnOrderings(column));
}

class $$BleDevicesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BleDevicesTable> {
  $$BleDevicesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get lastConnected => $composableBuilder(
      column: $table.lastConnected, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => column);

  GeneratedColumn<int> get rssi =>
      $composableBuilder(column: $table.rssi, builder: (column) => column);

  GeneratedColumn<String> get serviceUuid => $composableBuilder(
      column: $table.serviceUuid, builder: (column) => column);

  GeneratedColumn<DateTime> get firstDiscovered => $composableBuilder(
      column: $table.firstDiscovered, builder: (column) => column);

  GeneratedColumn<int> get connectionCount => $composableBuilder(
      column: $table.connectionCount, builder: (column) => column);
}

class $$BleDevicesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BleDevicesTable,
    BleDeviceData,
    $$BleDevicesTableFilterComposer,
    $$BleDevicesTableOrderingComposer,
    $$BleDevicesTableAnnotationComposer,
    $$BleDevicesTableCreateCompanionBuilder,
    $$BleDevicesTableUpdateCompanionBuilder,
    (
      BleDeviceData,
      BaseReferences<_$AppDatabase, $BleDevicesTable, BleDeviceData>
    ),
    BleDeviceData,
    PrefetchHooks Function()> {
  $$BleDevicesTableTableManager(_$AppDatabase db, $BleDevicesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BleDevicesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BleDevicesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BleDevicesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> deviceId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<DateTime> lastConnected = const Value.absent(),
            Value<bool> isFavorite = const Value.absent(),
            Value<int?> rssi = const Value.absent(),
            Value<String?> serviceUuid = const Value.absent(),
            Value<DateTime> firstDiscovered = const Value.absent(),
            Value<int> connectionCount = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BleDevicesCompanion(
            deviceId: deviceId,
            name: name,
            lastConnected: lastConnected,
            isFavorite: isFavorite,
            rssi: rssi,
            serviceUuid: serviceUuid,
            firstDiscovered: firstDiscovered,
            connectionCount: connectionCount,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String deviceId,
            required String name,
            required DateTime lastConnected,
            Value<bool> isFavorite = const Value.absent(),
            Value<int?> rssi = const Value.absent(),
            Value<String?> serviceUuid = const Value.absent(),
            Value<DateTime> firstDiscovered = const Value.absent(),
            Value<int> connectionCount = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BleDevicesCompanion.insert(
            deviceId: deviceId,
            name: name,
            lastConnected: lastConnected,
            isFavorite: isFavorite,
            rssi: rssi,
            serviceUuid: serviceUuid,
            firstDiscovered: firstDiscovered,
            connectionCount: connectionCount,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$BleDevicesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $BleDevicesTable,
    BleDeviceData,
    $$BleDevicesTableFilterComposer,
    $$BleDevicesTableOrderingComposer,
    $$BleDevicesTableAnnotationComposer,
    $$BleDevicesTableCreateCompanionBuilder,
    $$BleDevicesTableUpdateCompanionBuilder,
    (
      BleDeviceData,
      BaseReferences<_$AppDatabase, $BleDevicesTable, BleDeviceData>
    ),
    BleDeviceData,
    PrefetchHooks Function()>;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  required String key,
  required String value,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SettingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SettingsTable,
    SettingsData,
    $$SettingsTableFilterComposer,
    $$SettingsTableOrderingComposer,
    $$SettingsTableAnnotationComposer,
    $$SettingsTableCreateCompanionBuilder,
    $$SettingsTableUpdateCompanionBuilder,
    (SettingsData, BaseReferences<_$AppDatabase, $SettingsTable, SettingsData>),
    SettingsData,
    PrefetchHooks Function()> {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SettingsCompanion(
            key: key,
            value: value,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SettingsCompanion.insert(
            key: key,
            value: value,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SettingsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SettingsTable,
    SettingsData,
    $$SettingsTableFilterComposer,
    $$SettingsTableOrderingComposer,
    $$SettingsTableAnnotationComposer,
    $$SettingsTableCreateCompanionBuilder,
    $$SettingsTableUpdateCompanionBuilder,
    (SettingsData, BaseReferences<_$AppDatabase, $SettingsTable, SettingsData>),
    SettingsData,
    PrefetchHooks Function()>;
typedef $$CachedRoutesTableCreateCompanionBuilder = CachedRoutesCompanion
    Function({
  required String id,
  required double startLat,
  required double startLon,
  required double endLat,
  required double endLon,
  Value<String> profile,
  required String polyline,
  required int distance,
  required int duration,
  Value<String?> instructionsJson,
  Value<DateTime> createdAt,
  required DateTime expiresAt,
  Value<int> accessCount,
  Value<DateTime?> lastAccessed,
  Value<int> rowid,
});
typedef $$CachedRoutesTableUpdateCompanionBuilder = CachedRoutesCompanion
    Function({
  Value<String> id,
  Value<double> startLat,
  Value<double> startLon,
  Value<double> endLat,
  Value<double> endLon,
  Value<String> profile,
  Value<String> polyline,
  Value<int> distance,
  Value<int> duration,
  Value<String?> instructionsJson,
  Value<DateTime> createdAt,
  Value<DateTime> expiresAt,
  Value<int> accessCount,
  Value<DateTime?> lastAccessed,
  Value<int> rowid,
});

class $$CachedRoutesTableFilterComposer
    extends Composer<_$AppDatabase, $CachedRoutesTable> {
  $$CachedRoutesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get startLat => $composableBuilder(
      column: $table.startLat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get startLon => $composableBuilder(
      column: $table.startLon, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get endLat => $composableBuilder(
      column: $table.endLat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get endLon => $composableBuilder(
      column: $table.endLon, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get profile => $composableBuilder(
      column: $table.profile, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get polyline => $composableBuilder(
      column: $table.polyline, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get distance => $composableBuilder(
      column: $table.distance, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get duration => $composableBuilder(
      column: $table.duration, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get instructionsJson => $composableBuilder(
      column: $table.instructionsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get accessCount => $composableBuilder(
      column: $table.accessCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastAccessed => $composableBuilder(
      column: $table.lastAccessed, builder: (column) => ColumnFilters(column));
}

class $$CachedRoutesTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedRoutesTable> {
  $$CachedRoutesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get startLat => $composableBuilder(
      column: $table.startLat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get startLon => $composableBuilder(
      column: $table.startLon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get endLat => $composableBuilder(
      column: $table.endLat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get endLon => $composableBuilder(
      column: $table.endLon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get profile => $composableBuilder(
      column: $table.profile, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get polyline => $composableBuilder(
      column: $table.polyline, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get distance => $composableBuilder(
      column: $table.distance, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get duration => $composableBuilder(
      column: $table.duration, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get instructionsJson => $composableBuilder(
      column: $table.instructionsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get accessCount => $composableBuilder(
      column: $table.accessCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastAccessed => $composableBuilder(
      column: $table.lastAccessed,
      builder: (column) => ColumnOrderings(column));
}

class $$CachedRoutesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedRoutesTable> {
  $$CachedRoutesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get startLat =>
      $composableBuilder(column: $table.startLat, builder: (column) => column);

  GeneratedColumn<double> get startLon =>
      $composableBuilder(column: $table.startLon, builder: (column) => column);

  GeneratedColumn<double> get endLat =>
      $composableBuilder(column: $table.endLat, builder: (column) => column);

  GeneratedColumn<double> get endLon =>
      $composableBuilder(column: $table.endLon, builder: (column) => column);

  GeneratedColumn<String> get profile =>
      $composableBuilder(column: $table.profile, builder: (column) => column);

  GeneratedColumn<String> get polyline =>
      $composableBuilder(column: $table.polyline, builder: (column) => column);

  GeneratedColumn<int> get distance =>
      $composableBuilder(column: $table.distance, builder: (column) => column);

  GeneratedColumn<int> get duration =>
      $composableBuilder(column: $table.duration, builder: (column) => column);

  GeneratedColumn<String> get instructionsJson => $composableBuilder(
      column: $table.instructionsJson, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  GeneratedColumn<int> get accessCount => $composableBuilder(
      column: $table.accessCount, builder: (column) => column);

  GeneratedColumn<DateTime> get lastAccessed => $composableBuilder(
      column: $table.lastAccessed, builder: (column) => column);
}

class $$CachedRoutesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedRoutesTable,
    CachedRouteData,
    $$CachedRoutesTableFilterComposer,
    $$CachedRoutesTableOrderingComposer,
    $$CachedRoutesTableAnnotationComposer,
    $$CachedRoutesTableCreateCompanionBuilder,
    $$CachedRoutesTableUpdateCompanionBuilder,
    (
      CachedRouteData,
      BaseReferences<_$AppDatabase, $CachedRoutesTable, CachedRouteData>
    ),
    CachedRouteData,
    PrefetchHooks Function()> {
  $$CachedRoutesTableTableManager(_$AppDatabase db, $CachedRoutesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedRoutesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedRoutesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedRoutesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<double> startLat = const Value.absent(),
            Value<double> startLon = const Value.absent(),
            Value<double> endLat = const Value.absent(),
            Value<double> endLon = const Value.absent(),
            Value<String> profile = const Value.absent(),
            Value<String> polyline = const Value.absent(),
            Value<int> distance = const Value.absent(),
            Value<int> duration = const Value.absent(),
            Value<String?> instructionsJson = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> expiresAt = const Value.absent(),
            Value<int> accessCount = const Value.absent(),
            Value<DateTime?> lastAccessed = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedRoutesCompanion(
            id: id,
            startLat: startLat,
            startLon: startLon,
            endLat: endLat,
            endLon: endLon,
            profile: profile,
            polyline: polyline,
            distance: distance,
            duration: duration,
            instructionsJson: instructionsJson,
            createdAt: createdAt,
            expiresAt: expiresAt,
            accessCount: accessCount,
            lastAccessed: lastAccessed,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required double startLat,
            required double startLon,
            required double endLat,
            required double endLon,
            Value<String> profile = const Value.absent(),
            required String polyline,
            required int distance,
            required int duration,
            Value<String?> instructionsJson = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            required DateTime expiresAt,
            Value<int> accessCount = const Value.absent(),
            Value<DateTime?> lastAccessed = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedRoutesCompanion.insert(
            id: id,
            startLat: startLat,
            startLon: startLon,
            endLat: endLat,
            endLon: endLon,
            profile: profile,
            polyline: polyline,
            distance: distance,
            duration: duration,
            instructionsJson: instructionsJson,
            createdAt: createdAt,
            expiresAt: expiresAt,
            accessCount: accessCount,
            lastAccessed: lastAccessed,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedRoutesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CachedRoutesTable,
    CachedRouteData,
    $$CachedRoutesTableFilterComposer,
    $$CachedRoutesTableOrderingComposer,
    $$CachedRoutesTableAnnotationComposer,
    $$CachedRoutesTableCreateCompanionBuilder,
    $$CachedRoutesTableUpdateCompanionBuilder,
    (
      CachedRouteData,
      BaseReferences<_$AppDatabase, $CachedRoutesTable, CachedRouteData>
    ),
    CachedRouteData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FavoritesTableTableManager get favorites =>
      $$FavoritesTableTableManager(_db, _db.favorites);
  $$RideHistoryTableTableManager get rideHistory =>
      $$RideHistoryTableTableManager(_db, _db.rideHistory);
  $$SearchHistoryTableTableManager get searchHistory =>
      $$SearchHistoryTableTableManager(_db, _db.searchHistory);
  $$BleDevicesTableTableManager get bleDevices =>
      $$BleDevicesTableTableManager(_db, _db.bleDevices);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
  $$CachedRoutesTableTableManager get cachedRoutes =>
      $$CachedRoutesTableTableManager(_db, _db.cachedRoutes);
}
