// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UsuariosTable extends Usuarios
    with TableInfo<$UsuariosTable, UsuarioRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsuariosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _apellidoMeta = const VerificationMeta(
    'apellido',
  );
  @override
  late final GeneratedColumn<String> apellido = GeneratedColumn<String>(
    'apellido',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correoMeta = const VerificationMeta('correo');
  @override
  late final GeneratedColumn<String> correo = GeneratedColumn<String>(
    'correo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _passwordHashMeta = const VerificationMeta(
    'passwordHash',
  );
  @override
  late final GeneratedColumn<String> passwordHash = GeneratedColumn<String>(
    'password_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rolMeta = const VerificationMeta('rol');
  @override
  late final GeneratedColumn<String> rol = GeneratedColumn<String>(
    'rol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ACTIVO'),
  );
  static const VerificationMeta _requiereCambioPasswordMeta =
      const VerificationMeta('requiereCambioPassword');
  @override
  late final GeneratedColumn<bool> requiereCambioPassword =
      GeneratedColumn<bool>(
        'requiere_cambio_password',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("requiere_cambio_password" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _passwordUpdatedAtMeta = const VerificationMeta(
    'passwordUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> passwordUpdatedAt =
      GeneratedColumn<DateTime>(
        'password_updated_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    nombre,
    apellido,
    correo,
    passwordHash,
    rol,
    estado,
    requiereCambioPassword,
    passwordUpdatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'usuarios';
  @override
  VerificationContext validateIntegrity(
    Insertable<UsuarioRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('apellido')) {
      context.handle(
        _apellidoMeta,
        apellido.isAcceptableOrUnknown(data['apellido']!, _apellidoMeta),
      );
    } else if (isInserting) {
      context.missing(_apellidoMeta);
    }
    if (data.containsKey('correo')) {
      context.handle(
        _correoMeta,
        correo.isAcceptableOrUnknown(data['correo']!, _correoMeta),
      );
    } else if (isInserting) {
      context.missing(_correoMeta);
    }
    if (data.containsKey('password_hash')) {
      context.handle(
        _passwordHashMeta,
        passwordHash.isAcceptableOrUnknown(
          data['password_hash']!,
          _passwordHashMeta,
        ),
      );
    }
    if (data.containsKey('rol')) {
      context.handle(
        _rolMeta,
        rol.isAcceptableOrUnknown(data['rol']!, _rolMeta),
      );
    } else if (isInserting) {
      context.missing(_rolMeta);
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('requiere_cambio_password')) {
      context.handle(
        _requiereCambioPasswordMeta,
        requiereCambioPassword.isAcceptableOrUnknown(
          data['requiere_cambio_password']!,
          _requiereCambioPasswordMeta,
        ),
      );
    }
    if (data.containsKey('password_updated_at')) {
      context.handle(
        _passwordUpdatedAtMeta,
        passwordUpdatedAt.isAcceptableOrUnknown(
          data['password_updated_at']!,
          _passwordUpdatedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UsuarioRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UsuarioRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      apellido: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}apellido'],
      )!,
      correo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}correo'],
      )!,
      passwordHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password_hash'],
      ),
      rol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rol'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      requiereCambioPassword: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}requiere_cambio_password'],
      )!,
      passwordUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}password_updated_at'],
      ),
    );
  }

  @override
  $UsuariosTable createAlias(String alias) {
    return $UsuariosTable(attachedDatabase, alias);
  }
}

class UsuarioRow extends DataClass implements Insertable<UsuarioRow> {
  final String id;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String nombre;
  final String apellido;
  final String correo;
  final String? passwordHash;
  final String rol;
  final String estado;
  final bool requiereCambioPassword;
  final DateTime? passwordUpdatedAt;
  const UsuarioRow({
    required this.id,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.nombre,
    required this.apellido,
    required this.correo,
    this.passwordHash,
    required this.rol,
    required this.estado,
    required this.requiereCambioPassword,
    this.passwordUpdatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['nombre'] = Variable<String>(nombre);
    map['apellido'] = Variable<String>(apellido);
    map['correo'] = Variable<String>(correo);
    if (!nullToAbsent || passwordHash != null) {
      map['password_hash'] = Variable<String>(passwordHash);
    }
    map['rol'] = Variable<String>(rol);
    map['estado'] = Variable<String>(estado);
    map['requiere_cambio_password'] = Variable<bool>(requiereCambioPassword);
    if (!nullToAbsent || passwordUpdatedAt != null) {
      map['password_updated_at'] = Variable<DateTime>(passwordUpdatedAt);
    }
    return map;
  }

  UsuariosCompanion toCompanion(bool nullToAbsent) {
    return UsuariosCompanion(
      id: Value(id),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      nombre: Value(nombre),
      apellido: Value(apellido),
      correo: Value(correo),
      passwordHash: passwordHash == null && nullToAbsent
          ? const Value.absent()
          : Value(passwordHash),
      rol: Value(rol),
      estado: Value(estado),
      requiereCambioPassword: Value(requiereCambioPassword),
      passwordUpdatedAt: passwordUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(passwordUpdatedAt),
    );
  }

  factory UsuarioRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UsuarioRow(
      id: serializer.fromJson<String>(json['id']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      nombre: serializer.fromJson<String>(json['nombre']),
      apellido: serializer.fromJson<String>(json['apellido']),
      correo: serializer.fromJson<String>(json['correo']),
      passwordHash: serializer.fromJson<String?>(json['passwordHash']),
      rol: serializer.fromJson<String>(json['rol']),
      estado: serializer.fromJson<String>(json['estado']),
      requiereCambioPassword: serializer.fromJson<bool>(
        json['requiereCambioPassword'],
      ),
      passwordUpdatedAt: serializer.fromJson<DateTime?>(
        json['passwordUpdatedAt'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'nombre': serializer.toJson<String>(nombre),
      'apellido': serializer.toJson<String>(apellido),
      'correo': serializer.toJson<String>(correo),
      'passwordHash': serializer.toJson<String?>(passwordHash),
      'rol': serializer.toJson<String>(rol),
      'estado': serializer.toJson<String>(estado),
      'requiereCambioPassword': serializer.toJson<bool>(requiereCambioPassword),
      'passwordUpdatedAt': serializer.toJson<DateTime?>(passwordUpdatedAt),
    };
  }

  UsuarioRow copyWith({
    String? id,
    String? syncStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
    String? nombre,
    String? apellido,
    String? correo,
    Value<String?> passwordHash = const Value.absent(),
    String? rol,
    String? estado,
    bool? requiereCambioPassword,
    Value<DateTime?> passwordUpdatedAt = const Value.absent(),
  }) => UsuarioRow(
    id: id ?? this.id,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    nombre: nombre ?? this.nombre,
    apellido: apellido ?? this.apellido,
    correo: correo ?? this.correo,
    passwordHash: passwordHash.present ? passwordHash.value : this.passwordHash,
    rol: rol ?? this.rol,
    estado: estado ?? this.estado,
    requiereCambioPassword:
        requiereCambioPassword ?? this.requiereCambioPassword,
    passwordUpdatedAt: passwordUpdatedAt.present
        ? passwordUpdatedAt.value
        : this.passwordUpdatedAt,
  );
  UsuarioRow copyWithCompanion(UsuariosCompanion data) {
    return UsuarioRow(
      id: data.id.present ? data.id.value : this.id,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      apellido: data.apellido.present ? data.apellido.value : this.apellido,
      correo: data.correo.present ? data.correo.value : this.correo,
      passwordHash: data.passwordHash.present
          ? data.passwordHash.value
          : this.passwordHash,
      rol: data.rol.present ? data.rol.value : this.rol,
      estado: data.estado.present ? data.estado.value : this.estado,
      requiereCambioPassword: data.requiereCambioPassword.present
          ? data.requiereCambioPassword.value
          : this.requiereCambioPassword,
      passwordUpdatedAt: data.passwordUpdatedAt.present
          ? data.passwordUpdatedAt.value
          : this.passwordUpdatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UsuarioRow(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('nombre: $nombre, ')
          ..write('apellido: $apellido, ')
          ..write('correo: $correo, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('rol: $rol, ')
          ..write('estado: $estado, ')
          ..write('requiereCambioPassword: $requiereCambioPassword, ')
          ..write('passwordUpdatedAt: $passwordUpdatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    nombre,
    apellido,
    correo,
    passwordHash,
    rol,
    estado,
    requiereCambioPassword,
    passwordUpdatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UsuarioRow &&
          other.id == this.id &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.nombre == this.nombre &&
          other.apellido == this.apellido &&
          other.correo == this.correo &&
          other.passwordHash == this.passwordHash &&
          other.rol == this.rol &&
          other.estado == this.estado &&
          other.requiereCambioPassword == this.requiereCambioPassword &&
          other.passwordUpdatedAt == this.passwordUpdatedAt);
}

class UsuariosCompanion extends UpdateCompanion<UsuarioRow> {
  final Value<String> id;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> nombre;
  final Value<String> apellido;
  final Value<String> correo;
  final Value<String?> passwordHash;
  final Value<String> rol;
  final Value<String> estado;
  final Value<bool> requiereCambioPassword;
  final Value<DateTime?> passwordUpdatedAt;
  final Value<int> rowid;
  const UsuariosCompanion({
    this.id = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.nombre = const Value.absent(),
    this.apellido = const Value.absent(),
    this.correo = const Value.absent(),
    this.passwordHash = const Value.absent(),
    this.rol = const Value.absent(),
    this.estado = const Value.absent(),
    this.requiereCambioPassword = const Value.absent(),
    this.passwordUpdatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsuariosCompanion.insert({
    required String id,
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isDeleted = const Value.absent(),
    required String nombre,
    required String apellido,
    required String correo,
    this.passwordHash = const Value.absent(),
    required String rol,
    this.estado = const Value.absent(),
    this.requiereCambioPassword = const Value.absent(),
    this.passwordUpdatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       nombre = Value(nombre),
       apellido = Value(apellido),
       correo = Value(correo),
       rol = Value(rol);
  static Insertable<UsuarioRow> custom({
    Expression<String>? id,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? nombre,
    Expression<String>? apellido,
    Expression<String>? correo,
    Expression<String>? passwordHash,
    Expression<String>? rol,
    Expression<String>? estado,
    Expression<bool>? requiereCambioPassword,
    Expression<DateTime>? passwordUpdatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (nombre != null) 'nombre': nombre,
      if (apellido != null) 'apellido': apellido,
      if (correo != null) 'correo': correo,
      if (passwordHash != null) 'password_hash': passwordHash,
      if (rol != null) 'rol': rol,
      if (estado != null) 'estado': estado,
      if (requiereCambioPassword != null)
        'requiere_cambio_password': requiereCambioPassword,
      if (passwordUpdatedAt != null) 'password_updated_at': passwordUpdatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsuariosCompanion copyWith({
    Value<String>? id,
    Value<String>? syncStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? nombre,
    Value<String>? apellido,
    Value<String>? correo,
    Value<String?>? passwordHash,
    Value<String>? rol,
    Value<String>? estado,
    Value<bool>? requiereCambioPassword,
    Value<DateTime?>? passwordUpdatedAt,
    Value<int>? rowid,
  }) {
    return UsuariosCompanion(
      id: id ?? this.id,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      nombre: nombre ?? this.nombre,
      apellido: apellido ?? this.apellido,
      correo: correo ?? this.correo,
      passwordHash: passwordHash ?? this.passwordHash,
      rol: rol ?? this.rol,
      estado: estado ?? this.estado,
      requiereCambioPassword:
          requiereCambioPassword ?? this.requiereCambioPassword,
      passwordUpdatedAt: passwordUpdatedAt ?? this.passwordUpdatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (apellido.present) {
      map['apellido'] = Variable<String>(apellido.value);
    }
    if (correo.present) {
      map['correo'] = Variable<String>(correo.value);
    }
    if (passwordHash.present) {
      map['password_hash'] = Variable<String>(passwordHash.value);
    }
    if (rol.present) {
      map['rol'] = Variable<String>(rol.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (requiereCambioPassword.present) {
      map['requiere_cambio_password'] = Variable<bool>(
        requiereCambioPassword.value,
      );
    }
    if (passwordUpdatedAt.present) {
      map['password_updated_at'] = Variable<DateTime>(passwordUpdatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsuariosCompanion(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('nombre: $nombre, ')
          ..write('apellido: $apellido, ')
          ..write('correo: $correo, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('rol: $rol, ')
          ..write('estado: $estado, ')
          ..write('requiereCambioPassword: $requiereCambioPassword, ')
          ..write('passwordUpdatedAt: $passwordUpdatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ParametrosFermentacionTable extends ParametrosFermentacion
    with TableInfo<$ParametrosFermentacionTable, ParametroFermentacionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ParametrosFermentacionTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _nombrePerfilMeta = const VerificationMeta(
    'nombrePerfil',
  );
  @override
  late final GeneratedColumn<String> nombrePerfil = GeneratedColumn<String>(
    'nombre_perfil',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _estiloVinoMeta = const VerificationMeta(
    'estiloVino',
  );
  @override
  late final GeneratedColumn<String> estiloVino = GeneratedColumn<String>(
    'estilo_vino',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tempMinCMeta = const VerificationMeta(
    'tempMinC',
  );
  @override
  late final GeneratedColumn<double> tempMinC = GeneratedColumn<double>(
    'temp_min_c',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tempMaxCMeta = const VerificationMeta(
    'tempMaxC',
  );
  @override
  late final GeneratedColumn<double> tempMaxC = GeneratedColumn<double>(
    'temp_max_c',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deltaDensidadMinDiariaMeta =
      const VerificationMeta('deltaDensidadMinDiaria');
  @override
  late final GeneratedColumn<double> deltaDensidadMinDiaria =
      GeneratedColumn<double>(
        'delta_densidad_min_diaria',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _frecuenciaMedicionHorasMeta =
      const VerificationMeta('frecuenciaMedicionHoras');
  @override
  late final GeneratedColumn<int> frecuenciaMedicionHoras =
      GeneratedColumn<int>(
        'frecuencia_medicion_horas',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    nombrePerfil,
    estiloVino,
    tempMinC,
    tempMaxC,
    deltaDensidadMinDiaria,
    frecuenciaMedicionHoras,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'parametros_fermentacion';
  @override
  VerificationContext validateIntegrity(
    Insertable<ParametroFermentacionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('nombre_perfil')) {
      context.handle(
        _nombrePerfilMeta,
        nombrePerfil.isAcceptableOrUnknown(
          data['nombre_perfil']!,
          _nombrePerfilMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nombrePerfilMeta);
    }
    if (data.containsKey('estilo_vino')) {
      context.handle(
        _estiloVinoMeta,
        estiloVino.isAcceptableOrUnknown(data['estilo_vino']!, _estiloVinoMeta),
      );
    } else if (isInserting) {
      context.missing(_estiloVinoMeta);
    }
    if (data.containsKey('temp_min_c')) {
      context.handle(
        _tempMinCMeta,
        tempMinC.isAcceptableOrUnknown(data['temp_min_c']!, _tempMinCMeta),
      );
    } else if (isInserting) {
      context.missing(_tempMinCMeta);
    }
    if (data.containsKey('temp_max_c')) {
      context.handle(
        _tempMaxCMeta,
        tempMaxC.isAcceptableOrUnknown(data['temp_max_c']!, _tempMaxCMeta),
      );
    } else if (isInserting) {
      context.missing(_tempMaxCMeta);
    }
    if (data.containsKey('delta_densidad_min_diaria')) {
      context.handle(
        _deltaDensidadMinDiariaMeta,
        deltaDensidadMinDiaria.isAcceptableOrUnknown(
          data['delta_densidad_min_diaria']!,
          _deltaDensidadMinDiariaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_deltaDensidadMinDiariaMeta);
    }
    if (data.containsKey('frecuencia_medicion_horas')) {
      context.handle(
        _frecuenciaMedicionHorasMeta,
        frecuenciaMedicionHoras.isAcceptableOrUnknown(
          data['frecuencia_medicion_horas']!,
          _frecuenciaMedicionHorasMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_frecuenciaMedicionHorasMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ParametroFermentacionRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ParametroFermentacionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      nombrePerfil: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre_perfil'],
      )!,
      estiloVino: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estilo_vino'],
      )!,
      tempMinC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temp_min_c'],
      )!,
      tempMaxC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temp_max_c'],
      )!,
      deltaDensidadMinDiaria: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}delta_densidad_min_diaria'],
      )!,
      frecuenciaMedicionHoras: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}frecuencia_medicion_horas'],
      )!,
    );
  }

  @override
  $ParametrosFermentacionTable createAlias(String alias) {
    return $ParametrosFermentacionTable(attachedDatabase, alias);
  }
}

class ParametroFermentacionRow extends DataClass
    implements Insertable<ParametroFermentacionRow> {
  final String id;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String nombrePerfil;
  final String estiloVino;
  final double tempMinC;
  final double tempMaxC;
  final double deltaDensidadMinDiaria;
  final int frecuenciaMedicionHoras;
  const ParametroFermentacionRow({
    required this.id,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.nombrePerfil,
    required this.estiloVino,
    required this.tempMinC,
    required this.tempMaxC,
    required this.deltaDensidadMinDiaria,
    required this.frecuenciaMedicionHoras,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['nombre_perfil'] = Variable<String>(nombrePerfil);
    map['estilo_vino'] = Variable<String>(estiloVino);
    map['temp_min_c'] = Variable<double>(tempMinC);
    map['temp_max_c'] = Variable<double>(tempMaxC);
    map['delta_densidad_min_diaria'] = Variable<double>(deltaDensidadMinDiaria);
    map['frecuencia_medicion_horas'] = Variable<int>(frecuenciaMedicionHoras);
    return map;
  }

  ParametrosFermentacionCompanion toCompanion(bool nullToAbsent) {
    return ParametrosFermentacionCompanion(
      id: Value(id),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      nombrePerfil: Value(nombrePerfil),
      estiloVino: Value(estiloVino),
      tempMinC: Value(tempMinC),
      tempMaxC: Value(tempMaxC),
      deltaDensidadMinDiaria: Value(deltaDensidadMinDiaria),
      frecuenciaMedicionHoras: Value(frecuenciaMedicionHoras),
    );
  }

  factory ParametroFermentacionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ParametroFermentacionRow(
      id: serializer.fromJson<String>(json['id']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      nombrePerfil: serializer.fromJson<String>(json['nombrePerfil']),
      estiloVino: serializer.fromJson<String>(json['estiloVino']),
      tempMinC: serializer.fromJson<double>(json['tempMinC']),
      tempMaxC: serializer.fromJson<double>(json['tempMaxC']),
      deltaDensidadMinDiaria: serializer.fromJson<double>(
        json['deltaDensidadMinDiaria'],
      ),
      frecuenciaMedicionHoras: serializer.fromJson<int>(
        json['frecuenciaMedicionHoras'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'nombrePerfil': serializer.toJson<String>(nombrePerfil),
      'estiloVino': serializer.toJson<String>(estiloVino),
      'tempMinC': serializer.toJson<double>(tempMinC),
      'tempMaxC': serializer.toJson<double>(tempMaxC),
      'deltaDensidadMinDiaria': serializer.toJson<double>(
        deltaDensidadMinDiaria,
      ),
      'frecuenciaMedicionHoras': serializer.toJson<int>(
        frecuenciaMedicionHoras,
      ),
    };
  }

  ParametroFermentacionRow copyWith({
    String? id,
    String? syncStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
    String? nombrePerfil,
    String? estiloVino,
    double? tempMinC,
    double? tempMaxC,
    double? deltaDensidadMinDiaria,
    int? frecuenciaMedicionHoras,
  }) => ParametroFermentacionRow(
    id: id ?? this.id,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    nombrePerfil: nombrePerfil ?? this.nombrePerfil,
    estiloVino: estiloVino ?? this.estiloVino,
    tempMinC: tempMinC ?? this.tempMinC,
    tempMaxC: tempMaxC ?? this.tempMaxC,
    deltaDensidadMinDiaria:
        deltaDensidadMinDiaria ?? this.deltaDensidadMinDiaria,
    frecuenciaMedicionHoras:
        frecuenciaMedicionHoras ?? this.frecuenciaMedicionHoras,
  );
  ParametroFermentacionRow copyWithCompanion(
    ParametrosFermentacionCompanion data,
  ) {
    return ParametroFermentacionRow(
      id: data.id.present ? data.id.value : this.id,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      nombrePerfil: data.nombrePerfil.present
          ? data.nombrePerfil.value
          : this.nombrePerfil,
      estiloVino: data.estiloVino.present
          ? data.estiloVino.value
          : this.estiloVino,
      tempMinC: data.tempMinC.present ? data.tempMinC.value : this.tempMinC,
      tempMaxC: data.tempMaxC.present ? data.tempMaxC.value : this.tempMaxC,
      deltaDensidadMinDiaria: data.deltaDensidadMinDiaria.present
          ? data.deltaDensidadMinDiaria.value
          : this.deltaDensidadMinDiaria,
      frecuenciaMedicionHoras: data.frecuenciaMedicionHoras.present
          ? data.frecuenciaMedicionHoras.value
          : this.frecuenciaMedicionHoras,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ParametroFermentacionRow(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('nombrePerfil: $nombrePerfil, ')
          ..write('estiloVino: $estiloVino, ')
          ..write('tempMinC: $tempMinC, ')
          ..write('tempMaxC: $tempMaxC, ')
          ..write('deltaDensidadMinDiaria: $deltaDensidadMinDiaria, ')
          ..write('frecuenciaMedicionHoras: $frecuenciaMedicionHoras')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    nombrePerfil,
    estiloVino,
    tempMinC,
    tempMaxC,
    deltaDensidadMinDiaria,
    frecuenciaMedicionHoras,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ParametroFermentacionRow &&
          other.id == this.id &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.nombrePerfil == this.nombrePerfil &&
          other.estiloVino == this.estiloVino &&
          other.tempMinC == this.tempMinC &&
          other.tempMaxC == this.tempMaxC &&
          other.deltaDensidadMinDiaria == this.deltaDensidadMinDiaria &&
          other.frecuenciaMedicionHoras == this.frecuenciaMedicionHoras);
}

class ParametrosFermentacionCompanion
    extends UpdateCompanion<ParametroFermentacionRow> {
  final Value<String> id;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> nombrePerfil;
  final Value<String> estiloVino;
  final Value<double> tempMinC;
  final Value<double> tempMaxC;
  final Value<double> deltaDensidadMinDiaria;
  final Value<int> frecuenciaMedicionHoras;
  final Value<int> rowid;
  const ParametrosFermentacionCompanion({
    this.id = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.nombrePerfil = const Value.absent(),
    this.estiloVino = const Value.absent(),
    this.tempMinC = const Value.absent(),
    this.tempMaxC = const Value.absent(),
    this.deltaDensidadMinDiaria = const Value.absent(),
    this.frecuenciaMedicionHoras = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ParametrosFermentacionCompanion.insert({
    required String id,
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isDeleted = const Value.absent(),
    required String nombrePerfil,
    required String estiloVino,
    required double tempMinC,
    required double tempMaxC,
    required double deltaDensidadMinDiaria,
    required int frecuenciaMedicionHoras,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       nombrePerfil = Value(nombrePerfil),
       estiloVino = Value(estiloVino),
       tempMinC = Value(tempMinC),
       tempMaxC = Value(tempMaxC),
       deltaDensidadMinDiaria = Value(deltaDensidadMinDiaria),
       frecuenciaMedicionHoras = Value(frecuenciaMedicionHoras);
  static Insertable<ParametroFermentacionRow> custom({
    Expression<String>? id,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? nombrePerfil,
    Expression<String>? estiloVino,
    Expression<double>? tempMinC,
    Expression<double>? tempMaxC,
    Expression<double>? deltaDensidadMinDiaria,
    Expression<int>? frecuenciaMedicionHoras,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (nombrePerfil != null) 'nombre_perfil': nombrePerfil,
      if (estiloVino != null) 'estilo_vino': estiloVino,
      if (tempMinC != null) 'temp_min_c': tempMinC,
      if (tempMaxC != null) 'temp_max_c': tempMaxC,
      if (deltaDensidadMinDiaria != null)
        'delta_densidad_min_diaria': deltaDensidadMinDiaria,
      if (frecuenciaMedicionHoras != null)
        'frecuencia_medicion_horas': frecuenciaMedicionHoras,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ParametrosFermentacionCompanion copyWith({
    Value<String>? id,
    Value<String>? syncStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? nombrePerfil,
    Value<String>? estiloVino,
    Value<double>? tempMinC,
    Value<double>? tempMaxC,
    Value<double>? deltaDensidadMinDiaria,
    Value<int>? frecuenciaMedicionHoras,
    Value<int>? rowid,
  }) {
    return ParametrosFermentacionCompanion(
      id: id ?? this.id,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      nombrePerfil: nombrePerfil ?? this.nombrePerfil,
      estiloVino: estiloVino ?? this.estiloVino,
      tempMinC: tempMinC ?? this.tempMinC,
      tempMaxC: tempMaxC ?? this.tempMaxC,
      deltaDensidadMinDiaria:
          deltaDensidadMinDiaria ?? this.deltaDensidadMinDiaria,
      frecuenciaMedicionHoras:
          frecuenciaMedicionHoras ?? this.frecuenciaMedicionHoras,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (nombrePerfil.present) {
      map['nombre_perfil'] = Variable<String>(nombrePerfil.value);
    }
    if (estiloVino.present) {
      map['estilo_vino'] = Variable<String>(estiloVino.value);
    }
    if (tempMinC.present) {
      map['temp_min_c'] = Variable<double>(tempMinC.value);
    }
    if (tempMaxC.present) {
      map['temp_max_c'] = Variable<double>(tempMaxC.value);
    }
    if (deltaDensidadMinDiaria.present) {
      map['delta_densidad_min_diaria'] = Variable<double>(
        deltaDensidadMinDiaria.value,
      );
    }
    if (frecuenciaMedicionHoras.present) {
      map['frecuencia_medicion_horas'] = Variable<int>(
        frecuenciaMedicionHoras.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ParametrosFermentacionCompanion(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('nombrePerfil: $nombrePerfil, ')
          ..write('estiloVino: $estiloVino, ')
          ..write('tempMinC: $tempMinC, ')
          ..write('tempMaxC: $tempMaxC, ')
          ..write('deltaDensidadMinDiaria: $deltaDensidadMinDiaria, ')
          ..write('frecuenciaMedicionHoras: $frecuenciaMedicionHoras, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecipientesTable extends Recipientes
    with TableInfo<$RecipientesTable, RecipienteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipientesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _codigoRecipienteMeta = const VerificationMeta(
    'codigoRecipiente',
  );
  @override
  late final GeneratedColumn<String> codigoRecipiente = GeneratedColumn<String>(
    'codigo_recipiente',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _materialRobleMeta = const VerificationMeta(
    'materialRoble',
  );
  @override
  late final GeneratedColumn<String> materialRoble = GeneratedColumn<String>(
    'material_roble',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cantidadUnidadesMeta = const VerificationMeta(
    'cantidadUnidades',
  );
  @override
  late final GeneratedColumn<int> cantidadUnidades = GeneratedColumn<int>(
    'cantidad_unidades',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _capacidadLitrosMeta = const VerificationMeta(
    'capacidadLitros',
  );
  @override
  late final GeneratedColumn<double> capacidadLitros = GeneratedColumn<double>(
    'capacidad_litros',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _volumenOcupadoLitrosMeta =
      const VerificationMeta('volumenOcupadoLitros');
  @override
  late final GeneratedColumn<double> volumenOcupadoLitros =
      GeneratedColumn<double>(
        'volumen_ocupado_litros',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('DISPONIBLE'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    codigoRecipiente,
    tipo,
    materialRoble,
    cantidadUnidades,
    capacidadLitros,
    volumenOcupadoLitros,
    estado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipientes';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecipienteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('codigo_recipiente')) {
      context.handle(
        _codigoRecipienteMeta,
        codigoRecipiente.isAcceptableOrUnknown(
          data['codigo_recipiente']!,
          _codigoRecipienteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_codigoRecipienteMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('material_roble')) {
      context.handle(
        _materialRobleMeta,
        materialRoble.isAcceptableOrUnknown(
          data['material_roble']!,
          _materialRobleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_materialRobleMeta);
    }
    if (data.containsKey('cantidad_unidades')) {
      context.handle(
        _cantidadUnidadesMeta,
        cantidadUnidades.isAcceptableOrUnknown(
          data['cantidad_unidades']!,
          _cantidadUnidadesMeta,
        ),
      );
    }
    if (data.containsKey('capacidad_litros')) {
      context.handle(
        _capacidadLitrosMeta,
        capacidadLitros.isAcceptableOrUnknown(
          data['capacidad_litros']!,
          _capacidadLitrosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_capacidadLitrosMeta);
    }
    if (data.containsKey('volumen_ocupado_litros')) {
      context.handle(
        _volumenOcupadoLitrosMeta,
        volumenOcupadoLitros.isAcceptableOrUnknown(
          data['volumen_ocupado_litros']!,
          _volumenOcupadoLitrosMeta,
        ),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecipienteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipienteRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      codigoRecipiente: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo_recipiente'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      materialRoble: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}material_roble'],
      )!,
      cantidadUnidades: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cantidad_unidades'],
      )!,
      capacidadLitros: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}capacidad_litros'],
      )!,
      volumenOcupadoLitros: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volumen_ocupado_litros'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
    );
  }

  @override
  $RecipientesTable createAlias(String alias) {
    return $RecipientesTable(attachedDatabase, alias);
  }
}

class RecipienteRow extends DataClass implements Insertable<RecipienteRow> {
  final String id;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String codigoRecipiente;
  final String tipo;
  final String materialRoble;
  final int cantidadUnidades;
  final double capacidadLitros;
  final double volumenOcupadoLitros;
  final String estado;
  const RecipienteRow({
    required this.id,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.codigoRecipiente,
    required this.tipo,
    required this.materialRoble,
    required this.cantidadUnidades,
    required this.capacidadLitros,
    required this.volumenOcupadoLitros,
    required this.estado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['codigo_recipiente'] = Variable<String>(codigoRecipiente);
    map['tipo'] = Variable<String>(tipo);
    map['material_roble'] = Variable<String>(materialRoble);
    map['cantidad_unidades'] = Variable<int>(cantidadUnidades);
    map['capacidad_litros'] = Variable<double>(capacidadLitros);
    map['volumen_ocupado_litros'] = Variable<double>(volumenOcupadoLitros);
    map['estado'] = Variable<String>(estado);
    return map;
  }

  RecipientesCompanion toCompanion(bool nullToAbsent) {
    return RecipientesCompanion(
      id: Value(id),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      codigoRecipiente: Value(codigoRecipiente),
      tipo: Value(tipo),
      materialRoble: Value(materialRoble),
      cantidadUnidades: Value(cantidadUnidades),
      capacidadLitros: Value(capacidadLitros),
      volumenOcupadoLitros: Value(volumenOcupadoLitros),
      estado: Value(estado),
    );
  }

  factory RecipienteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipienteRow(
      id: serializer.fromJson<String>(json['id']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      codigoRecipiente: serializer.fromJson<String>(json['codigoRecipiente']),
      tipo: serializer.fromJson<String>(json['tipo']),
      materialRoble: serializer.fromJson<String>(json['materialRoble']),
      cantidadUnidades: serializer.fromJson<int>(json['cantidadUnidades']),
      capacidadLitros: serializer.fromJson<double>(json['capacidadLitros']),
      volumenOcupadoLitros: serializer.fromJson<double>(
        json['volumenOcupadoLitros'],
      ),
      estado: serializer.fromJson<String>(json['estado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'codigoRecipiente': serializer.toJson<String>(codigoRecipiente),
      'tipo': serializer.toJson<String>(tipo),
      'materialRoble': serializer.toJson<String>(materialRoble),
      'cantidadUnidades': serializer.toJson<int>(cantidadUnidades),
      'capacidadLitros': serializer.toJson<double>(capacidadLitros),
      'volumenOcupadoLitros': serializer.toJson<double>(volumenOcupadoLitros),
      'estado': serializer.toJson<String>(estado),
    };
  }

  RecipienteRow copyWith({
    String? id,
    String? syncStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
    String? codigoRecipiente,
    String? tipo,
    String? materialRoble,
    int? cantidadUnidades,
    double? capacidadLitros,
    double? volumenOcupadoLitros,
    String? estado,
  }) => RecipienteRow(
    id: id ?? this.id,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    codigoRecipiente: codigoRecipiente ?? this.codigoRecipiente,
    tipo: tipo ?? this.tipo,
    materialRoble: materialRoble ?? this.materialRoble,
    cantidadUnidades: cantidadUnidades ?? this.cantidadUnidades,
    capacidadLitros: capacidadLitros ?? this.capacidadLitros,
    volumenOcupadoLitros: volumenOcupadoLitros ?? this.volumenOcupadoLitros,
    estado: estado ?? this.estado,
  );
  RecipienteRow copyWithCompanion(RecipientesCompanion data) {
    return RecipienteRow(
      id: data.id.present ? data.id.value : this.id,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      codigoRecipiente: data.codigoRecipiente.present
          ? data.codigoRecipiente.value
          : this.codigoRecipiente,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      materialRoble: data.materialRoble.present
          ? data.materialRoble.value
          : this.materialRoble,
      cantidadUnidades: data.cantidadUnidades.present
          ? data.cantidadUnidades.value
          : this.cantidadUnidades,
      capacidadLitros: data.capacidadLitros.present
          ? data.capacidadLitros.value
          : this.capacidadLitros,
      volumenOcupadoLitros: data.volumenOcupadoLitros.present
          ? data.volumenOcupadoLitros.value
          : this.volumenOcupadoLitros,
      estado: data.estado.present ? data.estado.value : this.estado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipienteRow(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('codigoRecipiente: $codigoRecipiente, ')
          ..write('tipo: $tipo, ')
          ..write('materialRoble: $materialRoble, ')
          ..write('cantidadUnidades: $cantidadUnidades, ')
          ..write('capacidadLitros: $capacidadLitros, ')
          ..write('volumenOcupadoLitros: $volumenOcupadoLitros, ')
          ..write('estado: $estado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    codigoRecipiente,
    tipo,
    materialRoble,
    cantidadUnidades,
    capacidadLitros,
    volumenOcupadoLitros,
    estado,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipienteRow &&
          other.id == this.id &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.codigoRecipiente == this.codigoRecipiente &&
          other.tipo == this.tipo &&
          other.materialRoble == this.materialRoble &&
          other.cantidadUnidades == this.cantidadUnidades &&
          other.capacidadLitros == this.capacidadLitros &&
          other.volumenOcupadoLitros == this.volumenOcupadoLitros &&
          other.estado == this.estado);
}

class RecipientesCompanion extends UpdateCompanion<RecipienteRow> {
  final Value<String> id;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> codigoRecipiente;
  final Value<String> tipo;
  final Value<String> materialRoble;
  final Value<int> cantidadUnidades;
  final Value<double> capacidadLitros;
  final Value<double> volumenOcupadoLitros;
  final Value<String> estado;
  final Value<int> rowid;
  const RecipientesCompanion({
    this.id = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.codigoRecipiente = const Value.absent(),
    this.tipo = const Value.absent(),
    this.materialRoble = const Value.absent(),
    this.cantidadUnidades = const Value.absent(),
    this.capacidadLitros = const Value.absent(),
    this.volumenOcupadoLitros = const Value.absent(),
    this.estado = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecipientesCompanion.insert({
    required String id,
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isDeleted = const Value.absent(),
    required String codigoRecipiente,
    required String tipo,
    required String materialRoble,
    this.cantidadUnidades = const Value.absent(),
    required double capacidadLitros,
    this.volumenOcupadoLitros = const Value.absent(),
    this.estado = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       codigoRecipiente = Value(codigoRecipiente),
       tipo = Value(tipo),
       materialRoble = Value(materialRoble),
       capacidadLitros = Value(capacidadLitros);
  static Insertable<RecipienteRow> custom({
    Expression<String>? id,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? codigoRecipiente,
    Expression<String>? tipo,
    Expression<String>? materialRoble,
    Expression<int>? cantidadUnidades,
    Expression<double>? capacidadLitros,
    Expression<double>? volumenOcupadoLitros,
    Expression<String>? estado,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (codigoRecipiente != null) 'codigo_recipiente': codigoRecipiente,
      if (tipo != null) 'tipo': tipo,
      if (materialRoble != null) 'material_roble': materialRoble,
      if (cantidadUnidades != null) 'cantidad_unidades': cantidadUnidades,
      if (capacidadLitros != null) 'capacidad_litros': capacidadLitros,
      if (volumenOcupadoLitros != null)
        'volumen_ocupado_litros': volumenOcupadoLitros,
      if (estado != null) 'estado': estado,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecipientesCompanion copyWith({
    Value<String>? id,
    Value<String>? syncStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? codigoRecipiente,
    Value<String>? tipo,
    Value<String>? materialRoble,
    Value<int>? cantidadUnidades,
    Value<double>? capacidadLitros,
    Value<double>? volumenOcupadoLitros,
    Value<String>? estado,
    Value<int>? rowid,
  }) {
    return RecipientesCompanion(
      id: id ?? this.id,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      codigoRecipiente: codigoRecipiente ?? this.codigoRecipiente,
      tipo: tipo ?? this.tipo,
      materialRoble: materialRoble ?? this.materialRoble,
      cantidadUnidades: cantidadUnidades ?? this.cantidadUnidades,
      capacidadLitros: capacidadLitros ?? this.capacidadLitros,
      volumenOcupadoLitros: volumenOcupadoLitros ?? this.volumenOcupadoLitros,
      estado: estado ?? this.estado,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (codigoRecipiente.present) {
      map['codigo_recipiente'] = Variable<String>(codigoRecipiente.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (materialRoble.present) {
      map['material_roble'] = Variable<String>(materialRoble.value);
    }
    if (cantidadUnidades.present) {
      map['cantidad_unidades'] = Variable<int>(cantidadUnidades.value);
    }
    if (capacidadLitros.present) {
      map['capacidad_litros'] = Variable<double>(capacidadLitros.value);
    }
    if (volumenOcupadoLitros.present) {
      map['volumen_ocupado_litros'] = Variable<double>(
        volumenOcupadoLitros.value,
      );
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipientesCompanion(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('codigoRecipiente: $codigoRecipiente, ')
          ..write('tipo: $tipo, ')
          ..write('materialRoble: $materialRoble, ')
          ..write('cantidadUnidades: $cantidadUnidades, ')
          ..write('capacidadLitros: $capacidadLitros, ')
          ..write('volumenOcupadoLitros: $volumenOcupadoLitros, ')
          ..write('estado: $estado, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProveedoresParcelasTable extends ProveedoresParcelas
    with TableInfo<$ProveedoresParcelasTable, ProveedorParcelaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProveedoresParcelasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _nombreProveedorMeta = const VerificationMeta(
    'nombreProveedor',
  );
  @override
  late final GeneratedColumn<String> nombreProveedor = GeneratedColumn<String>(
    'nombre_proveedor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codigoParcelaMeta = const VerificationMeta(
    'codigoParcela',
  );
  @override
  late final GeneratedColumn<String> codigoParcela = GeneratedColumn<String>(
    'codigo_parcela',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _ubicacionVinedoMeta = const VerificationMeta(
    'ubicacionVinedo',
  );
  @override
  late final GeneratedColumn<String> ubicacionVinedo = GeneratedColumn<String>(
    'ubicacion_vinedo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _variedadPrincipalMeta = const VerificationMeta(
    'variedadPrincipal',
  );
  @override
  late final GeneratedColumn<String> variedadPrincipal =
      GeneratedColumn<String>(
        'variedad_principal',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    nombreProveedor,
    codigoParcela,
    ubicacionVinedo,
    variedadPrincipal,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'proveedores_parcelas';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProveedorParcelaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('nombre_proveedor')) {
      context.handle(
        _nombreProveedorMeta,
        nombreProveedor.isAcceptableOrUnknown(
          data['nombre_proveedor']!,
          _nombreProveedorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nombreProveedorMeta);
    }
    if (data.containsKey('codigo_parcela')) {
      context.handle(
        _codigoParcelaMeta,
        codigoParcela.isAcceptableOrUnknown(
          data['codigo_parcela']!,
          _codigoParcelaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_codigoParcelaMeta);
    }
    if (data.containsKey('ubicacion_vinedo')) {
      context.handle(
        _ubicacionVinedoMeta,
        ubicacionVinedo.isAcceptableOrUnknown(
          data['ubicacion_vinedo']!,
          _ubicacionVinedoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ubicacionVinedoMeta);
    }
    if (data.containsKey('variedad_principal')) {
      context.handle(
        _variedadPrincipalMeta,
        variedadPrincipal.isAcceptableOrUnknown(
          data['variedad_principal']!,
          _variedadPrincipalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_variedadPrincipalMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProveedorParcelaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProveedorParcelaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      nombreProveedor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre_proveedor'],
      )!,
      codigoParcela: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo_parcela'],
      )!,
      ubicacionVinedo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ubicacion_vinedo'],
      )!,
      variedadPrincipal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}variedad_principal'],
      )!,
    );
  }

  @override
  $ProveedoresParcelasTable createAlias(String alias) {
    return $ProveedoresParcelasTable(attachedDatabase, alias);
  }
}

class ProveedorParcelaRow extends DataClass
    implements Insertable<ProveedorParcelaRow> {
  final String id;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String nombreProveedor;
  final String codigoParcela;
  final String ubicacionVinedo;
  final String variedadPrincipal;
  const ProveedorParcelaRow({
    required this.id,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.nombreProveedor,
    required this.codigoParcela,
    required this.ubicacionVinedo,
    required this.variedadPrincipal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['nombre_proveedor'] = Variable<String>(nombreProveedor);
    map['codigo_parcela'] = Variable<String>(codigoParcela);
    map['ubicacion_vinedo'] = Variable<String>(ubicacionVinedo);
    map['variedad_principal'] = Variable<String>(variedadPrincipal);
    return map;
  }

  ProveedoresParcelasCompanion toCompanion(bool nullToAbsent) {
    return ProveedoresParcelasCompanion(
      id: Value(id),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      nombreProveedor: Value(nombreProveedor),
      codigoParcela: Value(codigoParcela),
      ubicacionVinedo: Value(ubicacionVinedo),
      variedadPrincipal: Value(variedadPrincipal),
    );
  }

  factory ProveedorParcelaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProveedorParcelaRow(
      id: serializer.fromJson<String>(json['id']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      nombreProveedor: serializer.fromJson<String>(json['nombreProveedor']),
      codigoParcela: serializer.fromJson<String>(json['codigoParcela']),
      ubicacionVinedo: serializer.fromJson<String>(json['ubicacionVinedo']),
      variedadPrincipal: serializer.fromJson<String>(json['variedadPrincipal']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'nombreProveedor': serializer.toJson<String>(nombreProveedor),
      'codigoParcela': serializer.toJson<String>(codigoParcela),
      'ubicacionVinedo': serializer.toJson<String>(ubicacionVinedo),
      'variedadPrincipal': serializer.toJson<String>(variedadPrincipal),
    };
  }

  ProveedorParcelaRow copyWith({
    String? id,
    String? syncStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
    String? nombreProveedor,
    String? codigoParcela,
    String? ubicacionVinedo,
    String? variedadPrincipal,
  }) => ProveedorParcelaRow(
    id: id ?? this.id,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    nombreProveedor: nombreProveedor ?? this.nombreProveedor,
    codigoParcela: codigoParcela ?? this.codigoParcela,
    ubicacionVinedo: ubicacionVinedo ?? this.ubicacionVinedo,
    variedadPrincipal: variedadPrincipal ?? this.variedadPrincipal,
  );
  ProveedorParcelaRow copyWithCompanion(ProveedoresParcelasCompanion data) {
    return ProveedorParcelaRow(
      id: data.id.present ? data.id.value : this.id,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      nombreProveedor: data.nombreProveedor.present
          ? data.nombreProveedor.value
          : this.nombreProveedor,
      codigoParcela: data.codigoParcela.present
          ? data.codigoParcela.value
          : this.codigoParcela,
      ubicacionVinedo: data.ubicacionVinedo.present
          ? data.ubicacionVinedo.value
          : this.ubicacionVinedo,
      variedadPrincipal: data.variedadPrincipal.present
          ? data.variedadPrincipal.value
          : this.variedadPrincipal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProveedorParcelaRow(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('nombreProveedor: $nombreProveedor, ')
          ..write('codigoParcela: $codigoParcela, ')
          ..write('ubicacionVinedo: $ubicacionVinedo, ')
          ..write('variedadPrincipal: $variedadPrincipal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    nombreProveedor,
    codigoParcela,
    ubicacionVinedo,
    variedadPrincipal,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProveedorParcelaRow &&
          other.id == this.id &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.nombreProveedor == this.nombreProveedor &&
          other.codigoParcela == this.codigoParcela &&
          other.ubicacionVinedo == this.ubicacionVinedo &&
          other.variedadPrincipal == this.variedadPrincipal);
}

class ProveedoresParcelasCompanion
    extends UpdateCompanion<ProveedorParcelaRow> {
  final Value<String> id;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> nombreProveedor;
  final Value<String> codigoParcela;
  final Value<String> ubicacionVinedo;
  final Value<String> variedadPrincipal;
  final Value<int> rowid;
  const ProveedoresParcelasCompanion({
    this.id = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.nombreProveedor = const Value.absent(),
    this.codigoParcela = const Value.absent(),
    this.ubicacionVinedo = const Value.absent(),
    this.variedadPrincipal = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProveedoresParcelasCompanion.insert({
    required String id,
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isDeleted = const Value.absent(),
    required String nombreProveedor,
    required String codigoParcela,
    required String ubicacionVinedo,
    required String variedadPrincipal,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       nombreProveedor = Value(nombreProveedor),
       codigoParcela = Value(codigoParcela),
       ubicacionVinedo = Value(ubicacionVinedo),
       variedadPrincipal = Value(variedadPrincipal);
  static Insertable<ProveedorParcelaRow> custom({
    Expression<String>? id,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? nombreProveedor,
    Expression<String>? codigoParcela,
    Expression<String>? ubicacionVinedo,
    Expression<String>? variedadPrincipal,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (nombreProveedor != null) 'nombre_proveedor': nombreProveedor,
      if (codigoParcela != null) 'codigo_parcela': codigoParcela,
      if (ubicacionVinedo != null) 'ubicacion_vinedo': ubicacionVinedo,
      if (variedadPrincipal != null) 'variedad_principal': variedadPrincipal,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProveedoresParcelasCompanion copyWith({
    Value<String>? id,
    Value<String>? syncStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? nombreProveedor,
    Value<String>? codigoParcela,
    Value<String>? ubicacionVinedo,
    Value<String>? variedadPrincipal,
    Value<int>? rowid,
  }) {
    return ProveedoresParcelasCompanion(
      id: id ?? this.id,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      nombreProveedor: nombreProveedor ?? this.nombreProveedor,
      codigoParcela: codigoParcela ?? this.codigoParcela,
      ubicacionVinedo: ubicacionVinedo ?? this.ubicacionVinedo,
      variedadPrincipal: variedadPrincipal ?? this.variedadPrincipal,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (nombreProveedor.present) {
      map['nombre_proveedor'] = Variable<String>(nombreProveedor.value);
    }
    if (codigoParcela.present) {
      map['codigo_parcela'] = Variable<String>(codigoParcela.value);
    }
    if (ubicacionVinedo.present) {
      map['ubicacion_vinedo'] = Variable<String>(ubicacionVinedo.value);
    }
    if (variedadPrincipal.present) {
      map['variedad_principal'] = Variable<String>(variedadPrincipal.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProveedoresParcelasCompanion(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('nombreProveedor: $nombreProveedor, ')
          ..write('codigoParcela: $codigoParcela, ')
          ..write('ubicacionVinedo: $ubicacionVinedo, ')
          ..write('variedadPrincipal: $variedadPrincipal, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MuestreosMadurezTable extends MuestreosMadurez
    with TableInfo<$MuestreosMadurezTable, MuestreoMadurezRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MuestreosMadurezTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _proveedorParcelaIdMeta =
      const VerificationMeta('proveedorParcelaId');
  @override
  late final GeneratedColumn<String> proveedorParcelaId =
      GeneratedColumn<String>(
        'proveedor_parcela_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES proveedores_parcelas (id) ON DELETE RESTRICT',
        ),
      );
  static const VerificationMeta _usuarioIdMeta = const VerificationMeta(
    'usuarioId',
  );
  @override
  late final GeneratedColumn<String> usuarioId = GeneratedColumn<String>(
    'usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _fechaMuestreoMeta = const VerificationMeta(
    'fechaMuestreo',
  );
  @override
  late final GeneratedColumn<DateTime> fechaMuestreo =
      GeneratedColumn<DateTime>(
        'fecha_muestreo',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _variedadUvaMeta = const VerificationMeta(
    'variedadUva',
  );
  @override
  late final GeneratedColumn<String> variedadUva = GeneratedColumn<String>(
    'variedad_uva',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradosBrixMeta = const VerificationMeta(
    'gradosBrix',
  );
  @override
  late final GeneratedColumn<double> gradosBrix = GeneratedColumn<double>(
    'grados_brix',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phMeta = const VerificationMeta('ph');
  @override
  late final GeneratedColumn<double> ph = GeneratedColumn<double>(
    'ph',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acidezTotalGlMeta = const VerificationMeta(
    'acidezTotalGl',
  );
  @override
  late final GeneratedColumn<double> acidezTotalGl = GeneratedColumn<double>(
    'acidez_total_gl',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estadoSanitarioMeta = const VerificationMeta(
    'estadoSanitario',
  );
  @override
  late final GeneratedColumn<String> estadoSanitario = GeneratedColumn<String>(
    'estado_sanitario',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _autorizadoCosechaMeta = const VerificationMeta(
    'autorizadoCosecha',
  );
  @override
  late final GeneratedColumn<bool> autorizadoCosecha = GeneratedColumn<bool>(
    'autorizado_cosecha',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("autorizado_cosecha" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _observacionesMeta = const VerificationMeta(
    'observaciones',
  );
  @override
  late final GeneratedColumn<String> observaciones = GeneratedColumn<String>(
    'observaciones',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    proveedorParcelaId,
    usuarioId,
    fechaMuestreo,
    variedadUva,
    gradosBrix,
    ph,
    acidezTotalGl,
    estadoSanitario,
    autorizadoCosecha,
    observaciones,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'muestreos_madurez';
  @override
  VerificationContext validateIntegrity(
    Insertable<MuestreoMadurezRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('proveedor_parcela_id')) {
      context.handle(
        _proveedorParcelaIdMeta,
        proveedorParcelaId.isAcceptableOrUnknown(
          data['proveedor_parcela_id']!,
          _proveedorParcelaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_proveedorParcelaIdMeta);
    }
    if (data.containsKey('usuario_id')) {
      context.handle(
        _usuarioIdMeta,
        usuarioId.isAcceptableOrUnknown(data['usuario_id']!, _usuarioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_usuarioIdMeta);
    }
    if (data.containsKey('fecha_muestreo')) {
      context.handle(
        _fechaMuestreoMeta,
        fechaMuestreo.isAcceptableOrUnknown(
          data['fecha_muestreo']!,
          _fechaMuestreoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaMuestreoMeta);
    }
    if (data.containsKey('variedad_uva')) {
      context.handle(
        _variedadUvaMeta,
        variedadUva.isAcceptableOrUnknown(
          data['variedad_uva']!,
          _variedadUvaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_variedadUvaMeta);
    }
    if (data.containsKey('grados_brix')) {
      context.handle(
        _gradosBrixMeta,
        gradosBrix.isAcceptableOrUnknown(data['grados_brix']!, _gradosBrixMeta),
      );
    } else if (isInserting) {
      context.missing(_gradosBrixMeta);
    }
    if (data.containsKey('ph')) {
      context.handle(_phMeta, ph.isAcceptableOrUnknown(data['ph']!, _phMeta));
    } else if (isInserting) {
      context.missing(_phMeta);
    }
    if (data.containsKey('acidez_total_gl')) {
      context.handle(
        _acidezTotalGlMeta,
        acidezTotalGl.isAcceptableOrUnknown(
          data['acidez_total_gl']!,
          _acidezTotalGlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_acidezTotalGlMeta);
    }
    if (data.containsKey('estado_sanitario')) {
      context.handle(
        _estadoSanitarioMeta,
        estadoSanitario.isAcceptableOrUnknown(
          data['estado_sanitario']!,
          _estadoSanitarioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_estadoSanitarioMeta);
    }
    if (data.containsKey('autorizado_cosecha')) {
      context.handle(
        _autorizadoCosechaMeta,
        autorizadoCosecha.isAcceptableOrUnknown(
          data['autorizado_cosecha']!,
          _autorizadoCosechaMeta,
        ),
      );
    }
    if (data.containsKey('observaciones')) {
      context.handle(
        _observacionesMeta,
        observaciones.isAcceptableOrUnknown(
          data['observaciones']!,
          _observacionesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MuestreoMadurezRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MuestreoMadurezRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      proveedorParcelaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}proveedor_parcela_id'],
      )!,
      usuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}usuario_id'],
      )!,
      fechaMuestreo: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_muestreo'],
      )!,
      variedadUva: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}variedad_uva'],
      )!,
      gradosBrix: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grados_brix'],
      )!,
      ph: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ph'],
      )!,
      acidezTotalGl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}acidez_total_gl'],
      )!,
      estadoSanitario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado_sanitario'],
      )!,
      autorizadoCosecha: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}autorizado_cosecha'],
      )!,
      observaciones: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observaciones'],
      ),
    );
  }

  @override
  $MuestreosMadurezTable createAlias(String alias) {
    return $MuestreosMadurezTable(attachedDatabase, alias);
  }
}

class MuestreoMadurezRow extends DataClass
    implements Insertable<MuestreoMadurezRow> {
  final String id;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String proveedorParcelaId;
  final String usuarioId;
  final DateTime fechaMuestreo;
  final String variedadUva;
  final double gradosBrix;
  final double ph;
  final double acidezTotalGl;
  final String estadoSanitario;
  final bool autorizadoCosecha;
  final String? observaciones;
  const MuestreoMadurezRow({
    required this.id,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.proveedorParcelaId,
    required this.usuarioId,
    required this.fechaMuestreo,
    required this.variedadUva,
    required this.gradosBrix,
    required this.ph,
    required this.acidezTotalGl,
    required this.estadoSanitario,
    required this.autorizadoCosecha,
    this.observaciones,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['proveedor_parcela_id'] = Variable<String>(proveedorParcelaId);
    map['usuario_id'] = Variable<String>(usuarioId);
    map['fecha_muestreo'] = Variable<DateTime>(fechaMuestreo);
    map['variedad_uva'] = Variable<String>(variedadUva);
    map['grados_brix'] = Variable<double>(gradosBrix);
    map['ph'] = Variable<double>(ph);
    map['acidez_total_gl'] = Variable<double>(acidezTotalGl);
    map['estado_sanitario'] = Variable<String>(estadoSanitario);
    map['autorizado_cosecha'] = Variable<bool>(autorizadoCosecha);
    if (!nullToAbsent || observaciones != null) {
      map['observaciones'] = Variable<String>(observaciones);
    }
    return map;
  }

  MuestreosMadurezCompanion toCompanion(bool nullToAbsent) {
    return MuestreosMadurezCompanion(
      id: Value(id),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      proveedorParcelaId: Value(proveedorParcelaId),
      usuarioId: Value(usuarioId),
      fechaMuestreo: Value(fechaMuestreo),
      variedadUva: Value(variedadUva),
      gradosBrix: Value(gradosBrix),
      ph: Value(ph),
      acidezTotalGl: Value(acidezTotalGl),
      estadoSanitario: Value(estadoSanitario),
      autorizadoCosecha: Value(autorizadoCosecha),
      observaciones: observaciones == null && nullToAbsent
          ? const Value.absent()
          : Value(observaciones),
    );
  }

  factory MuestreoMadurezRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MuestreoMadurezRow(
      id: serializer.fromJson<String>(json['id']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      proveedorParcelaId: serializer.fromJson<String>(
        json['proveedorParcelaId'],
      ),
      usuarioId: serializer.fromJson<String>(json['usuarioId']),
      fechaMuestreo: serializer.fromJson<DateTime>(json['fechaMuestreo']),
      variedadUva: serializer.fromJson<String>(json['variedadUva']),
      gradosBrix: serializer.fromJson<double>(json['gradosBrix']),
      ph: serializer.fromJson<double>(json['ph']),
      acidezTotalGl: serializer.fromJson<double>(json['acidezTotalGl']),
      estadoSanitario: serializer.fromJson<String>(json['estadoSanitario']),
      autorizadoCosecha: serializer.fromJson<bool>(json['autorizadoCosecha']),
      observaciones: serializer.fromJson<String?>(json['observaciones']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'proveedorParcelaId': serializer.toJson<String>(proveedorParcelaId),
      'usuarioId': serializer.toJson<String>(usuarioId),
      'fechaMuestreo': serializer.toJson<DateTime>(fechaMuestreo),
      'variedadUva': serializer.toJson<String>(variedadUva),
      'gradosBrix': serializer.toJson<double>(gradosBrix),
      'ph': serializer.toJson<double>(ph),
      'acidezTotalGl': serializer.toJson<double>(acidezTotalGl),
      'estadoSanitario': serializer.toJson<String>(estadoSanitario),
      'autorizadoCosecha': serializer.toJson<bool>(autorizadoCosecha),
      'observaciones': serializer.toJson<String?>(observaciones),
    };
  }

  MuestreoMadurezRow copyWith({
    String? id,
    String? syncStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
    String? proveedorParcelaId,
    String? usuarioId,
    DateTime? fechaMuestreo,
    String? variedadUva,
    double? gradosBrix,
    double? ph,
    double? acidezTotalGl,
    String? estadoSanitario,
    bool? autorizadoCosecha,
    Value<String?> observaciones = const Value.absent(),
  }) => MuestreoMadurezRow(
    id: id ?? this.id,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    proveedorParcelaId: proveedorParcelaId ?? this.proveedorParcelaId,
    usuarioId: usuarioId ?? this.usuarioId,
    fechaMuestreo: fechaMuestreo ?? this.fechaMuestreo,
    variedadUva: variedadUva ?? this.variedadUva,
    gradosBrix: gradosBrix ?? this.gradosBrix,
    ph: ph ?? this.ph,
    acidezTotalGl: acidezTotalGl ?? this.acidezTotalGl,
    estadoSanitario: estadoSanitario ?? this.estadoSanitario,
    autorizadoCosecha: autorizadoCosecha ?? this.autorizadoCosecha,
    observaciones: observaciones.present
        ? observaciones.value
        : this.observaciones,
  );
  MuestreoMadurezRow copyWithCompanion(MuestreosMadurezCompanion data) {
    return MuestreoMadurezRow(
      id: data.id.present ? data.id.value : this.id,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      proveedorParcelaId: data.proveedorParcelaId.present
          ? data.proveedorParcelaId.value
          : this.proveedorParcelaId,
      usuarioId: data.usuarioId.present ? data.usuarioId.value : this.usuarioId,
      fechaMuestreo: data.fechaMuestreo.present
          ? data.fechaMuestreo.value
          : this.fechaMuestreo,
      variedadUva: data.variedadUva.present
          ? data.variedadUva.value
          : this.variedadUva,
      gradosBrix: data.gradosBrix.present
          ? data.gradosBrix.value
          : this.gradosBrix,
      ph: data.ph.present ? data.ph.value : this.ph,
      acidezTotalGl: data.acidezTotalGl.present
          ? data.acidezTotalGl.value
          : this.acidezTotalGl,
      estadoSanitario: data.estadoSanitario.present
          ? data.estadoSanitario.value
          : this.estadoSanitario,
      autorizadoCosecha: data.autorizadoCosecha.present
          ? data.autorizadoCosecha.value
          : this.autorizadoCosecha,
      observaciones: data.observaciones.present
          ? data.observaciones.value
          : this.observaciones,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MuestreoMadurezRow(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('proveedorParcelaId: $proveedorParcelaId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('fechaMuestreo: $fechaMuestreo, ')
          ..write('variedadUva: $variedadUva, ')
          ..write('gradosBrix: $gradosBrix, ')
          ..write('ph: $ph, ')
          ..write('acidezTotalGl: $acidezTotalGl, ')
          ..write('estadoSanitario: $estadoSanitario, ')
          ..write('autorizadoCosecha: $autorizadoCosecha, ')
          ..write('observaciones: $observaciones')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    proveedorParcelaId,
    usuarioId,
    fechaMuestreo,
    variedadUva,
    gradosBrix,
    ph,
    acidezTotalGl,
    estadoSanitario,
    autorizadoCosecha,
    observaciones,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MuestreoMadurezRow &&
          other.id == this.id &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.proveedorParcelaId == this.proveedorParcelaId &&
          other.usuarioId == this.usuarioId &&
          other.fechaMuestreo == this.fechaMuestreo &&
          other.variedadUva == this.variedadUva &&
          other.gradosBrix == this.gradosBrix &&
          other.ph == this.ph &&
          other.acidezTotalGl == this.acidezTotalGl &&
          other.estadoSanitario == this.estadoSanitario &&
          other.autorizadoCosecha == this.autorizadoCosecha &&
          other.observaciones == this.observaciones);
}

class MuestreosMadurezCompanion extends UpdateCompanion<MuestreoMadurezRow> {
  final Value<String> id;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> proveedorParcelaId;
  final Value<String> usuarioId;
  final Value<DateTime> fechaMuestreo;
  final Value<String> variedadUva;
  final Value<double> gradosBrix;
  final Value<double> ph;
  final Value<double> acidezTotalGl;
  final Value<String> estadoSanitario;
  final Value<bool> autorizadoCosecha;
  final Value<String?> observaciones;
  final Value<int> rowid;
  const MuestreosMadurezCompanion({
    this.id = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.proveedorParcelaId = const Value.absent(),
    this.usuarioId = const Value.absent(),
    this.fechaMuestreo = const Value.absent(),
    this.variedadUva = const Value.absent(),
    this.gradosBrix = const Value.absent(),
    this.ph = const Value.absent(),
    this.acidezTotalGl = const Value.absent(),
    this.estadoSanitario = const Value.absent(),
    this.autorizadoCosecha = const Value.absent(),
    this.observaciones = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MuestreosMadurezCompanion.insert({
    required String id,
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isDeleted = const Value.absent(),
    required String proveedorParcelaId,
    required String usuarioId,
    required DateTime fechaMuestreo,
    required String variedadUva,
    required double gradosBrix,
    required double ph,
    required double acidezTotalGl,
    required String estadoSanitario,
    this.autorizadoCosecha = const Value.absent(),
    this.observaciones = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       proveedorParcelaId = Value(proveedorParcelaId),
       usuarioId = Value(usuarioId),
       fechaMuestreo = Value(fechaMuestreo),
       variedadUva = Value(variedadUva),
       gradosBrix = Value(gradosBrix),
       ph = Value(ph),
       acidezTotalGl = Value(acidezTotalGl),
       estadoSanitario = Value(estadoSanitario);
  static Insertable<MuestreoMadurezRow> custom({
    Expression<String>? id,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? proveedorParcelaId,
    Expression<String>? usuarioId,
    Expression<DateTime>? fechaMuestreo,
    Expression<String>? variedadUva,
    Expression<double>? gradosBrix,
    Expression<double>? ph,
    Expression<double>? acidezTotalGl,
    Expression<String>? estadoSanitario,
    Expression<bool>? autorizadoCosecha,
    Expression<String>? observaciones,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (proveedorParcelaId != null)
        'proveedor_parcela_id': proveedorParcelaId,
      if (usuarioId != null) 'usuario_id': usuarioId,
      if (fechaMuestreo != null) 'fecha_muestreo': fechaMuestreo,
      if (variedadUva != null) 'variedad_uva': variedadUva,
      if (gradosBrix != null) 'grados_brix': gradosBrix,
      if (ph != null) 'ph': ph,
      if (acidezTotalGl != null) 'acidez_total_gl': acidezTotalGl,
      if (estadoSanitario != null) 'estado_sanitario': estadoSanitario,
      if (autorizadoCosecha != null) 'autorizado_cosecha': autorizadoCosecha,
      if (observaciones != null) 'observaciones': observaciones,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MuestreosMadurezCompanion copyWith({
    Value<String>? id,
    Value<String>? syncStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? proveedorParcelaId,
    Value<String>? usuarioId,
    Value<DateTime>? fechaMuestreo,
    Value<String>? variedadUva,
    Value<double>? gradosBrix,
    Value<double>? ph,
    Value<double>? acidezTotalGl,
    Value<String>? estadoSanitario,
    Value<bool>? autorizadoCosecha,
    Value<String?>? observaciones,
    Value<int>? rowid,
  }) {
    return MuestreosMadurezCompanion(
      id: id ?? this.id,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      proveedorParcelaId: proveedorParcelaId ?? this.proveedorParcelaId,
      usuarioId: usuarioId ?? this.usuarioId,
      fechaMuestreo: fechaMuestreo ?? this.fechaMuestreo,
      variedadUva: variedadUva ?? this.variedadUva,
      gradosBrix: gradosBrix ?? this.gradosBrix,
      ph: ph ?? this.ph,
      acidezTotalGl: acidezTotalGl ?? this.acidezTotalGl,
      estadoSanitario: estadoSanitario ?? this.estadoSanitario,
      autorizadoCosecha: autorizadoCosecha ?? this.autorizadoCosecha,
      observaciones: observaciones ?? this.observaciones,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (proveedorParcelaId.present) {
      map['proveedor_parcela_id'] = Variable<String>(proveedorParcelaId.value);
    }
    if (usuarioId.present) {
      map['usuario_id'] = Variable<String>(usuarioId.value);
    }
    if (fechaMuestreo.present) {
      map['fecha_muestreo'] = Variable<DateTime>(fechaMuestreo.value);
    }
    if (variedadUva.present) {
      map['variedad_uva'] = Variable<String>(variedadUva.value);
    }
    if (gradosBrix.present) {
      map['grados_brix'] = Variable<double>(gradosBrix.value);
    }
    if (ph.present) {
      map['ph'] = Variable<double>(ph.value);
    }
    if (acidezTotalGl.present) {
      map['acidez_total_gl'] = Variable<double>(acidezTotalGl.value);
    }
    if (estadoSanitario.present) {
      map['estado_sanitario'] = Variable<String>(estadoSanitario.value);
    }
    if (autorizadoCosecha.present) {
      map['autorizado_cosecha'] = Variable<bool>(autorizadoCosecha.value);
    }
    if (observaciones.present) {
      map['observaciones'] = Variable<String>(observaciones.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MuestreosMadurezCompanion(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('proveedorParcelaId: $proveedorParcelaId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('fechaMuestreo: $fechaMuestreo, ')
          ..write('variedadUva: $variedadUva, ')
          ..write('gradosBrix: $gradosBrix, ')
          ..write('ph: $ph, ')
          ..write('acidezTotalGl: $acidezTotalGl, ')
          ..write('estadoSanitario: $estadoSanitario, ')
          ..write('autorizadoCosecha: $autorizadoCosecha, ')
          ..write('observaciones: $observaciones, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LotesVinoTable extends LotesVino
    with TableInfo<$LotesVinoTable, LoteVinoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LotesVinoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _parametroFermentacionIdMeta =
      const VerificationMeta('parametroFermentacionId');
  @override
  late final GeneratedColumn<String> parametroFermentacionId =
      GeneratedColumn<String>(
        'parametro_fermentacion_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES parametros_fermentacion (id) ON DELETE RESTRICT',
        ),
      );
  static const VerificationMeta _recipienteActualIdMeta =
      const VerificationMeta('recipienteActualId');
  @override
  late final GeneratedColumn<String> recipienteActualId =
      GeneratedColumn<String>(
        'recipiente_actual_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES recipientes (id) ON DELETE RESTRICT',
        ),
      );
  static const VerificationMeta _codigoLoteMeta = const VerificationMeta(
    'codigoLote',
  );
  @override
  late final GeneratedColumn<String> codigoLote = GeneratedColumn<String>(
    'codigo_lote',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _anioCampanaMeta = const VerificationMeta(
    'anioCampana',
  );
  @override
  late final GeneratedColumn<int> anioCampana = GeneratedColumn<int>(
    'anio_campana',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _variedadUvaMeta = const VerificationMeta(
    'variedadUva',
  );
  @override
  late final GeneratedColumn<String> variedadUva = GeneratedColumn<String>(
    'variedad_uva',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _etapaActualMeta = const VerificationMeta(
    'etapaActual',
  );
  @override
  late final GeneratedColumn<String> etapaActual = GeneratedColumn<String>(
    'etapa_actual',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rendimientoMostoLitrosMeta =
      const VerificationMeta('rendimientoMostoLitros');
  @override
  late final GeneratedColumn<double> rendimientoMostoLitros =
      GeneratedColumn<double>(
        'rendimiento_mosto_litros',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _correccionAzucarGlMeta =
      const VerificationMeta('correccionAzucarGl');
  @override
  late final GeneratedColumn<double> correccionAzucarGl =
      GeneratedColumn<double>(
        'correccion_azucar_gl',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _correccionAcidezGlMeta =
      const VerificationMeta('correccionAcidezGl');
  @override
  late final GeneratedColumn<double> correccionAcidezGl =
      GeneratedColumn<double>(
        'correccion_acidez_gl',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _volumenActualLitrosMeta =
      const VerificationMeta('volumenActualLitros');
  @override
  late final GeneratedColumn<double> volumenActualLitros =
      GeneratedColumn<double>(
        'volumen_actual_litros',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _fechaInicioMeta = const VerificationMeta(
    'fechaInicio',
  );
  @override
  late final GeneratedColumn<DateTime> fechaInicio = GeneratedColumn<DateTime>(
    'fecha_inicio',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    parametroFermentacionId,
    recipienteActualId,
    codigoLote,
    anioCampana,
    variedadUva,
    etapaActual,
    rendimientoMostoLitros,
    correccionAzucarGl,
    correccionAcidezGl,
    volumenActualLitros,
    fechaInicio,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lotes_vino';
  @override
  VerificationContext validateIntegrity(
    Insertable<LoteVinoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('parametro_fermentacion_id')) {
      context.handle(
        _parametroFermentacionIdMeta,
        parametroFermentacionId.isAcceptableOrUnknown(
          data['parametro_fermentacion_id']!,
          _parametroFermentacionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_parametroFermentacionIdMeta);
    }
    if (data.containsKey('recipiente_actual_id')) {
      context.handle(
        _recipienteActualIdMeta,
        recipienteActualId.isAcceptableOrUnknown(
          data['recipiente_actual_id']!,
          _recipienteActualIdMeta,
        ),
      );
    }
    if (data.containsKey('codigo_lote')) {
      context.handle(
        _codigoLoteMeta,
        codigoLote.isAcceptableOrUnknown(data['codigo_lote']!, _codigoLoteMeta),
      );
    } else if (isInserting) {
      context.missing(_codigoLoteMeta);
    }
    if (data.containsKey('anio_campana')) {
      context.handle(
        _anioCampanaMeta,
        anioCampana.isAcceptableOrUnknown(
          data['anio_campana']!,
          _anioCampanaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_anioCampanaMeta);
    }
    if (data.containsKey('variedad_uva')) {
      context.handle(
        _variedadUvaMeta,
        variedadUva.isAcceptableOrUnknown(
          data['variedad_uva']!,
          _variedadUvaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_variedadUvaMeta);
    }
    if (data.containsKey('etapa_actual')) {
      context.handle(
        _etapaActualMeta,
        etapaActual.isAcceptableOrUnknown(
          data['etapa_actual']!,
          _etapaActualMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_etapaActualMeta);
    }
    if (data.containsKey('rendimiento_mosto_litros')) {
      context.handle(
        _rendimientoMostoLitrosMeta,
        rendimientoMostoLitros.isAcceptableOrUnknown(
          data['rendimiento_mosto_litros']!,
          _rendimientoMostoLitrosMeta,
        ),
      );
    }
    if (data.containsKey('correccion_azucar_gl')) {
      context.handle(
        _correccionAzucarGlMeta,
        correccionAzucarGl.isAcceptableOrUnknown(
          data['correccion_azucar_gl']!,
          _correccionAzucarGlMeta,
        ),
      );
    }
    if (data.containsKey('correccion_acidez_gl')) {
      context.handle(
        _correccionAcidezGlMeta,
        correccionAcidezGl.isAcceptableOrUnknown(
          data['correccion_acidez_gl']!,
          _correccionAcidezGlMeta,
        ),
      );
    }
    if (data.containsKey('volumen_actual_litros')) {
      context.handle(
        _volumenActualLitrosMeta,
        volumenActualLitros.isAcceptableOrUnknown(
          data['volumen_actual_litros']!,
          _volumenActualLitrosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_volumenActualLitrosMeta);
    }
    if (data.containsKey('fecha_inicio')) {
      context.handle(
        _fechaInicioMeta,
        fechaInicio.isAcceptableOrUnknown(
          data['fecha_inicio']!,
          _fechaInicioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaInicioMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {codigoLote, anioCampana},
  ];
  @override
  LoteVinoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LoteVinoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      parametroFermentacionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parametro_fermentacion_id'],
      )!,
      recipienteActualId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipiente_actual_id'],
      ),
      codigoLote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo_lote'],
      )!,
      anioCampana: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}anio_campana'],
      )!,
      variedadUva: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}variedad_uva'],
      )!,
      etapaActual: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}etapa_actual'],
      )!,
      rendimientoMostoLitros: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rendimiento_mosto_litros'],
      )!,
      correccionAzucarGl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}correccion_azucar_gl'],
      )!,
      correccionAcidezGl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}correccion_acidez_gl'],
      )!,
      volumenActualLitros: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volumen_actual_litros'],
      )!,
      fechaInicio: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_inicio'],
      )!,
    );
  }

  @override
  $LotesVinoTable createAlias(String alias) {
    return $LotesVinoTable(attachedDatabase, alias);
  }
}

class LoteVinoRow extends DataClass implements Insertable<LoteVinoRow> {
  final String id;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String parametroFermentacionId;
  final String? recipienteActualId;
  final String codigoLote;
  final int anioCampana;
  final String variedadUva;
  final String etapaActual;
  final double rendimientoMostoLitros;
  final double correccionAzucarGl;
  final double correccionAcidezGl;
  final double volumenActualLitros;
  final DateTime fechaInicio;
  const LoteVinoRow({
    required this.id,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.parametroFermentacionId,
    this.recipienteActualId,
    required this.codigoLote,
    required this.anioCampana,
    required this.variedadUva,
    required this.etapaActual,
    required this.rendimientoMostoLitros,
    required this.correccionAzucarGl,
    required this.correccionAcidezGl,
    required this.volumenActualLitros,
    required this.fechaInicio,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['parametro_fermentacion_id'] = Variable<String>(
      parametroFermentacionId,
    );
    if (!nullToAbsent || recipienteActualId != null) {
      map['recipiente_actual_id'] = Variable<String>(recipienteActualId);
    }
    map['codigo_lote'] = Variable<String>(codigoLote);
    map['anio_campana'] = Variable<int>(anioCampana);
    map['variedad_uva'] = Variable<String>(variedadUva);
    map['etapa_actual'] = Variable<String>(etapaActual);
    map['rendimiento_mosto_litros'] = Variable<double>(rendimientoMostoLitros);
    map['correccion_azucar_gl'] = Variable<double>(correccionAzucarGl);
    map['correccion_acidez_gl'] = Variable<double>(correccionAcidezGl);
    map['volumen_actual_litros'] = Variable<double>(volumenActualLitros);
    map['fecha_inicio'] = Variable<DateTime>(fechaInicio);
    return map;
  }

  LotesVinoCompanion toCompanion(bool nullToAbsent) {
    return LotesVinoCompanion(
      id: Value(id),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      parametroFermentacionId: Value(parametroFermentacionId),
      recipienteActualId: recipienteActualId == null && nullToAbsent
          ? const Value.absent()
          : Value(recipienteActualId),
      codigoLote: Value(codigoLote),
      anioCampana: Value(anioCampana),
      variedadUva: Value(variedadUva),
      etapaActual: Value(etapaActual),
      rendimientoMostoLitros: Value(rendimientoMostoLitros),
      correccionAzucarGl: Value(correccionAzucarGl),
      correccionAcidezGl: Value(correccionAcidezGl),
      volumenActualLitros: Value(volumenActualLitros),
      fechaInicio: Value(fechaInicio),
    );
  }

  factory LoteVinoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LoteVinoRow(
      id: serializer.fromJson<String>(json['id']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      parametroFermentacionId: serializer.fromJson<String>(
        json['parametroFermentacionId'],
      ),
      recipienteActualId: serializer.fromJson<String?>(
        json['recipienteActualId'],
      ),
      codigoLote: serializer.fromJson<String>(json['codigoLote']),
      anioCampana: serializer.fromJson<int>(json['anioCampana']),
      variedadUva: serializer.fromJson<String>(json['variedadUva']),
      etapaActual: serializer.fromJson<String>(json['etapaActual']),
      rendimientoMostoLitros: serializer.fromJson<double>(
        json['rendimientoMostoLitros'],
      ),
      correccionAzucarGl: serializer.fromJson<double>(
        json['correccionAzucarGl'],
      ),
      correccionAcidezGl: serializer.fromJson<double>(
        json['correccionAcidezGl'],
      ),
      volumenActualLitros: serializer.fromJson<double>(
        json['volumenActualLitros'],
      ),
      fechaInicio: serializer.fromJson<DateTime>(json['fechaInicio']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'parametroFermentacionId': serializer.toJson<String>(
        parametroFermentacionId,
      ),
      'recipienteActualId': serializer.toJson<String?>(recipienteActualId),
      'codigoLote': serializer.toJson<String>(codigoLote),
      'anioCampana': serializer.toJson<int>(anioCampana),
      'variedadUva': serializer.toJson<String>(variedadUva),
      'etapaActual': serializer.toJson<String>(etapaActual),
      'rendimientoMostoLitros': serializer.toJson<double>(
        rendimientoMostoLitros,
      ),
      'correccionAzucarGl': serializer.toJson<double>(correccionAzucarGl),
      'correccionAcidezGl': serializer.toJson<double>(correccionAcidezGl),
      'volumenActualLitros': serializer.toJson<double>(volumenActualLitros),
      'fechaInicio': serializer.toJson<DateTime>(fechaInicio),
    };
  }

  LoteVinoRow copyWith({
    String? id,
    String? syncStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
    String? parametroFermentacionId,
    Value<String?> recipienteActualId = const Value.absent(),
    String? codigoLote,
    int? anioCampana,
    String? variedadUva,
    String? etapaActual,
    double? rendimientoMostoLitros,
    double? correccionAzucarGl,
    double? correccionAcidezGl,
    double? volumenActualLitros,
    DateTime? fechaInicio,
  }) => LoteVinoRow(
    id: id ?? this.id,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    parametroFermentacionId:
        parametroFermentacionId ?? this.parametroFermentacionId,
    recipienteActualId: recipienteActualId.present
        ? recipienteActualId.value
        : this.recipienteActualId,
    codigoLote: codigoLote ?? this.codigoLote,
    anioCampana: anioCampana ?? this.anioCampana,
    variedadUva: variedadUva ?? this.variedadUva,
    etapaActual: etapaActual ?? this.etapaActual,
    rendimientoMostoLitros:
        rendimientoMostoLitros ?? this.rendimientoMostoLitros,
    correccionAzucarGl: correccionAzucarGl ?? this.correccionAzucarGl,
    correccionAcidezGl: correccionAcidezGl ?? this.correccionAcidezGl,
    volumenActualLitros: volumenActualLitros ?? this.volumenActualLitros,
    fechaInicio: fechaInicio ?? this.fechaInicio,
  );
  LoteVinoRow copyWithCompanion(LotesVinoCompanion data) {
    return LoteVinoRow(
      id: data.id.present ? data.id.value : this.id,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      parametroFermentacionId: data.parametroFermentacionId.present
          ? data.parametroFermentacionId.value
          : this.parametroFermentacionId,
      recipienteActualId: data.recipienteActualId.present
          ? data.recipienteActualId.value
          : this.recipienteActualId,
      codigoLote: data.codigoLote.present
          ? data.codigoLote.value
          : this.codigoLote,
      anioCampana: data.anioCampana.present
          ? data.anioCampana.value
          : this.anioCampana,
      variedadUva: data.variedadUva.present
          ? data.variedadUva.value
          : this.variedadUva,
      etapaActual: data.etapaActual.present
          ? data.etapaActual.value
          : this.etapaActual,
      rendimientoMostoLitros: data.rendimientoMostoLitros.present
          ? data.rendimientoMostoLitros.value
          : this.rendimientoMostoLitros,
      correccionAzucarGl: data.correccionAzucarGl.present
          ? data.correccionAzucarGl.value
          : this.correccionAzucarGl,
      correccionAcidezGl: data.correccionAcidezGl.present
          ? data.correccionAcidezGl.value
          : this.correccionAcidezGl,
      volumenActualLitros: data.volumenActualLitros.present
          ? data.volumenActualLitros.value
          : this.volumenActualLitros,
      fechaInicio: data.fechaInicio.present
          ? data.fechaInicio.value
          : this.fechaInicio,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LoteVinoRow(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('parametroFermentacionId: $parametroFermentacionId, ')
          ..write('recipienteActualId: $recipienteActualId, ')
          ..write('codigoLote: $codigoLote, ')
          ..write('anioCampana: $anioCampana, ')
          ..write('variedadUva: $variedadUva, ')
          ..write('etapaActual: $etapaActual, ')
          ..write('rendimientoMostoLitros: $rendimientoMostoLitros, ')
          ..write('correccionAzucarGl: $correccionAzucarGl, ')
          ..write('correccionAcidezGl: $correccionAcidezGl, ')
          ..write('volumenActualLitros: $volumenActualLitros, ')
          ..write('fechaInicio: $fechaInicio')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    parametroFermentacionId,
    recipienteActualId,
    codigoLote,
    anioCampana,
    variedadUva,
    etapaActual,
    rendimientoMostoLitros,
    correccionAzucarGl,
    correccionAcidezGl,
    volumenActualLitros,
    fechaInicio,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoteVinoRow &&
          other.id == this.id &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.parametroFermentacionId == this.parametroFermentacionId &&
          other.recipienteActualId == this.recipienteActualId &&
          other.codigoLote == this.codigoLote &&
          other.anioCampana == this.anioCampana &&
          other.variedadUva == this.variedadUva &&
          other.etapaActual == this.etapaActual &&
          other.rendimientoMostoLitros == this.rendimientoMostoLitros &&
          other.correccionAzucarGl == this.correccionAzucarGl &&
          other.correccionAcidezGl == this.correccionAcidezGl &&
          other.volumenActualLitros == this.volumenActualLitros &&
          other.fechaInicio == this.fechaInicio);
}

class LotesVinoCompanion extends UpdateCompanion<LoteVinoRow> {
  final Value<String> id;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> parametroFermentacionId;
  final Value<String?> recipienteActualId;
  final Value<String> codigoLote;
  final Value<int> anioCampana;
  final Value<String> variedadUva;
  final Value<String> etapaActual;
  final Value<double> rendimientoMostoLitros;
  final Value<double> correccionAzucarGl;
  final Value<double> correccionAcidezGl;
  final Value<double> volumenActualLitros;
  final Value<DateTime> fechaInicio;
  final Value<int> rowid;
  const LotesVinoCompanion({
    this.id = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.parametroFermentacionId = const Value.absent(),
    this.recipienteActualId = const Value.absent(),
    this.codigoLote = const Value.absent(),
    this.anioCampana = const Value.absent(),
    this.variedadUva = const Value.absent(),
    this.etapaActual = const Value.absent(),
    this.rendimientoMostoLitros = const Value.absent(),
    this.correccionAzucarGl = const Value.absent(),
    this.correccionAcidezGl = const Value.absent(),
    this.volumenActualLitros = const Value.absent(),
    this.fechaInicio = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LotesVinoCompanion.insert({
    required String id,
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isDeleted = const Value.absent(),
    required String parametroFermentacionId,
    this.recipienteActualId = const Value.absent(),
    required String codigoLote,
    required int anioCampana,
    required String variedadUva,
    required String etapaActual,
    this.rendimientoMostoLitros = const Value.absent(),
    this.correccionAzucarGl = const Value.absent(),
    this.correccionAcidezGl = const Value.absent(),
    required double volumenActualLitros,
    required DateTime fechaInicio,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       parametroFermentacionId = Value(parametroFermentacionId),
       codigoLote = Value(codigoLote),
       anioCampana = Value(anioCampana),
       variedadUva = Value(variedadUva),
       etapaActual = Value(etapaActual),
       volumenActualLitros = Value(volumenActualLitros),
       fechaInicio = Value(fechaInicio);
  static Insertable<LoteVinoRow> custom({
    Expression<String>? id,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? parametroFermentacionId,
    Expression<String>? recipienteActualId,
    Expression<String>? codigoLote,
    Expression<int>? anioCampana,
    Expression<String>? variedadUva,
    Expression<String>? etapaActual,
    Expression<double>? rendimientoMostoLitros,
    Expression<double>? correccionAzucarGl,
    Expression<double>? correccionAcidezGl,
    Expression<double>? volumenActualLitros,
    Expression<DateTime>? fechaInicio,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (parametroFermentacionId != null)
        'parametro_fermentacion_id': parametroFermentacionId,
      if (recipienteActualId != null)
        'recipiente_actual_id': recipienteActualId,
      if (codigoLote != null) 'codigo_lote': codigoLote,
      if (anioCampana != null) 'anio_campana': anioCampana,
      if (variedadUva != null) 'variedad_uva': variedadUva,
      if (etapaActual != null) 'etapa_actual': etapaActual,
      if (rendimientoMostoLitros != null)
        'rendimiento_mosto_litros': rendimientoMostoLitros,
      if (correccionAzucarGl != null)
        'correccion_azucar_gl': correccionAzucarGl,
      if (correccionAcidezGl != null)
        'correccion_acidez_gl': correccionAcidezGl,
      if (volumenActualLitros != null)
        'volumen_actual_litros': volumenActualLitros,
      if (fechaInicio != null) 'fecha_inicio': fechaInicio,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LotesVinoCompanion copyWith({
    Value<String>? id,
    Value<String>? syncStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? parametroFermentacionId,
    Value<String?>? recipienteActualId,
    Value<String>? codigoLote,
    Value<int>? anioCampana,
    Value<String>? variedadUva,
    Value<String>? etapaActual,
    Value<double>? rendimientoMostoLitros,
    Value<double>? correccionAzucarGl,
    Value<double>? correccionAcidezGl,
    Value<double>? volumenActualLitros,
    Value<DateTime>? fechaInicio,
    Value<int>? rowid,
  }) {
    return LotesVinoCompanion(
      id: id ?? this.id,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      parametroFermentacionId:
          parametroFermentacionId ?? this.parametroFermentacionId,
      recipienteActualId: recipienteActualId ?? this.recipienteActualId,
      codigoLote: codigoLote ?? this.codigoLote,
      anioCampana: anioCampana ?? this.anioCampana,
      variedadUva: variedadUva ?? this.variedadUva,
      etapaActual: etapaActual ?? this.etapaActual,
      rendimientoMostoLitros:
          rendimientoMostoLitros ?? this.rendimientoMostoLitros,
      correccionAzucarGl: correccionAzucarGl ?? this.correccionAzucarGl,
      correccionAcidezGl: correccionAcidezGl ?? this.correccionAcidezGl,
      volumenActualLitros: volumenActualLitros ?? this.volumenActualLitros,
      fechaInicio: fechaInicio ?? this.fechaInicio,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (parametroFermentacionId.present) {
      map['parametro_fermentacion_id'] = Variable<String>(
        parametroFermentacionId.value,
      );
    }
    if (recipienteActualId.present) {
      map['recipiente_actual_id'] = Variable<String>(recipienteActualId.value);
    }
    if (codigoLote.present) {
      map['codigo_lote'] = Variable<String>(codigoLote.value);
    }
    if (anioCampana.present) {
      map['anio_campana'] = Variable<int>(anioCampana.value);
    }
    if (variedadUva.present) {
      map['variedad_uva'] = Variable<String>(variedadUva.value);
    }
    if (etapaActual.present) {
      map['etapa_actual'] = Variable<String>(etapaActual.value);
    }
    if (rendimientoMostoLitros.present) {
      map['rendimiento_mosto_litros'] = Variable<double>(
        rendimientoMostoLitros.value,
      );
    }
    if (correccionAzucarGl.present) {
      map['correccion_azucar_gl'] = Variable<double>(correccionAzucarGl.value);
    }
    if (correccionAcidezGl.present) {
      map['correccion_acidez_gl'] = Variable<double>(correccionAcidezGl.value);
    }
    if (volumenActualLitros.present) {
      map['volumen_actual_litros'] = Variable<double>(
        volumenActualLitros.value,
      );
    }
    if (fechaInicio.present) {
      map['fecha_inicio'] = Variable<DateTime>(fechaInicio.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LotesVinoCompanion(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('parametroFermentacionId: $parametroFermentacionId, ')
          ..write('recipienteActualId: $recipienteActualId, ')
          ..write('codigoLote: $codigoLote, ')
          ..write('anioCampana: $anioCampana, ')
          ..write('variedadUva: $variedadUva, ')
          ..write('etapaActual: $etapaActual, ')
          ..write('rendimientoMostoLitros: $rendimientoMostoLitros, ')
          ..write('correccionAzucarGl: $correccionAzucarGl, ')
          ..write('correccionAcidezGl: $correccionAcidezGl, ')
          ..write('volumenActualLitros: $volumenActualLitros, ')
          ..write('fechaInicio: $fechaInicio, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecepcionesUvaTable extends RecepcionesUva
    with TableInfo<$RecepcionesUvaTable, RecepcionUvaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecepcionesUvaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _proveedorParcelaIdMeta =
      const VerificationMeta('proveedorParcelaId');
  @override
  late final GeneratedColumn<String> proveedorParcelaId =
      GeneratedColumn<String>(
        'proveedor_parcela_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES proveedores_parcelas (id) ON DELETE RESTRICT',
        ),
      );
  static const VerificationMeta _muestreoMadurezIdMeta = const VerificationMeta(
    'muestreoMadurezId',
  );
  @override
  late final GeneratedColumn<String> muestreoMadurezId =
      GeneratedColumn<String>(
        'muestreo_madurez_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES muestreos_madurez (id) ON DELETE RESTRICT',
        ),
      );
  static const VerificationMeta _loteVinoIdMeta = const VerificationMeta(
    'loteVinoId',
  );
  @override
  late final GeneratedColumn<String> loteVinoId = GeneratedColumn<String>(
    'lote_vino_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lotes_vino (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _usuarioIdMeta = const VerificationMeta(
    'usuarioId',
  );
  @override
  late final GeneratedColumn<String> usuarioId = GeneratedColumn<String>(
    'usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _fechaRecepcionMeta = const VerificationMeta(
    'fechaRecepcion',
  );
  @override
  late final GeneratedColumn<DateTime> fechaRecepcion =
      GeneratedColumn<DateTime>(
        'fecha_recepcion',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _variedadUvaMeta = const VerificationMeta(
    'variedadUva',
  );
  @override
  late final GeneratedColumn<String> variedadUva = GeneratedColumn<String>(
    'variedad_uva',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modoPesajeMeta = const VerificationMeta(
    'modoPesaje',
  );
  @override
  late final GeneratedColumn<String> modoPesaje = GeneratedColumn<String>(
    'modo_pesaje',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoContenedorMeta = const VerificationMeta(
    'tipoContenedor',
  );
  @override
  late final GeneratedColumn<String> tipoContenedor = GeneratedColumn<String>(
    'tipo_contenedor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taraReferenciaContenedorKgMeta =
      const VerificationMeta('taraReferenciaContenedorKg');
  @override
  late final GeneratedColumn<double> taraReferenciaContenedorKg =
      GeneratedColumn<double>(
        'tara_referencia_contenedor_kg',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _cantidadUnidadesTotalesMeta =
      const VerificationMeta('cantidadUnidadesTotales');
  @override
  late final GeneratedColumn<int> cantidadUnidadesTotales =
      GeneratedColumn<int>(
        'cantidad_unidades_totales',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _pesoBrutoTotalKgMeta = const VerificationMeta(
    'pesoBrutoTotalKg',
  );
  @override
  late final GeneratedColumn<double> pesoBrutoTotalKg = GeneratedColumn<double>(
    'peso_bruto_total_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _taraTotalKgMeta = const VerificationMeta(
    'taraTotalKg',
  );
  @override
  late final GeneratedColumn<double> taraTotalKg = GeneratedColumn<double>(
    'tara_total_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _pesoNetoTotalKgMeta = const VerificationMeta(
    'pesoNetoTotalKg',
  );
  @override
  late final GeneratedColumn<double> pesoNetoTotalKg = GeneratedColumn<double>(
    'peso_neto_total_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _brixIngresoMeta = const VerificationMeta(
    'brixIngreso',
  );
  @override
  late final GeneratedColumn<double> brixIngreso = GeneratedColumn<double>(
    'brix_ingreso',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phIngresoMeta = const VerificationMeta(
    'phIngreso',
  );
  @override
  late final GeneratedColumn<double> phIngreso = GeneratedColumn<double>(
    'ph_ingreso',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _acidezIngresoGlMeta = const VerificationMeta(
    'acidezIngresoGl',
  );
  @override
  late final GeneratedColumn<double> acidezIngresoGl = GeneratedColumn<double>(
    'acidez_ingreso_gl',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estadoSanitarioMeta = const VerificationMeta(
    'estadoSanitario',
  );
  @override
  late final GeneratedColumn<String> estadoSanitario = GeneratedColumn<String>(
    'estado_sanitario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('EN_PESAJE'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    proveedorParcelaId,
    muestreoMadurezId,
    loteVinoId,
    usuarioId,
    fechaRecepcion,
    variedadUva,
    modoPesaje,
    tipoContenedor,
    taraReferenciaContenedorKg,
    cantidadUnidadesTotales,
    pesoBrutoTotalKg,
    taraTotalKg,
    pesoNetoTotalKg,
    brixIngreso,
    phIngreso,
    acidezIngresoGl,
    estadoSanitario,
    estado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recepciones_uva';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecepcionUvaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('proveedor_parcela_id')) {
      context.handle(
        _proveedorParcelaIdMeta,
        proveedorParcelaId.isAcceptableOrUnknown(
          data['proveedor_parcela_id']!,
          _proveedorParcelaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_proveedorParcelaIdMeta);
    }
    if (data.containsKey('muestreo_madurez_id')) {
      context.handle(
        _muestreoMadurezIdMeta,
        muestreoMadurezId.isAcceptableOrUnknown(
          data['muestreo_madurez_id']!,
          _muestreoMadurezIdMeta,
        ),
      );
    }
    if (data.containsKey('lote_vino_id')) {
      context.handle(
        _loteVinoIdMeta,
        loteVinoId.isAcceptableOrUnknown(
          data['lote_vino_id']!,
          _loteVinoIdMeta,
        ),
      );
    }
    if (data.containsKey('usuario_id')) {
      context.handle(
        _usuarioIdMeta,
        usuarioId.isAcceptableOrUnknown(data['usuario_id']!, _usuarioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_usuarioIdMeta);
    }
    if (data.containsKey('fecha_recepcion')) {
      context.handle(
        _fechaRecepcionMeta,
        fechaRecepcion.isAcceptableOrUnknown(
          data['fecha_recepcion']!,
          _fechaRecepcionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaRecepcionMeta);
    }
    if (data.containsKey('variedad_uva')) {
      context.handle(
        _variedadUvaMeta,
        variedadUva.isAcceptableOrUnknown(
          data['variedad_uva']!,
          _variedadUvaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_variedadUvaMeta);
    }
    if (data.containsKey('modo_pesaje')) {
      context.handle(
        _modoPesajeMeta,
        modoPesaje.isAcceptableOrUnknown(data['modo_pesaje']!, _modoPesajeMeta),
      );
    } else if (isInserting) {
      context.missing(_modoPesajeMeta);
    }
    if (data.containsKey('tipo_contenedor')) {
      context.handle(
        _tipoContenedorMeta,
        tipoContenedor.isAcceptableOrUnknown(
          data['tipo_contenedor']!,
          _tipoContenedorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tipoContenedorMeta);
    }
    if (data.containsKey('tara_referencia_contenedor_kg')) {
      context.handle(
        _taraReferenciaContenedorKgMeta,
        taraReferenciaContenedorKg.isAcceptableOrUnknown(
          data['tara_referencia_contenedor_kg']!,
          _taraReferenciaContenedorKgMeta,
        ),
      );
    }
    if (data.containsKey('cantidad_unidades_totales')) {
      context.handle(
        _cantidadUnidadesTotalesMeta,
        cantidadUnidadesTotales.isAcceptableOrUnknown(
          data['cantidad_unidades_totales']!,
          _cantidadUnidadesTotalesMeta,
        ),
      );
    }
    if (data.containsKey('peso_bruto_total_kg')) {
      context.handle(
        _pesoBrutoTotalKgMeta,
        pesoBrutoTotalKg.isAcceptableOrUnknown(
          data['peso_bruto_total_kg']!,
          _pesoBrutoTotalKgMeta,
        ),
      );
    }
    if (data.containsKey('tara_total_kg')) {
      context.handle(
        _taraTotalKgMeta,
        taraTotalKg.isAcceptableOrUnknown(
          data['tara_total_kg']!,
          _taraTotalKgMeta,
        ),
      );
    }
    if (data.containsKey('peso_neto_total_kg')) {
      context.handle(
        _pesoNetoTotalKgMeta,
        pesoNetoTotalKg.isAcceptableOrUnknown(
          data['peso_neto_total_kg']!,
          _pesoNetoTotalKgMeta,
        ),
      );
    }
    if (data.containsKey('brix_ingreso')) {
      context.handle(
        _brixIngresoMeta,
        brixIngreso.isAcceptableOrUnknown(
          data['brix_ingreso']!,
          _brixIngresoMeta,
        ),
      );
    }
    if (data.containsKey('ph_ingreso')) {
      context.handle(
        _phIngresoMeta,
        phIngreso.isAcceptableOrUnknown(data['ph_ingreso']!, _phIngresoMeta),
      );
    }
    if (data.containsKey('acidez_ingreso_gl')) {
      context.handle(
        _acidezIngresoGlMeta,
        acidezIngresoGl.isAcceptableOrUnknown(
          data['acidez_ingreso_gl']!,
          _acidezIngresoGlMeta,
        ),
      );
    }
    if (data.containsKey('estado_sanitario')) {
      context.handle(
        _estadoSanitarioMeta,
        estadoSanitario.isAcceptableOrUnknown(
          data['estado_sanitario']!,
          _estadoSanitarioMeta,
        ),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecepcionUvaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecepcionUvaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      proveedorParcelaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}proveedor_parcela_id'],
      )!,
      muestreoMadurezId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}muestreo_madurez_id'],
      ),
      loteVinoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lote_vino_id'],
      ),
      usuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}usuario_id'],
      )!,
      fechaRecepcion: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_recepcion'],
      )!,
      variedadUva: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}variedad_uva'],
      )!,
      modoPesaje: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modo_pesaje'],
      )!,
      tipoContenedor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_contenedor'],
      )!,
      taraReferenciaContenedorKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tara_referencia_contenedor_kg'],
      )!,
      cantidadUnidadesTotales: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cantidad_unidades_totales'],
      )!,
      pesoBrutoTotalKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso_bruto_total_kg'],
      )!,
      taraTotalKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tara_total_kg'],
      )!,
      pesoNetoTotalKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso_neto_total_kg'],
      )!,
      brixIngreso: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}brix_ingreso'],
      ),
      phIngreso: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ph_ingreso'],
      ),
      acidezIngresoGl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}acidez_ingreso_gl'],
      ),
      estadoSanitario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado_sanitario'],
      ),
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
    );
  }

  @override
  $RecepcionesUvaTable createAlias(String alias) {
    return $RecepcionesUvaTable(attachedDatabase, alias);
  }
}

class RecepcionUvaRow extends DataClass implements Insertable<RecepcionUvaRow> {
  final String id;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String proveedorParcelaId;
  final String? muestreoMadurezId;
  final String? loteVinoId;
  final String usuarioId;
  final DateTime fechaRecepcion;
  final String variedadUva;
  final String modoPesaje;
  final String tipoContenedor;
  final double taraReferenciaContenedorKg;
  final int cantidadUnidadesTotales;
  final double pesoBrutoTotalKg;
  final double taraTotalKg;
  final double pesoNetoTotalKg;
  final double? brixIngreso;
  final double? phIngreso;
  final double? acidezIngresoGl;
  final String? estadoSanitario;
  final String estado;
  const RecepcionUvaRow({
    required this.id,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.proveedorParcelaId,
    this.muestreoMadurezId,
    this.loteVinoId,
    required this.usuarioId,
    required this.fechaRecepcion,
    required this.variedadUva,
    required this.modoPesaje,
    required this.tipoContenedor,
    required this.taraReferenciaContenedorKg,
    required this.cantidadUnidadesTotales,
    required this.pesoBrutoTotalKg,
    required this.taraTotalKg,
    required this.pesoNetoTotalKg,
    this.brixIngreso,
    this.phIngreso,
    this.acidezIngresoGl,
    this.estadoSanitario,
    required this.estado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['proveedor_parcela_id'] = Variable<String>(proveedorParcelaId);
    if (!nullToAbsent || muestreoMadurezId != null) {
      map['muestreo_madurez_id'] = Variable<String>(muestreoMadurezId);
    }
    if (!nullToAbsent || loteVinoId != null) {
      map['lote_vino_id'] = Variable<String>(loteVinoId);
    }
    map['usuario_id'] = Variable<String>(usuarioId);
    map['fecha_recepcion'] = Variable<DateTime>(fechaRecepcion);
    map['variedad_uva'] = Variable<String>(variedadUva);
    map['modo_pesaje'] = Variable<String>(modoPesaje);
    map['tipo_contenedor'] = Variable<String>(tipoContenedor);
    map['tara_referencia_contenedor_kg'] = Variable<double>(
      taraReferenciaContenedorKg,
    );
    map['cantidad_unidades_totales'] = Variable<int>(cantidadUnidadesTotales);
    map['peso_bruto_total_kg'] = Variable<double>(pesoBrutoTotalKg);
    map['tara_total_kg'] = Variable<double>(taraTotalKg);
    map['peso_neto_total_kg'] = Variable<double>(pesoNetoTotalKg);
    if (!nullToAbsent || brixIngreso != null) {
      map['brix_ingreso'] = Variable<double>(brixIngreso);
    }
    if (!nullToAbsent || phIngreso != null) {
      map['ph_ingreso'] = Variable<double>(phIngreso);
    }
    if (!nullToAbsent || acidezIngresoGl != null) {
      map['acidez_ingreso_gl'] = Variable<double>(acidezIngresoGl);
    }
    if (!nullToAbsent || estadoSanitario != null) {
      map['estado_sanitario'] = Variable<String>(estadoSanitario);
    }
    map['estado'] = Variable<String>(estado);
    return map;
  }

  RecepcionesUvaCompanion toCompanion(bool nullToAbsent) {
    return RecepcionesUvaCompanion(
      id: Value(id),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      proveedorParcelaId: Value(proveedorParcelaId),
      muestreoMadurezId: muestreoMadurezId == null && nullToAbsent
          ? const Value.absent()
          : Value(muestreoMadurezId),
      loteVinoId: loteVinoId == null && nullToAbsent
          ? const Value.absent()
          : Value(loteVinoId),
      usuarioId: Value(usuarioId),
      fechaRecepcion: Value(fechaRecepcion),
      variedadUva: Value(variedadUva),
      modoPesaje: Value(modoPesaje),
      tipoContenedor: Value(tipoContenedor),
      taraReferenciaContenedorKg: Value(taraReferenciaContenedorKg),
      cantidadUnidadesTotales: Value(cantidadUnidadesTotales),
      pesoBrutoTotalKg: Value(pesoBrutoTotalKg),
      taraTotalKg: Value(taraTotalKg),
      pesoNetoTotalKg: Value(pesoNetoTotalKg),
      brixIngreso: brixIngreso == null && nullToAbsent
          ? const Value.absent()
          : Value(brixIngreso),
      phIngreso: phIngreso == null && nullToAbsent
          ? const Value.absent()
          : Value(phIngreso),
      acidezIngresoGl: acidezIngresoGl == null && nullToAbsent
          ? const Value.absent()
          : Value(acidezIngresoGl),
      estadoSanitario: estadoSanitario == null && nullToAbsent
          ? const Value.absent()
          : Value(estadoSanitario),
      estado: Value(estado),
    );
  }

  factory RecepcionUvaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecepcionUvaRow(
      id: serializer.fromJson<String>(json['id']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      proveedorParcelaId: serializer.fromJson<String>(
        json['proveedorParcelaId'],
      ),
      muestreoMadurezId: serializer.fromJson<String?>(
        json['muestreoMadurezId'],
      ),
      loteVinoId: serializer.fromJson<String?>(json['loteVinoId']),
      usuarioId: serializer.fromJson<String>(json['usuarioId']),
      fechaRecepcion: serializer.fromJson<DateTime>(json['fechaRecepcion']),
      variedadUva: serializer.fromJson<String>(json['variedadUva']),
      modoPesaje: serializer.fromJson<String>(json['modoPesaje']),
      tipoContenedor: serializer.fromJson<String>(json['tipoContenedor']),
      taraReferenciaContenedorKg: serializer.fromJson<double>(
        json['taraReferenciaContenedorKg'],
      ),
      cantidadUnidadesTotales: serializer.fromJson<int>(
        json['cantidadUnidadesTotales'],
      ),
      pesoBrutoTotalKg: serializer.fromJson<double>(json['pesoBrutoTotalKg']),
      taraTotalKg: serializer.fromJson<double>(json['taraTotalKg']),
      pesoNetoTotalKg: serializer.fromJson<double>(json['pesoNetoTotalKg']),
      brixIngreso: serializer.fromJson<double?>(json['brixIngreso']),
      phIngreso: serializer.fromJson<double?>(json['phIngreso']),
      acidezIngresoGl: serializer.fromJson<double?>(json['acidezIngresoGl']),
      estadoSanitario: serializer.fromJson<String?>(json['estadoSanitario']),
      estado: serializer.fromJson<String>(json['estado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'proveedorParcelaId': serializer.toJson<String>(proveedorParcelaId),
      'muestreoMadurezId': serializer.toJson<String?>(muestreoMadurezId),
      'loteVinoId': serializer.toJson<String?>(loteVinoId),
      'usuarioId': serializer.toJson<String>(usuarioId),
      'fechaRecepcion': serializer.toJson<DateTime>(fechaRecepcion),
      'variedadUva': serializer.toJson<String>(variedadUva),
      'modoPesaje': serializer.toJson<String>(modoPesaje),
      'tipoContenedor': serializer.toJson<String>(tipoContenedor),
      'taraReferenciaContenedorKg': serializer.toJson<double>(
        taraReferenciaContenedorKg,
      ),
      'cantidadUnidadesTotales': serializer.toJson<int>(
        cantidadUnidadesTotales,
      ),
      'pesoBrutoTotalKg': serializer.toJson<double>(pesoBrutoTotalKg),
      'taraTotalKg': serializer.toJson<double>(taraTotalKg),
      'pesoNetoTotalKg': serializer.toJson<double>(pesoNetoTotalKg),
      'brixIngreso': serializer.toJson<double?>(brixIngreso),
      'phIngreso': serializer.toJson<double?>(phIngreso),
      'acidezIngresoGl': serializer.toJson<double?>(acidezIngresoGl),
      'estadoSanitario': serializer.toJson<String?>(estadoSanitario),
      'estado': serializer.toJson<String>(estado),
    };
  }

  RecepcionUvaRow copyWith({
    String? id,
    String? syncStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
    String? proveedorParcelaId,
    Value<String?> muestreoMadurezId = const Value.absent(),
    Value<String?> loteVinoId = const Value.absent(),
    String? usuarioId,
    DateTime? fechaRecepcion,
    String? variedadUva,
    String? modoPesaje,
    String? tipoContenedor,
    double? taraReferenciaContenedorKg,
    int? cantidadUnidadesTotales,
    double? pesoBrutoTotalKg,
    double? taraTotalKg,
    double? pesoNetoTotalKg,
    Value<double?> brixIngreso = const Value.absent(),
    Value<double?> phIngreso = const Value.absent(),
    Value<double?> acidezIngresoGl = const Value.absent(),
    Value<String?> estadoSanitario = const Value.absent(),
    String? estado,
  }) => RecepcionUvaRow(
    id: id ?? this.id,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    proveedorParcelaId: proveedorParcelaId ?? this.proveedorParcelaId,
    muestreoMadurezId: muestreoMadurezId.present
        ? muestreoMadurezId.value
        : this.muestreoMadurezId,
    loteVinoId: loteVinoId.present ? loteVinoId.value : this.loteVinoId,
    usuarioId: usuarioId ?? this.usuarioId,
    fechaRecepcion: fechaRecepcion ?? this.fechaRecepcion,
    variedadUva: variedadUva ?? this.variedadUva,
    modoPesaje: modoPesaje ?? this.modoPesaje,
    tipoContenedor: tipoContenedor ?? this.tipoContenedor,
    taraReferenciaContenedorKg:
        taraReferenciaContenedorKg ?? this.taraReferenciaContenedorKg,
    cantidadUnidadesTotales:
        cantidadUnidadesTotales ?? this.cantidadUnidadesTotales,
    pesoBrutoTotalKg: pesoBrutoTotalKg ?? this.pesoBrutoTotalKg,
    taraTotalKg: taraTotalKg ?? this.taraTotalKg,
    pesoNetoTotalKg: pesoNetoTotalKg ?? this.pesoNetoTotalKg,
    brixIngreso: brixIngreso.present ? brixIngreso.value : this.brixIngreso,
    phIngreso: phIngreso.present ? phIngreso.value : this.phIngreso,
    acidezIngresoGl: acidezIngresoGl.present
        ? acidezIngresoGl.value
        : this.acidezIngresoGl,
    estadoSanitario: estadoSanitario.present
        ? estadoSanitario.value
        : this.estadoSanitario,
    estado: estado ?? this.estado,
  );
  RecepcionUvaRow copyWithCompanion(RecepcionesUvaCompanion data) {
    return RecepcionUvaRow(
      id: data.id.present ? data.id.value : this.id,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      proveedorParcelaId: data.proveedorParcelaId.present
          ? data.proveedorParcelaId.value
          : this.proveedorParcelaId,
      muestreoMadurezId: data.muestreoMadurezId.present
          ? data.muestreoMadurezId.value
          : this.muestreoMadurezId,
      loteVinoId: data.loteVinoId.present
          ? data.loteVinoId.value
          : this.loteVinoId,
      usuarioId: data.usuarioId.present ? data.usuarioId.value : this.usuarioId,
      fechaRecepcion: data.fechaRecepcion.present
          ? data.fechaRecepcion.value
          : this.fechaRecepcion,
      variedadUva: data.variedadUva.present
          ? data.variedadUva.value
          : this.variedadUva,
      modoPesaje: data.modoPesaje.present
          ? data.modoPesaje.value
          : this.modoPesaje,
      tipoContenedor: data.tipoContenedor.present
          ? data.tipoContenedor.value
          : this.tipoContenedor,
      taraReferenciaContenedorKg: data.taraReferenciaContenedorKg.present
          ? data.taraReferenciaContenedorKg.value
          : this.taraReferenciaContenedorKg,
      cantidadUnidadesTotales: data.cantidadUnidadesTotales.present
          ? data.cantidadUnidadesTotales.value
          : this.cantidadUnidadesTotales,
      pesoBrutoTotalKg: data.pesoBrutoTotalKg.present
          ? data.pesoBrutoTotalKg.value
          : this.pesoBrutoTotalKg,
      taraTotalKg: data.taraTotalKg.present
          ? data.taraTotalKg.value
          : this.taraTotalKg,
      pesoNetoTotalKg: data.pesoNetoTotalKg.present
          ? data.pesoNetoTotalKg.value
          : this.pesoNetoTotalKg,
      brixIngreso: data.brixIngreso.present
          ? data.brixIngreso.value
          : this.brixIngreso,
      phIngreso: data.phIngreso.present ? data.phIngreso.value : this.phIngreso,
      acidezIngresoGl: data.acidezIngresoGl.present
          ? data.acidezIngresoGl.value
          : this.acidezIngresoGl,
      estadoSanitario: data.estadoSanitario.present
          ? data.estadoSanitario.value
          : this.estadoSanitario,
      estado: data.estado.present ? data.estado.value : this.estado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecepcionUvaRow(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('proveedorParcelaId: $proveedorParcelaId, ')
          ..write('muestreoMadurezId: $muestreoMadurezId, ')
          ..write('loteVinoId: $loteVinoId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('fechaRecepcion: $fechaRecepcion, ')
          ..write('variedadUva: $variedadUva, ')
          ..write('modoPesaje: $modoPesaje, ')
          ..write('tipoContenedor: $tipoContenedor, ')
          ..write('taraReferenciaContenedorKg: $taraReferenciaContenedorKg, ')
          ..write('cantidadUnidadesTotales: $cantidadUnidadesTotales, ')
          ..write('pesoBrutoTotalKg: $pesoBrutoTotalKg, ')
          ..write('taraTotalKg: $taraTotalKg, ')
          ..write('pesoNetoTotalKg: $pesoNetoTotalKg, ')
          ..write('brixIngreso: $brixIngreso, ')
          ..write('phIngreso: $phIngreso, ')
          ..write('acidezIngresoGl: $acidezIngresoGl, ')
          ..write('estadoSanitario: $estadoSanitario, ')
          ..write('estado: $estado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    proveedorParcelaId,
    muestreoMadurezId,
    loteVinoId,
    usuarioId,
    fechaRecepcion,
    variedadUva,
    modoPesaje,
    tipoContenedor,
    taraReferenciaContenedorKg,
    cantidadUnidadesTotales,
    pesoBrutoTotalKg,
    taraTotalKg,
    pesoNetoTotalKg,
    brixIngreso,
    phIngreso,
    acidezIngresoGl,
    estadoSanitario,
    estado,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecepcionUvaRow &&
          other.id == this.id &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.proveedorParcelaId == this.proveedorParcelaId &&
          other.muestreoMadurezId == this.muestreoMadurezId &&
          other.loteVinoId == this.loteVinoId &&
          other.usuarioId == this.usuarioId &&
          other.fechaRecepcion == this.fechaRecepcion &&
          other.variedadUva == this.variedadUva &&
          other.modoPesaje == this.modoPesaje &&
          other.tipoContenedor == this.tipoContenedor &&
          other.taraReferenciaContenedorKg == this.taraReferenciaContenedorKg &&
          other.cantidadUnidadesTotales == this.cantidadUnidadesTotales &&
          other.pesoBrutoTotalKg == this.pesoBrutoTotalKg &&
          other.taraTotalKg == this.taraTotalKg &&
          other.pesoNetoTotalKg == this.pesoNetoTotalKg &&
          other.brixIngreso == this.brixIngreso &&
          other.phIngreso == this.phIngreso &&
          other.acidezIngresoGl == this.acidezIngresoGl &&
          other.estadoSanitario == this.estadoSanitario &&
          other.estado == this.estado);
}

class RecepcionesUvaCompanion extends UpdateCompanion<RecepcionUvaRow> {
  final Value<String> id;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> proveedorParcelaId;
  final Value<String?> muestreoMadurezId;
  final Value<String?> loteVinoId;
  final Value<String> usuarioId;
  final Value<DateTime> fechaRecepcion;
  final Value<String> variedadUva;
  final Value<String> modoPesaje;
  final Value<String> tipoContenedor;
  final Value<double> taraReferenciaContenedorKg;
  final Value<int> cantidadUnidadesTotales;
  final Value<double> pesoBrutoTotalKg;
  final Value<double> taraTotalKg;
  final Value<double> pesoNetoTotalKg;
  final Value<double?> brixIngreso;
  final Value<double?> phIngreso;
  final Value<double?> acidezIngresoGl;
  final Value<String?> estadoSanitario;
  final Value<String> estado;
  final Value<int> rowid;
  const RecepcionesUvaCompanion({
    this.id = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.proveedorParcelaId = const Value.absent(),
    this.muestreoMadurezId = const Value.absent(),
    this.loteVinoId = const Value.absent(),
    this.usuarioId = const Value.absent(),
    this.fechaRecepcion = const Value.absent(),
    this.variedadUva = const Value.absent(),
    this.modoPesaje = const Value.absent(),
    this.tipoContenedor = const Value.absent(),
    this.taraReferenciaContenedorKg = const Value.absent(),
    this.cantidadUnidadesTotales = const Value.absent(),
    this.pesoBrutoTotalKg = const Value.absent(),
    this.taraTotalKg = const Value.absent(),
    this.pesoNetoTotalKg = const Value.absent(),
    this.brixIngreso = const Value.absent(),
    this.phIngreso = const Value.absent(),
    this.acidezIngresoGl = const Value.absent(),
    this.estadoSanitario = const Value.absent(),
    this.estado = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecepcionesUvaCompanion.insert({
    required String id,
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isDeleted = const Value.absent(),
    required String proveedorParcelaId,
    this.muestreoMadurezId = const Value.absent(),
    this.loteVinoId = const Value.absent(),
    required String usuarioId,
    required DateTime fechaRecepcion,
    required String variedadUva,
    required String modoPesaje,
    required String tipoContenedor,
    this.taraReferenciaContenedorKg = const Value.absent(),
    this.cantidadUnidadesTotales = const Value.absent(),
    this.pesoBrutoTotalKg = const Value.absent(),
    this.taraTotalKg = const Value.absent(),
    this.pesoNetoTotalKg = const Value.absent(),
    this.brixIngreso = const Value.absent(),
    this.phIngreso = const Value.absent(),
    this.acidezIngresoGl = const Value.absent(),
    this.estadoSanitario = const Value.absent(),
    this.estado = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       proveedorParcelaId = Value(proveedorParcelaId),
       usuarioId = Value(usuarioId),
       fechaRecepcion = Value(fechaRecepcion),
       variedadUva = Value(variedadUva),
       modoPesaje = Value(modoPesaje),
       tipoContenedor = Value(tipoContenedor);
  static Insertable<RecepcionUvaRow> custom({
    Expression<String>? id,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? proveedorParcelaId,
    Expression<String>? muestreoMadurezId,
    Expression<String>? loteVinoId,
    Expression<String>? usuarioId,
    Expression<DateTime>? fechaRecepcion,
    Expression<String>? variedadUva,
    Expression<String>? modoPesaje,
    Expression<String>? tipoContenedor,
    Expression<double>? taraReferenciaContenedorKg,
    Expression<int>? cantidadUnidadesTotales,
    Expression<double>? pesoBrutoTotalKg,
    Expression<double>? taraTotalKg,
    Expression<double>? pesoNetoTotalKg,
    Expression<double>? brixIngreso,
    Expression<double>? phIngreso,
    Expression<double>? acidezIngresoGl,
    Expression<String>? estadoSanitario,
    Expression<String>? estado,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (proveedorParcelaId != null)
        'proveedor_parcela_id': proveedorParcelaId,
      if (muestreoMadurezId != null) 'muestreo_madurez_id': muestreoMadurezId,
      if (loteVinoId != null) 'lote_vino_id': loteVinoId,
      if (usuarioId != null) 'usuario_id': usuarioId,
      if (fechaRecepcion != null) 'fecha_recepcion': fechaRecepcion,
      if (variedadUva != null) 'variedad_uva': variedadUva,
      if (modoPesaje != null) 'modo_pesaje': modoPesaje,
      if (tipoContenedor != null) 'tipo_contenedor': tipoContenedor,
      if (taraReferenciaContenedorKg != null)
        'tara_referencia_contenedor_kg': taraReferenciaContenedorKg,
      if (cantidadUnidadesTotales != null)
        'cantidad_unidades_totales': cantidadUnidadesTotales,
      if (pesoBrutoTotalKg != null) 'peso_bruto_total_kg': pesoBrutoTotalKg,
      if (taraTotalKg != null) 'tara_total_kg': taraTotalKg,
      if (pesoNetoTotalKg != null) 'peso_neto_total_kg': pesoNetoTotalKg,
      if (brixIngreso != null) 'brix_ingreso': brixIngreso,
      if (phIngreso != null) 'ph_ingreso': phIngreso,
      if (acidezIngresoGl != null) 'acidez_ingreso_gl': acidezIngresoGl,
      if (estadoSanitario != null) 'estado_sanitario': estadoSanitario,
      if (estado != null) 'estado': estado,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecepcionesUvaCompanion copyWith({
    Value<String>? id,
    Value<String>? syncStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? proveedorParcelaId,
    Value<String?>? muestreoMadurezId,
    Value<String?>? loteVinoId,
    Value<String>? usuarioId,
    Value<DateTime>? fechaRecepcion,
    Value<String>? variedadUva,
    Value<String>? modoPesaje,
    Value<String>? tipoContenedor,
    Value<double>? taraReferenciaContenedorKg,
    Value<int>? cantidadUnidadesTotales,
    Value<double>? pesoBrutoTotalKg,
    Value<double>? taraTotalKg,
    Value<double>? pesoNetoTotalKg,
    Value<double?>? brixIngreso,
    Value<double?>? phIngreso,
    Value<double?>? acidezIngresoGl,
    Value<String?>? estadoSanitario,
    Value<String>? estado,
    Value<int>? rowid,
  }) {
    return RecepcionesUvaCompanion(
      id: id ?? this.id,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      proveedorParcelaId: proveedorParcelaId ?? this.proveedorParcelaId,
      muestreoMadurezId: muestreoMadurezId ?? this.muestreoMadurezId,
      loteVinoId: loteVinoId ?? this.loteVinoId,
      usuarioId: usuarioId ?? this.usuarioId,
      fechaRecepcion: fechaRecepcion ?? this.fechaRecepcion,
      variedadUva: variedadUva ?? this.variedadUva,
      modoPesaje: modoPesaje ?? this.modoPesaje,
      tipoContenedor: tipoContenedor ?? this.tipoContenedor,
      taraReferenciaContenedorKg:
          taraReferenciaContenedorKg ?? this.taraReferenciaContenedorKg,
      cantidadUnidadesTotales:
          cantidadUnidadesTotales ?? this.cantidadUnidadesTotales,
      pesoBrutoTotalKg: pesoBrutoTotalKg ?? this.pesoBrutoTotalKg,
      taraTotalKg: taraTotalKg ?? this.taraTotalKg,
      pesoNetoTotalKg: pesoNetoTotalKg ?? this.pesoNetoTotalKg,
      brixIngreso: brixIngreso ?? this.brixIngreso,
      phIngreso: phIngreso ?? this.phIngreso,
      acidezIngresoGl: acidezIngresoGl ?? this.acidezIngresoGl,
      estadoSanitario: estadoSanitario ?? this.estadoSanitario,
      estado: estado ?? this.estado,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (proveedorParcelaId.present) {
      map['proveedor_parcela_id'] = Variable<String>(proveedorParcelaId.value);
    }
    if (muestreoMadurezId.present) {
      map['muestreo_madurez_id'] = Variable<String>(muestreoMadurezId.value);
    }
    if (loteVinoId.present) {
      map['lote_vino_id'] = Variable<String>(loteVinoId.value);
    }
    if (usuarioId.present) {
      map['usuario_id'] = Variable<String>(usuarioId.value);
    }
    if (fechaRecepcion.present) {
      map['fecha_recepcion'] = Variable<DateTime>(fechaRecepcion.value);
    }
    if (variedadUva.present) {
      map['variedad_uva'] = Variable<String>(variedadUva.value);
    }
    if (modoPesaje.present) {
      map['modo_pesaje'] = Variable<String>(modoPesaje.value);
    }
    if (tipoContenedor.present) {
      map['tipo_contenedor'] = Variable<String>(tipoContenedor.value);
    }
    if (taraReferenciaContenedorKg.present) {
      map['tara_referencia_contenedor_kg'] = Variable<double>(
        taraReferenciaContenedorKg.value,
      );
    }
    if (cantidadUnidadesTotales.present) {
      map['cantidad_unidades_totales'] = Variable<int>(
        cantidadUnidadesTotales.value,
      );
    }
    if (pesoBrutoTotalKg.present) {
      map['peso_bruto_total_kg'] = Variable<double>(pesoBrutoTotalKg.value);
    }
    if (taraTotalKg.present) {
      map['tara_total_kg'] = Variable<double>(taraTotalKg.value);
    }
    if (pesoNetoTotalKg.present) {
      map['peso_neto_total_kg'] = Variable<double>(pesoNetoTotalKg.value);
    }
    if (brixIngreso.present) {
      map['brix_ingreso'] = Variable<double>(brixIngreso.value);
    }
    if (phIngreso.present) {
      map['ph_ingreso'] = Variable<double>(phIngreso.value);
    }
    if (acidezIngresoGl.present) {
      map['acidez_ingreso_gl'] = Variable<double>(acidezIngresoGl.value);
    }
    if (estadoSanitario.present) {
      map['estado_sanitario'] = Variable<String>(estadoSanitario.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecepcionesUvaCompanion(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('proveedorParcelaId: $proveedorParcelaId, ')
          ..write('muestreoMadurezId: $muestreoMadurezId, ')
          ..write('loteVinoId: $loteVinoId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('fechaRecepcion: $fechaRecepcion, ')
          ..write('variedadUva: $variedadUva, ')
          ..write('modoPesaje: $modoPesaje, ')
          ..write('tipoContenedor: $tipoContenedor, ')
          ..write('taraReferenciaContenedorKg: $taraReferenciaContenedorKg, ')
          ..write('cantidadUnidadesTotales: $cantidadUnidadesTotales, ')
          ..write('pesoBrutoTotalKg: $pesoBrutoTotalKg, ')
          ..write('taraTotalKg: $taraTotalKg, ')
          ..write('pesoNetoTotalKg: $pesoNetoTotalKg, ')
          ..write('brixIngreso: $brixIngreso, ')
          ..write('phIngreso: $phIngreso, ')
          ..write('acidezIngresoGl: $acidezIngresoGl, ')
          ..write('estadoSanitario: $estadoSanitario, ')
          ..write('estado: $estado, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PesadasRecepcionTable extends PesadasRecepcion
    with TableInfo<$PesadasRecepcionTable, PesadaRecepcionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PesadasRecepcionTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _recepcionUvaIdMeta = const VerificationMeta(
    'recepcionUvaId',
  );
  @override
  late final GeneratedColumn<String> recepcionUvaId = GeneratedColumn<String>(
    'recepcion_uva_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES recepciones_uva (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _numeroPesadaMeta = const VerificationMeta(
    'numeroPesada',
  );
  @override
  late final GeneratedColumn<int> numeroPesada = GeneratedColumn<int>(
    'numero_pesada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unidadesEnPesadaMeta = const VerificationMeta(
    'unidadesEnPesada',
  );
  @override
  late final GeneratedColumn<int> unidadesEnPesada = GeneratedColumn<int>(
    'unidades_en_pesada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pesoBrutoKgMeta = const VerificationMeta(
    'pesoBrutoKg',
  );
  @override
  late final GeneratedColumn<double> pesoBrutoKg = GeneratedColumn<double>(
    'peso_bruto_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taraAplicadaKgMeta = const VerificationMeta(
    'taraAplicadaKg',
  );
  @override
  late final GeneratedColumn<double> taraAplicadaKg = GeneratedColumn<double>(
    'tara_aplicada_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _pesoNetoKgMeta = const VerificationMeta(
    'pesoNetoKg',
  );
  @override
  late final GeneratedColumn<double> pesoNetoKg = GeneratedColumn<double>(
    'peso_neto_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaPesadaMeta = const VerificationMeta(
    'fechaPesada',
  );
  @override
  late final GeneratedColumn<DateTime> fechaPesada = GeneratedColumn<DateTime>(
    'fecha_pesada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    recepcionUvaId,
    numeroPesada,
    unidadesEnPesada,
    pesoBrutoKg,
    taraAplicadaKg,
    pesoNetoKg,
    fechaPesada,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pesadas_recepcion';
  @override
  VerificationContext validateIntegrity(
    Insertable<PesadaRecepcionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('recepcion_uva_id')) {
      context.handle(
        _recepcionUvaIdMeta,
        recepcionUvaId.isAcceptableOrUnknown(
          data['recepcion_uva_id']!,
          _recepcionUvaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recepcionUvaIdMeta);
    }
    if (data.containsKey('numero_pesada')) {
      context.handle(
        _numeroPesadaMeta,
        numeroPesada.isAcceptableOrUnknown(
          data['numero_pesada']!,
          _numeroPesadaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_numeroPesadaMeta);
    }
    if (data.containsKey('unidades_en_pesada')) {
      context.handle(
        _unidadesEnPesadaMeta,
        unidadesEnPesada.isAcceptableOrUnknown(
          data['unidades_en_pesada']!,
          _unidadesEnPesadaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unidadesEnPesadaMeta);
    }
    if (data.containsKey('peso_bruto_kg')) {
      context.handle(
        _pesoBrutoKgMeta,
        pesoBrutoKg.isAcceptableOrUnknown(
          data['peso_bruto_kg']!,
          _pesoBrutoKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pesoBrutoKgMeta);
    }
    if (data.containsKey('tara_aplicada_kg')) {
      context.handle(
        _taraAplicadaKgMeta,
        taraAplicadaKg.isAcceptableOrUnknown(
          data['tara_aplicada_kg']!,
          _taraAplicadaKgMeta,
        ),
      );
    }
    if (data.containsKey('peso_neto_kg')) {
      context.handle(
        _pesoNetoKgMeta,
        pesoNetoKg.isAcceptableOrUnknown(
          data['peso_neto_kg']!,
          _pesoNetoKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pesoNetoKgMeta);
    }
    if (data.containsKey('fecha_pesada')) {
      context.handle(
        _fechaPesadaMeta,
        fechaPesada.isAcceptableOrUnknown(
          data['fecha_pesada']!,
          _fechaPesadaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaPesadaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {recepcionUvaId, numeroPesada},
  ];
  @override
  PesadaRecepcionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PesadaRecepcionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      recepcionUvaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recepcion_uva_id'],
      )!,
      numeroPesada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}numero_pesada'],
      )!,
      unidadesEnPesada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unidades_en_pesada'],
      )!,
      pesoBrutoKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso_bruto_kg'],
      )!,
      taraAplicadaKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tara_aplicada_kg'],
      )!,
      pesoNetoKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso_neto_kg'],
      )!,
      fechaPesada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_pesada'],
      )!,
    );
  }

  @override
  $PesadasRecepcionTable createAlias(String alias) {
    return $PesadasRecepcionTable(attachedDatabase, alias);
  }
}

class PesadaRecepcionRow extends DataClass
    implements Insertable<PesadaRecepcionRow> {
  final String id;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String recepcionUvaId;
  final int numeroPesada;
  final int unidadesEnPesada;
  final double pesoBrutoKg;
  final double taraAplicadaKg;
  final double pesoNetoKg;
  final DateTime fechaPesada;
  const PesadaRecepcionRow({
    required this.id,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.recepcionUvaId,
    required this.numeroPesada,
    required this.unidadesEnPesada,
    required this.pesoBrutoKg,
    required this.taraAplicadaKg,
    required this.pesoNetoKg,
    required this.fechaPesada,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['recepcion_uva_id'] = Variable<String>(recepcionUvaId);
    map['numero_pesada'] = Variable<int>(numeroPesada);
    map['unidades_en_pesada'] = Variable<int>(unidadesEnPesada);
    map['peso_bruto_kg'] = Variable<double>(pesoBrutoKg);
    map['tara_aplicada_kg'] = Variable<double>(taraAplicadaKg);
    map['peso_neto_kg'] = Variable<double>(pesoNetoKg);
    map['fecha_pesada'] = Variable<DateTime>(fechaPesada);
    return map;
  }

  PesadasRecepcionCompanion toCompanion(bool nullToAbsent) {
    return PesadasRecepcionCompanion(
      id: Value(id),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      recepcionUvaId: Value(recepcionUvaId),
      numeroPesada: Value(numeroPesada),
      unidadesEnPesada: Value(unidadesEnPesada),
      pesoBrutoKg: Value(pesoBrutoKg),
      taraAplicadaKg: Value(taraAplicadaKg),
      pesoNetoKg: Value(pesoNetoKg),
      fechaPesada: Value(fechaPesada),
    );
  }

  factory PesadaRecepcionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PesadaRecepcionRow(
      id: serializer.fromJson<String>(json['id']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      recepcionUvaId: serializer.fromJson<String>(json['recepcionUvaId']),
      numeroPesada: serializer.fromJson<int>(json['numeroPesada']),
      unidadesEnPesada: serializer.fromJson<int>(json['unidadesEnPesada']),
      pesoBrutoKg: serializer.fromJson<double>(json['pesoBrutoKg']),
      taraAplicadaKg: serializer.fromJson<double>(json['taraAplicadaKg']),
      pesoNetoKg: serializer.fromJson<double>(json['pesoNetoKg']),
      fechaPesada: serializer.fromJson<DateTime>(json['fechaPesada']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'recepcionUvaId': serializer.toJson<String>(recepcionUvaId),
      'numeroPesada': serializer.toJson<int>(numeroPesada),
      'unidadesEnPesada': serializer.toJson<int>(unidadesEnPesada),
      'pesoBrutoKg': serializer.toJson<double>(pesoBrutoKg),
      'taraAplicadaKg': serializer.toJson<double>(taraAplicadaKg),
      'pesoNetoKg': serializer.toJson<double>(pesoNetoKg),
      'fechaPesada': serializer.toJson<DateTime>(fechaPesada),
    };
  }

  PesadaRecepcionRow copyWith({
    String? id,
    String? syncStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
    String? recepcionUvaId,
    int? numeroPesada,
    int? unidadesEnPesada,
    double? pesoBrutoKg,
    double? taraAplicadaKg,
    double? pesoNetoKg,
    DateTime? fechaPesada,
  }) => PesadaRecepcionRow(
    id: id ?? this.id,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    recepcionUvaId: recepcionUvaId ?? this.recepcionUvaId,
    numeroPesada: numeroPesada ?? this.numeroPesada,
    unidadesEnPesada: unidadesEnPesada ?? this.unidadesEnPesada,
    pesoBrutoKg: pesoBrutoKg ?? this.pesoBrutoKg,
    taraAplicadaKg: taraAplicadaKg ?? this.taraAplicadaKg,
    pesoNetoKg: pesoNetoKg ?? this.pesoNetoKg,
    fechaPesada: fechaPesada ?? this.fechaPesada,
  );
  PesadaRecepcionRow copyWithCompanion(PesadasRecepcionCompanion data) {
    return PesadaRecepcionRow(
      id: data.id.present ? data.id.value : this.id,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      recepcionUvaId: data.recepcionUvaId.present
          ? data.recepcionUvaId.value
          : this.recepcionUvaId,
      numeroPesada: data.numeroPesada.present
          ? data.numeroPesada.value
          : this.numeroPesada,
      unidadesEnPesada: data.unidadesEnPesada.present
          ? data.unidadesEnPesada.value
          : this.unidadesEnPesada,
      pesoBrutoKg: data.pesoBrutoKg.present
          ? data.pesoBrutoKg.value
          : this.pesoBrutoKg,
      taraAplicadaKg: data.taraAplicadaKg.present
          ? data.taraAplicadaKg.value
          : this.taraAplicadaKg,
      pesoNetoKg: data.pesoNetoKg.present
          ? data.pesoNetoKg.value
          : this.pesoNetoKg,
      fechaPesada: data.fechaPesada.present
          ? data.fechaPesada.value
          : this.fechaPesada,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PesadaRecepcionRow(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('recepcionUvaId: $recepcionUvaId, ')
          ..write('numeroPesada: $numeroPesada, ')
          ..write('unidadesEnPesada: $unidadesEnPesada, ')
          ..write('pesoBrutoKg: $pesoBrutoKg, ')
          ..write('taraAplicadaKg: $taraAplicadaKg, ')
          ..write('pesoNetoKg: $pesoNetoKg, ')
          ..write('fechaPesada: $fechaPesada')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    recepcionUvaId,
    numeroPesada,
    unidadesEnPesada,
    pesoBrutoKg,
    taraAplicadaKg,
    pesoNetoKg,
    fechaPesada,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PesadaRecepcionRow &&
          other.id == this.id &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.recepcionUvaId == this.recepcionUvaId &&
          other.numeroPesada == this.numeroPesada &&
          other.unidadesEnPesada == this.unidadesEnPesada &&
          other.pesoBrutoKg == this.pesoBrutoKg &&
          other.taraAplicadaKg == this.taraAplicadaKg &&
          other.pesoNetoKg == this.pesoNetoKg &&
          other.fechaPesada == this.fechaPesada);
}

class PesadasRecepcionCompanion extends UpdateCompanion<PesadaRecepcionRow> {
  final Value<String> id;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> recepcionUvaId;
  final Value<int> numeroPesada;
  final Value<int> unidadesEnPesada;
  final Value<double> pesoBrutoKg;
  final Value<double> taraAplicadaKg;
  final Value<double> pesoNetoKg;
  final Value<DateTime> fechaPesada;
  final Value<int> rowid;
  const PesadasRecepcionCompanion({
    this.id = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.recepcionUvaId = const Value.absent(),
    this.numeroPesada = const Value.absent(),
    this.unidadesEnPesada = const Value.absent(),
    this.pesoBrutoKg = const Value.absent(),
    this.taraAplicadaKg = const Value.absent(),
    this.pesoNetoKg = const Value.absent(),
    this.fechaPesada = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PesadasRecepcionCompanion.insert({
    required String id,
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isDeleted = const Value.absent(),
    required String recepcionUvaId,
    required int numeroPesada,
    required int unidadesEnPesada,
    required double pesoBrutoKg,
    this.taraAplicadaKg = const Value.absent(),
    required double pesoNetoKg,
    required DateTime fechaPesada,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       recepcionUvaId = Value(recepcionUvaId),
       numeroPesada = Value(numeroPesada),
       unidadesEnPesada = Value(unidadesEnPesada),
       pesoBrutoKg = Value(pesoBrutoKg),
       pesoNetoKg = Value(pesoNetoKg),
       fechaPesada = Value(fechaPesada);
  static Insertable<PesadaRecepcionRow> custom({
    Expression<String>? id,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? recepcionUvaId,
    Expression<int>? numeroPesada,
    Expression<int>? unidadesEnPesada,
    Expression<double>? pesoBrutoKg,
    Expression<double>? taraAplicadaKg,
    Expression<double>? pesoNetoKg,
    Expression<DateTime>? fechaPesada,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (recepcionUvaId != null) 'recepcion_uva_id': recepcionUvaId,
      if (numeroPesada != null) 'numero_pesada': numeroPesada,
      if (unidadesEnPesada != null) 'unidades_en_pesada': unidadesEnPesada,
      if (pesoBrutoKg != null) 'peso_bruto_kg': pesoBrutoKg,
      if (taraAplicadaKg != null) 'tara_aplicada_kg': taraAplicadaKg,
      if (pesoNetoKg != null) 'peso_neto_kg': pesoNetoKg,
      if (fechaPesada != null) 'fecha_pesada': fechaPesada,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PesadasRecepcionCompanion copyWith({
    Value<String>? id,
    Value<String>? syncStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? recepcionUvaId,
    Value<int>? numeroPesada,
    Value<int>? unidadesEnPesada,
    Value<double>? pesoBrutoKg,
    Value<double>? taraAplicadaKg,
    Value<double>? pesoNetoKg,
    Value<DateTime>? fechaPesada,
    Value<int>? rowid,
  }) {
    return PesadasRecepcionCompanion(
      id: id ?? this.id,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      recepcionUvaId: recepcionUvaId ?? this.recepcionUvaId,
      numeroPesada: numeroPesada ?? this.numeroPesada,
      unidadesEnPesada: unidadesEnPesada ?? this.unidadesEnPesada,
      pesoBrutoKg: pesoBrutoKg ?? this.pesoBrutoKg,
      taraAplicadaKg: taraAplicadaKg ?? this.taraAplicadaKg,
      pesoNetoKg: pesoNetoKg ?? this.pesoNetoKg,
      fechaPesada: fechaPesada ?? this.fechaPesada,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (recepcionUvaId.present) {
      map['recepcion_uva_id'] = Variable<String>(recepcionUvaId.value);
    }
    if (numeroPesada.present) {
      map['numero_pesada'] = Variable<int>(numeroPesada.value);
    }
    if (unidadesEnPesada.present) {
      map['unidades_en_pesada'] = Variable<int>(unidadesEnPesada.value);
    }
    if (pesoBrutoKg.present) {
      map['peso_bruto_kg'] = Variable<double>(pesoBrutoKg.value);
    }
    if (taraAplicadaKg.present) {
      map['tara_aplicada_kg'] = Variable<double>(taraAplicadaKg.value);
    }
    if (pesoNetoKg.present) {
      map['peso_neto_kg'] = Variable<double>(pesoNetoKg.value);
    }
    if (fechaPesada.present) {
      map['fecha_pesada'] = Variable<DateTime>(fechaPesada.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PesadasRecepcionCompanion(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('recepcionUvaId: $recepcionUvaId, ')
          ..write('numeroPesada: $numeroPesada, ')
          ..write('unidadesEnPesada: $unidadesEnPesada, ')
          ..write('pesoBrutoKg: $pesoBrutoKg, ')
          ..write('taraAplicadaKg: $taraAplicadaKg, ')
          ..write('pesoNetoKg: $pesoNetoKg, ')
          ..write('fechaPesada: $fechaPesada, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MedicionesFermentacionTable extends MedicionesFermentacion
    with TableInfo<$MedicionesFermentacionTable, MedicionFermentacionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicionesFermentacionTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _loteVinoIdMeta = const VerificationMeta(
    'loteVinoId',
  );
  @override
  late final GeneratedColumn<String> loteVinoId = GeneratedColumn<String>(
    'lote_vino_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lotes_vino (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _usuarioIdMeta = const VerificationMeta(
    'usuarioId',
  );
  @override
  late final GeneratedColumn<String> usuarioId = GeneratedColumn<String>(
    'usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _fechaMedicionMeta = const VerificationMeta(
    'fechaMedicion',
  );
  @override
  late final GeneratedColumn<DateTime> fechaMedicion =
      GeneratedColumn<DateTime>(
        'fecha_medicion',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _temperaturaCMeta = const VerificationMeta(
    'temperaturaC',
  );
  @override
  late final GeneratedColumn<double> temperaturaC = GeneratedColumn<double>(
    'temperatura_c',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _densidadGlMeta = const VerificationMeta(
    'densidadGl',
  );
  @override
  late final GeneratedColumn<double> densidadGl = GeneratedColumn<double>(
    'densidad_gl',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frioActivadoMeta = const VerificationMeta(
    'frioActivado',
  );
  @override
  late final GeneratedColumn<bool> frioActivado = GeneratedColumn<bool>(
    'frio_activado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("frio_activado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _phLaboratorioMeta = const VerificationMeta(
    'phLaboratorio',
  );
  @override
  late final GeneratedColumn<double> phLaboratorio = GeneratedColumn<double>(
    'ph_laboratorio',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _acidezTotalGlMeta = const VerificationMeta(
    'acidezTotalGl',
  );
  @override
  late final GeneratedColumn<double> acidezTotalGl = GeneratedColumn<double>(
    'acidez_total_gl',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _acidezVolatilGlMeta = const VerificationMeta(
    'acidezVolatilGl',
  );
  @override
  late final GeneratedColumn<double> acidezVolatilGl = GeneratedColumn<double>(
    'acidez_volatil_gl',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _azucarResidualGlMeta = const VerificationMeta(
    'azucarResidualGl',
  );
  @override
  late final GeneratedColumn<double> azucarResidualGl = GeneratedColumn<double>(
    'azucar_residual_gl',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observacionesMeta = const VerificationMeta(
    'observaciones',
  );
  @override
  late final GeneratedColumn<String> observaciones = GeneratedColumn<String>(
    'observaciones',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    loteVinoId,
    usuarioId,
    fechaMedicion,
    temperaturaC,
    densidadGl,
    frioActivado,
    phLaboratorio,
    acidezTotalGl,
    acidezVolatilGl,
    azucarResidualGl,
    observaciones,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mediciones_fermentacion';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicionFermentacionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('lote_vino_id')) {
      context.handle(
        _loteVinoIdMeta,
        loteVinoId.isAcceptableOrUnknown(
          data['lote_vino_id']!,
          _loteVinoIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_loteVinoIdMeta);
    }
    if (data.containsKey('usuario_id')) {
      context.handle(
        _usuarioIdMeta,
        usuarioId.isAcceptableOrUnknown(data['usuario_id']!, _usuarioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_usuarioIdMeta);
    }
    if (data.containsKey('fecha_medicion')) {
      context.handle(
        _fechaMedicionMeta,
        fechaMedicion.isAcceptableOrUnknown(
          data['fecha_medicion']!,
          _fechaMedicionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaMedicionMeta);
    }
    if (data.containsKey('temperatura_c')) {
      context.handle(
        _temperaturaCMeta,
        temperaturaC.isAcceptableOrUnknown(
          data['temperatura_c']!,
          _temperaturaCMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_temperaturaCMeta);
    }
    if (data.containsKey('densidad_gl')) {
      context.handle(
        _densidadGlMeta,
        densidadGl.isAcceptableOrUnknown(data['densidad_gl']!, _densidadGlMeta),
      );
    } else if (isInserting) {
      context.missing(_densidadGlMeta);
    }
    if (data.containsKey('frio_activado')) {
      context.handle(
        _frioActivadoMeta,
        frioActivado.isAcceptableOrUnknown(
          data['frio_activado']!,
          _frioActivadoMeta,
        ),
      );
    }
    if (data.containsKey('ph_laboratorio')) {
      context.handle(
        _phLaboratorioMeta,
        phLaboratorio.isAcceptableOrUnknown(
          data['ph_laboratorio']!,
          _phLaboratorioMeta,
        ),
      );
    }
    if (data.containsKey('acidez_total_gl')) {
      context.handle(
        _acidezTotalGlMeta,
        acidezTotalGl.isAcceptableOrUnknown(
          data['acidez_total_gl']!,
          _acidezTotalGlMeta,
        ),
      );
    }
    if (data.containsKey('acidez_volatil_gl')) {
      context.handle(
        _acidezVolatilGlMeta,
        acidezVolatilGl.isAcceptableOrUnknown(
          data['acidez_volatil_gl']!,
          _acidezVolatilGlMeta,
        ),
      );
    }
    if (data.containsKey('azucar_residual_gl')) {
      context.handle(
        _azucarResidualGlMeta,
        azucarResidualGl.isAcceptableOrUnknown(
          data['azucar_residual_gl']!,
          _azucarResidualGlMeta,
        ),
      );
    }
    if (data.containsKey('observaciones')) {
      context.handle(
        _observacionesMeta,
        observaciones.isAcceptableOrUnknown(
          data['observaciones']!,
          _observacionesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicionFermentacionRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicionFermentacionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      loteVinoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lote_vino_id'],
      )!,
      usuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}usuario_id'],
      )!,
      fechaMedicion: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_medicion'],
      )!,
      temperaturaC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temperatura_c'],
      )!,
      densidadGl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}densidad_gl'],
      )!,
      frioActivado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}frio_activado'],
      )!,
      phLaboratorio: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ph_laboratorio'],
      ),
      acidezTotalGl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}acidez_total_gl'],
      ),
      acidezVolatilGl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}acidez_volatil_gl'],
      ),
      azucarResidualGl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}azucar_residual_gl'],
      ),
      observaciones: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observaciones'],
      ),
    );
  }

  @override
  $MedicionesFermentacionTable createAlias(String alias) {
    return $MedicionesFermentacionTable(attachedDatabase, alias);
  }
}

class MedicionFermentacionRow extends DataClass
    implements Insertable<MedicionFermentacionRow> {
  final String id;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String loteVinoId;
  final String usuarioId;
  final DateTime fechaMedicion;
  final double temperaturaC;
  final double densidadGl;
  final bool frioActivado;
  final double? phLaboratorio;
  final double? acidezTotalGl;
  final double? acidezVolatilGl;
  final double? azucarResidualGl;
  final String? observaciones;
  const MedicionFermentacionRow({
    required this.id,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.loteVinoId,
    required this.usuarioId,
    required this.fechaMedicion,
    required this.temperaturaC,
    required this.densidadGl,
    required this.frioActivado,
    this.phLaboratorio,
    this.acidezTotalGl,
    this.acidezVolatilGl,
    this.azucarResidualGl,
    this.observaciones,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['lote_vino_id'] = Variable<String>(loteVinoId);
    map['usuario_id'] = Variable<String>(usuarioId);
    map['fecha_medicion'] = Variable<DateTime>(fechaMedicion);
    map['temperatura_c'] = Variable<double>(temperaturaC);
    map['densidad_gl'] = Variable<double>(densidadGl);
    map['frio_activado'] = Variable<bool>(frioActivado);
    if (!nullToAbsent || phLaboratorio != null) {
      map['ph_laboratorio'] = Variable<double>(phLaboratorio);
    }
    if (!nullToAbsent || acidezTotalGl != null) {
      map['acidez_total_gl'] = Variable<double>(acidezTotalGl);
    }
    if (!nullToAbsent || acidezVolatilGl != null) {
      map['acidez_volatil_gl'] = Variable<double>(acidezVolatilGl);
    }
    if (!nullToAbsent || azucarResidualGl != null) {
      map['azucar_residual_gl'] = Variable<double>(azucarResidualGl);
    }
    if (!nullToAbsent || observaciones != null) {
      map['observaciones'] = Variable<String>(observaciones);
    }
    return map;
  }

  MedicionesFermentacionCompanion toCompanion(bool nullToAbsent) {
    return MedicionesFermentacionCompanion(
      id: Value(id),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      loteVinoId: Value(loteVinoId),
      usuarioId: Value(usuarioId),
      fechaMedicion: Value(fechaMedicion),
      temperaturaC: Value(temperaturaC),
      densidadGl: Value(densidadGl),
      frioActivado: Value(frioActivado),
      phLaboratorio: phLaboratorio == null && nullToAbsent
          ? const Value.absent()
          : Value(phLaboratorio),
      acidezTotalGl: acidezTotalGl == null && nullToAbsent
          ? const Value.absent()
          : Value(acidezTotalGl),
      acidezVolatilGl: acidezVolatilGl == null && nullToAbsent
          ? const Value.absent()
          : Value(acidezVolatilGl),
      azucarResidualGl: azucarResidualGl == null && nullToAbsent
          ? const Value.absent()
          : Value(azucarResidualGl),
      observaciones: observaciones == null && nullToAbsent
          ? const Value.absent()
          : Value(observaciones),
    );
  }

  factory MedicionFermentacionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicionFermentacionRow(
      id: serializer.fromJson<String>(json['id']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      loteVinoId: serializer.fromJson<String>(json['loteVinoId']),
      usuarioId: serializer.fromJson<String>(json['usuarioId']),
      fechaMedicion: serializer.fromJson<DateTime>(json['fechaMedicion']),
      temperaturaC: serializer.fromJson<double>(json['temperaturaC']),
      densidadGl: serializer.fromJson<double>(json['densidadGl']),
      frioActivado: serializer.fromJson<bool>(json['frioActivado']),
      phLaboratorio: serializer.fromJson<double?>(json['phLaboratorio']),
      acidezTotalGl: serializer.fromJson<double?>(json['acidezTotalGl']),
      acidezVolatilGl: serializer.fromJson<double?>(json['acidezVolatilGl']),
      azucarResidualGl: serializer.fromJson<double?>(json['azucarResidualGl']),
      observaciones: serializer.fromJson<String?>(json['observaciones']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'loteVinoId': serializer.toJson<String>(loteVinoId),
      'usuarioId': serializer.toJson<String>(usuarioId),
      'fechaMedicion': serializer.toJson<DateTime>(fechaMedicion),
      'temperaturaC': serializer.toJson<double>(temperaturaC),
      'densidadGl': serializer.toJson<double>(densidadGl),
      'frioActivado': serializer.toJson<bool>(frioActivado),
      'phLaboratorio': serializer.toJson<double?>(phLaboratorio),
      'acidezTotalGl': serializer.toJson<double?>(acidezTotalGl),
      'acidezVolatilGl': serializer.toJson<double?>(acidezVolatilGl),
      'azucarResidualGl': serializer.toJson<double?>(azucarResidualGl),
      'observaciones': serializer.toJson<String?>(observaciones),
    };
  }

  MedicionFermentacionRow copyWith({
    String? id,
    String? syncStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
    String? loteVinoId,
    String? usuarioId,
    DateTime? fechaMedicion,
    double? temperaturaC,
    double? densidadGl,
    bool? frioActivado,
    Value<double?> phLaboratorio = const Value.absent(),
    Value<double?> acidezTotalGl = const Value.absent(),
    Value<double?> acidezVolatilGl = const Value.absent(),
    Value<double?> azucarResidualGl = const Value.absent(),
    Value<String?> observaciones = const Value.absent(),
  }) => MedicionFermentacionRow(
    id: id ?? this.id,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    loteVinoId: loteVinoId ?? this.loteVinoId,
    usuarioId: usuarioId ?? this.usuarioId,
    fechaMedicion: fechaMedicion ?? this.fechaMedicion,
    temperaturaC: temperaturaC ?? this.temperaturaC,
    densidadGl: densidadGl ?? this.densidadGl,
    frioActivado: frioActivado ?? this.frioActivado,
    phLaboratorio: phLaboratorio.present
        ? phLaboratorio.value
        : this.phLaboratorio,
    acidezTotalGl: acidezTotalGl.present
        ? acidezTotalGl.value
        : this.acidezTotalGl,
    acidezVolatilGl: acidezVolatilGl.present
        ? acidezVolatilGl.value
        : this.acidezVolatilGl,
    azucarResidualGl: azucarResidualGl.present
        ? azucarResidualGl.value
        : this.azucarResidualGl,
    observaciones: observaciones.present
        ? observaciones.value
        : this.observaciones,
  );
  MedicionFermentacionRow copyWithCompanion(
    MedicionesFermentacionCompanion data,
  ) {
    return MedicionFermentacionRow(
      id: data.id.present ? data.id.value : this.id,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      loteVinoId: data.loteVinoId.present
          ? data.loteVinoId.value
          : this.loteVinoId,
      usuarioId: data.usuarioId.present ? data.usuarioId.value : this.usuarioId,
      fechaMedicion: data.fechaMedicion.present
          ? data.fechaMedicion.value
          : this.fechaMedicion,
      temperaturaC: data.temperaturaC.present
          ? data.temperaturaC.value
          : this.temperaturaC,
      densidadGl: data.densidadGl.present
          ? data.densidadGl.value
          : this.densidadGl,
      frioActivado: data.frioActivado.present
          ? data.frioActivado.value
          : this.frioActivado,
      phLaboratorio: data.phLaboratorio.present
          ? data.phLaboratorio.value
          : this.phLaboratorio,
      acidezTotalGl: data.acidezTotalGl.present
          ? data.acidezTotalGl.value
          : this.acidezTotalGl,
      acidezVolatilGl: data.acidezVolatilGl.present
          ? data.acidezVolatilGl.value
          : this.acidezVolatilGl,
      azucarResidualGl: data.azucarResidualGl.present
          ? data.azucarResidualGl.value
          : this.azucarResidualGl,
      observaciones: data.observaciones.present
          ? data.observaciones.value
          : this.observaciones,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicionFermentacionRow(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('loteVinoId: $loteVinoId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('fechaMedicion: $fechaMedicion, ')
          ..write('temperaturaC: $temperaturaC, ')
          ..write('densidadGl: $densidadGl, ')
          ..write('frioActivado: $frioActivado, ')
          ..write('phLaboratorio: $phLaboratorio, ')
          ..write('acidezTotalGl: $acidezTotalGl, ')
          ..write('acidezVolatilGl: $acidezVolatilGl, ')
          ..write('azucarResidualGl: $azucarResidualGl, ')
          ..write('observaciones: $observaciones')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    loteVinoId,
    usuarioId,
    fechaMedicion,
    temperaturaC,
    densidadGl,
    frioActivado,
    phLaboratorio,
    acidezTotalGl,
    acidezVolatilGl,
    azucarResidualGl,
    observaciones,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicionFermentacionRow &&
          other.id == this.id &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.loteVinoId == this.loteVinoId &&
          other.usuarioId == this.usuarioId &&
          other.fechaMedicion == this.fechaMedicion &&
          other.temperaturaC == this.temperaturaC &&
          other.densidadGl == this.densidadGl &&
          other.frioActivado == this.frioActivado &&
          other.phLaboratorio == this.phLaboratorio &&
          other.acidezTotalGl == this.acidezTotalGl &&
          other.acidezVolatilGl == this.acidezVolatilGl &&
          other.azucarResidualGl == this.azucarResidualGl &&
          other.observaciones == this.observaciones);
}

class MedicionesFermentacionCompanion
    extends UpdateCompanion<MedicionFermentacionRow> {
  final Value<String> id;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> loteVinoId;
  final Value<String> usuarioId;
  final Value<DateTime> fechaMedicion;
  final Value<double> temperaturaC;
  final Value<double> densidadGl;
  final Value<bool> frioActivado;
  final Value<double?> phLaboratorio;
  final Value<double?> acidezTotalGl;
  final Value<double?> acidezVolatilGl;
  final Value<double?> azucarResidualGl;
  final Value<String?> observaciones;
  final Value<int> rowid;
  const MedicionesFermentacionCompanion({
    this.id = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.loteVinoId = const Value.absent(),
    this.usuarioId = const Value.absent(),
    this.fechaMedicion = const Value.absent(),
    this.temperaturaC = const Value.absent(),
    this.densidadGl = const Value.absent(),
    this.frioActivado = const Value.absent(),
    this.phLaboratorio = const Value.absent(),
    this.acidezTotalGl = const Value.absent(),
    this.acidezVolatilGl = const Value.absent(),
    this.azucarResidualGl = const Value.absent(),
    this.observaciones = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedicionesFermentacionCompanion.insert({
    required String id,
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isDeleted = const Value.absent(),
    required String loteVinoId,
    required String usuarioId,
    required DateTime fechaMedicion,
    required double temperaturaC,
    required double densidadGl,
    this.frioActivado = const Value.absent(),
    this.phLaboratorio = const Value.absent(),
    this.acidezTotalGl = const Value.absent(),
    this.acidezVolatilGl = const Value.absent(),
    this.azucarResidualGl = const Value.absent(),
    this.observaciones = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       loteVinoId = Value(loteVinoId),
       usuarioId = Value(usuarioId),
       fechaMedicion = Value(fechaMedicion),
       temperaturaC = Value(temperaturaC),
       densidadGl = Value(densidadGl);
  static Insertable<MedicionFermentacionRow> custom({
    Expression<String>? id,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? loteVinoId,
    Expression<String>? usuarioId,
    Expression<DateTime>? fechaMedicion,
    Expression<double>? temperaturaC,
    Expression<double>? densidadGl,
    Expression<bool>? frioActivado,
    Expression<double>? phLaboratorio,
    Expression<double>? acidezTotalGl,
    Expression<double>? acidezVolatilGl,
    Expression<double>? azucarResidualGl,
    Expression<String>? observaciones,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (loteVinoId != null) 'lote_vino_id': loteVinoId,
      if (usuarioId != null) 'usuario_id': usuarioId,
      if (fechaMedicion != null) 'fecha_medicion': fechaMedicion,
      if (temperaturaC != null) 'temperatura_c': temperaturaC,
      if (densidadGl != null) 'densidad_gl': densidadGl,
      if (frioActivado != null) 'frio_activado': frioActivado,
      if (phLaboratorio != null) 'ph_laboratorio': phLaboratorio,
      if (acidezTotalGl != null) 'acidez_total_gl': acidezTotalGl,
      if (acidezVolatilGl != null) 'acidez_volatil_gl': acidezVolatilGl,
      if (azucarResidualGl != null) 'azucar_residual_gl': azucarResidualGl,
      if (observaciones != null) 'observaciones': observaciones,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedicionesFermentacionCompanion copyWith({
    Value<String>? id,
    Value<String>? syncStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? loteVinoId,
    Value<String>? usuarioId,
    Value<DateTime>? fechaMedicion,
    Value<double>? temperaturaC,
    Value<double>? densidadGl,
    Value<bool>? frioActivado,
    Value<double?>? phLaboratorio,
    Value<double?>? acidezTotalGl,
    Value<double?>? acidezVolatilGl,
    Value<double?>? azucarResidualGl,
    Value<String?>? observaciones,
    Value<int>? rowid,
  }) {
    return MedicionesFermentacionCompanion(
      id: id ?? this.id,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      loteVinoId: loteVinoId ?? this.loteVinoId,
      usuarioId: usuarioId ?? this.usuarioId,
      fechaMedicion: fechaMedicion ?? this.fechaMedicion,
      temperaturaC: temperaturaC ?? this.temperaturaC,
      densidadGl: densidadGl ?? this.densidadGl,
      frioActivado: frioActivado ?? this.frioActivado,
      phLaboratorio: phLaboratorio ?? this.phLaboratorio,
      acidezTotalGl: acidezTotalGl ?? this.acidezTotalGl,
      acidezVolatilGl: acidezVolatilGl ?? this.acidezVolatilGl,
      azucarResidualGl: azucarResidualGl ?? this.azucarResidualGl,
      observaciones: observaciones ?? this.observaciones,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (loteVinoId.present) {
      map['lote_vino_id'] = Variable<String>(loteVinoId.value);
    }
    if (usuarioId.present) {
      map['usuario_id'] = Variable<String>(usuarioId.value);
    }
    if (fechaMedicion.present) {
      map['fecha_medicion'] = Variable<DateTime>(fechaMedicion.value);
    }
    if (temperaturaC.present) {
      map['temperatura_c'] = Variable<double>(temperaturaC.value);
    }
    if (densidadGl.present) {
      map['densidad_gl'] = Variable<double>(densidadGl.value);
    }
    if (frioActivado.present) {
      map['frio_activado'] = Variable<bool>(frioActivado.value);
    }
    if (phLaboratorio.present) {
      map['ph_laboratorio'] = Variable<double>(phLaboratorio.value);
    }
    if (acidezTotalGl.present) {
      map['acidez_total_gl'] = Variable<double>(acidezTotalGl.value);
    }
    if (acidezVolatilGl.present) {
      map['acidez_volatil_gl'] = Variable<double>(acidezVolatilGl.value);
    }
    if (azucarResidualGl.present) {
      map['azucar_residual_gl'] = Variable<double>(azucarResidualGl.value);
    }
    if (observaciones.present) {
      map['observaciones'] = Variable<String>(observaciones.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicionesFermentacionCompanion(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('loteVinoId: $loteVinoId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('fechaMedicion: $fechaMedicion, ')
          ..write('temperaturaC: $temperaturaC, ')
          ..write('densidadGl: $densidadGl, ')
          ..write('frioActivado: $frioActivado, ')
          ..write('phLaboratorio: $phLaboratorio, ')
          ..write('acidezTotalGl: $acidezTotalGl, ')
          ..write('acidezVolatilGl: $acidezVolatilGl, ')
          ..write('azucarResidualGl: $azucarResidualGl, ')
          ..write('observaciones: $observaciones, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrasiegosMovimientosTable extends TrasiegosMovimientos
    with TableInfo<$TrasiegosMovimientosTable, TrasiegoMovimientoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrasiegosMovimientosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _loteVinoOrigenIdMeta = const VerificationMeta(
    'loteVinoOrigenId',
  );
  @override
  late final GeneratedColumn<String> loteVinoOrigenId = GeneratedColumn<String>(
    'lote_vino_origen_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lotes_vino (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _loteVinoDestinoIdMeta = const VerificationMeta(
    'loteVinoDestinoId',
  );
  @override
  late final GeneratedColumn<String> loteVinoDestinoId =
      GeneratedColumn<String>(
        'lote_vino_destino_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES lotes_vino (id) ON DELETE RESTRICT',
        ),
      );
  static const VerificationMeta _recipienteOrigenIdMeta =
      const VerificationMeta('recipienteOrigenId');
  @override
  late final GeneratedColumn<String> recipienteOrigenId =
      GeneratedColumn<String>(
        'recipiente_origen_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES recipientes (id) ON DELETE RESTRICT',
        ),
      );
  static const VerificationMeta _recipienteDestinoIdMeta =
      const VerificationMeta('recipienteDestinoId');
  @override
  late final GeneratedColumn<String> recipienteDestinoId =
      GeneratedColumn<String>(
        'recipiente_destino_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES recipientes (id) ON DELETE RESTRICT',
        ),
      );
  static const VerificationMeta _usuarioIdMeta = const VerificationMeta(
    'usuarioId',
  );
  @override
  late final GeneratedColumn<String> usuarioId = GeneratedColumn<String>(
    'usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _tipoOperacionMeta = const VerificationMeta(
    'tipoOperacion',
  );
  @override
  late final GeneratedColumn<String> tipoOperacion = GeneratedColumn<String>(
    'tipo_operacion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMovimientoMeta = const VerificationMeta(
    'fechaMovimiento',
  );
  @override
  late final GeneratedColumn<DateTime> fechaMovimiento =
      GeneratedColumn<DateTime>(
        'fecha_movimiento',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _volumenTrasegadoLitrosMeta =
      const VerificationMeta('volumenTrasegadoLitros');
  @override
  late final GeneratedColumn<double> volumenTrasegadoLitros =
      GeneratedColumn<double>(
        'volumen_trasegado_litros',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _mermaLitrosMeta = const VerificationMeta(
    'mermaLitros',
  );
  @override
  late final GeneratedColumn<double> mermaLitros = GeneratedColumn<double>(
    'merma_litros',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _porcentajeCorteMeta = const VerificationMeta(
    'porcentajeCorte',
  );
  @override
  late final GeneratedColumn<double> porcentajeCorte = GeneratedColumn<double>(
    'porcentaje_corte',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _motivoOperacionMeta = const VerificationMeta(
    'motivoOperacion',
  );
  @override
  late final GeneratedColumn<String> motivoOperacion = GeneratedColumn<String>(
    'motivo_operacion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    loteVinoOrigenId,
    loteVinoDestinoId,
    recipienteOrigenId,
    recipienteDestinoId,
    usuarioId,
    tipoOperacion,
    fechaMovimiento,
    volumenTrasegadoLitros,
    mermaLitros,
    porcentajeCorte,
    motivoOperacion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trasiegos_movimientos';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrasiegoMovimientoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('lote_vino_origen_id')) {
      context.handle(
        _loteVinoOrigenIdMeta,
        loteVinoOrigenId.isAcceptableOrUnknown(
          data['lote_vino_origen_id']!,
          _loteVinoOrigenIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_loteVinoOrigenIdMeta);
    }
    if (data.containsKey('lote_vino_destino_id')) {
      context.handle(
        _loteVinoDestinoIdMeta,
        loteVinoDestinoId.isAcceptableOrUnknown(
          data['lote_vino_destino_id']!,
          _loteVinoDestinoIdMeta,
        ),
      );
    }
    if (data.containsKey('recipiente_origen_id')) {
      context.handle(
        _recipienteOrigenIdMeta,
        recipienteOrigenId.isAcceptableOrUnknown(
          data['recipiente_origen_id']!,
          _recipienteOrigenIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recipienteOrigenIdMeta);
    }
    if (data.containsKey('recipiente_destino_id')) {
      context.handle(
        _recipienteDestinoIdMeta,
        recipienteDestinoId.isAcceptableOrUnknown(
          data['recipiente_destino_id']!,
          _recipienteDestinoIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recipienteDestinoIdMeta);
    }
    if (data.containsKey('usuario_id')) {
      context.handle(
        _usuarioIdMeta,
        usuarioId.isAcceptableOrUnknown(data['usuario_id']!, _usuarioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_usuarioIdMeta);
    }
    if (data.containsKey('tipo_operacion')) {
      context.handle(
        _tipoOperacionMeta,
        tipoOperacion.isAcceptableOrUnknown(
          data['tipo_operacion']!,
          _tipoOperacionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tipoOperacionMeta);
    }
    if (data.containsKey('fecha_movimiento')) {
      context.handle(
        _fechaMovimientoMeta,
        fechaMovimiento.isAcceptableOrUnknown(
          data['fecha_movimiento']!,
          _fechaMovimientoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaMovimientoMeta);
    }
    if (data.containsKey('volumen_trasegado_litros')) {
      context.handle(
        _volumenTrasegadoLitrosMeta,
        volumenTrasegadoLitros.isAcceptableOrUnknown(
          data['volumen_trasegado_litros']!,
          _volumenTrasegadoLitrosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_volumenTrasegadoLitrosMeta);
    }
    if (data.containsKey('merma_litros')) {
      context.handle(
        _mermaLitrosMeta,
        mermaLitros.isAcceptableOrUnknown(
          data['merma_litros']!,
          _mermaLitrosMeta,
        ),
      );
    }
    if (data.containsKey('porcentaje_corte')) {
      context.handle(
        _porcentajeCorteMeta,
        porcentajeCorte.isAcceptableOrUnknown(
          data['porcentaje_corte']!,
          _porcentajeCorteMeta,
        ),
      );
    }
    if (data.containsKey('motivo_operacion')) {
      context.handle(
        _motivoOperacionMeta,
        motivoOperacion.isAcceptableOrUnknown(
          data['motivo_operacion']!,
          _motivoOperacionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_motivoOperacionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrasiegoMovimientoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrasiegoMovimientoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      loteVinoOrigenId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lote_vino_origen_id'],
      )!,
      loteVinoDestinoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lote_vino_destino_id'],
      ),
      recipienteOrigenId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipiente_origen_id'],
      )!,
      recipienteDestinoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipiente_destino_id'],
      )!,
      usuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}usuario_id'],
      )!,
      tipoOperacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_operacion'],
      )!,
      fechaMovimiento: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_movimiento'],
      )!,
      volumenTrasegadoLitros: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volumen_trasegado_litros'],
      )!,
      mermaLitros: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}merma_litros'],
      )!,
      porcentajeCorte: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}porcentaje_corte'],
      ),
      motivoOperacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo_operacion'],
      )!,
    );
  }

  @override
  $TrasiegosMovimientosTable createAlias(String alias) {
    return $TrasiegosMovimientosTable(attachedDatabase, alias);
  }
}

class TrasiegoMovimientoRow extends DataClass
    implements Insertable<TrasiegoMovimientoRow> {
  final String id;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String loteVinoOrigenId;
  final String? loteVinoDestinoId;
  final String recipienteOrigenId;
  final String recipienteDestinoId;
  final String usuarioId;
  final String tipoOperacion;
  final DateTime fechaMovimiento;
  final double volumenTrasegadoLitros;
  final double mermaLitros;
  final double? porcentajeCorte;
  final String motivoOperacion;
  const TrasiegoMovimientoRow({
    required this.id,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.loteVinoOrigenId,
    this.loteVinoDestinoId,
    required this.recipienteOrigenId,
    required this.recipienteDestinoId,
    required this.usuarioId,
    required this.tipoOperacion,
    required this.fechaMovimiento,
    required this.volumenTrasegadoLitros,
    required this.mermaLitros,
    this.porcentajeCorte,
    required this.motivoOperacion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['lote_vino_origen_id'] = Variable<String>(loteVinoOrigenId);
    if (!nullToAbsent || loteVinoDestinoId != null) {
      map['lote_vino_destino_id'] = Variable<String>(loteVinoDestinoId);
    }
    map['recipiente_origen_id'] = Variable<String>(recipienteOrigenId);
    map['recipiente_destino_id'] = Variable<String>(recipienteDestinoId);
    map['usuario_id'] = Variable<String>(usuarioId);
    map['tipo_operacion'] = Variable<String>(tipoOperacion);
    map['fecha_movimiento'] = Variable<DateTime>(fechaMovimiento);
    map['volumen_trasegado_litros'] = Variable<double>(volumenTrasegadoLitros);
    map['merma_litros'] = Variable<double>(mermaLitros);
    if (!nullToAbsent || porcentajeCorte != null) {
      map['porcentaje_corte'] = Variable<double>(porcentajeCorte);
    }
    map['motivo_operacion'] = Variable<String>(motivoOperacion);
    return map;
  }

  TrasiegosMovimientosCompanion toCompanion(bool nullToAbsent) {
    return TrasiegosMovimientosCompanion(
      id: Value(id),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      loteVinoOrigenId: Value(loteVinoOrigenId),
      loteVinoDestinoId: loteVinoDestinoId == null && nullToAbsent
          ? const Value.absent()
          : Value(loteVinoDestinoId),
      recipienteOrigenId: Value(recipienteOrigenId),
      recipienteDestinoId: Value(recipienteDestinoId),
      usuarioId: Value(usuarioId),
      tipoOperacion: Value(tipoOperacion),
      fechaMovimiento: Value(fechaMovimiento),
      volumenTrasegadoLitros: Value(volumenTrasegadoLitros),
      mermaLitros: Value(mermaLitros),
      porcentajeCorte: porcentajeCorte == null && nullToAbsent
          ? const Value.absent()
          : Value(porcentajeCorte),
      motivoOperacion: Value(motivoOperacion),
    );
  }

  factory TrasiegoMovimientoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrasiegoMovimientoRow(
      id: serializer.fromJson<String>(json['id']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      loteVinoOrigenId: serializer.fromJson<String>(json['loteVinoOrigenId']),
      loteVinoDestinoId: serializer.fromJson<String?>(
        json['loteVinoDestinoId'],
      ),
      recipienteOrigenId: serializer.fromJson<String>(
        json['recipienteOrigenId'],
      ),
      recipienteDestinoId: serializer.fromJson<String>(
        json['recipienteDestinoId'],
      ),
      usuarioId: serializer.fromJson<String>(json['usuarioId']),
      tipoOperacion: serializer.fromJson<String>(json['tipoOperacion']),
      fechaMovimiento: serializer.fromJson<DateTime>(json['fechaMovimiento']),
      volumenTrasegadoLitros: serializer.fromJson<double>(
        json['volumenTrasegadoLitros'],
      ),
      mermaLitros: serializer.fromJson<double>(json['mermaLitros']),
      porcentajeCorte: serializer.fromJson<double?>(json['porcentajeCorte']),
      motivoOperacion: serializer.fromJson<String>(json['motivoOperacion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'loteVinoOrigenId': serializer.toJson<String>(loteVinoOrigenId),
      'loteVinoDestinoId': serializer.toJson<String?>(loteVinoDestinoId),
      'recipienteOrigenId': serializer.toJson<String>(recipienteOrigenId),
      'recipienteDestinoId': serializer.toJson<String>(recipienteDestinoId),
      'usuarioId': serializer.toJson<String>(usuarioId),
      'tipoOperacion': serializer.toJson<String>(tipoOperacion),
      'fechaMovimiento': serializer.toJson<DateTime>(fechaMovimiento),
      'volumenTrasegadoLitros': serializer.toJson<double>(
        volumenTrasegadoLitros,
      ),
      'mermaLitros': serializer.toJson<double>(mermaLitros),
      'porcentajeCorte': serializer.toJson<double?>(porcentajeCorte),
      'motivoOperacion': serializer.toJson<String>(motivoOperacion),
    };
  }

  TrasiegoMovimientoRow copyWith({
    String? id,
    String? syncStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
    String? loteVinoOrigenId,
    Value<String?> loteVinoDestinoId = const Value.absent(),
    String? recipienteOrigenId,
    String? recipienteDestinoId,
    String? usuarioId,
    String? tipoOperacion,
    DateTime? fechaMovimiento,
    double? volumenTrasegadoLitros,
    double? mermaLitros,
    Value<double?> porcentajeCorte = const Value.absent(),
    String? motivoOperacion,
  }) => TrasiegoMovimientoRow(
    id: id ?? this.id,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    loteVinoOrigenId: loteVinoOrigenId ?? this.loteVinoOrigenId,
    loteVinoDestinoId: loteVinoDestinoId.present
        ? loteVinoDestinoId.value
        : this.loteVinoDestinoId,
    recipienteOrigenId: recipienteOrigenId ?? this.recipienteOrigenId,
    recipienteDestinoId: recipienteDestinoId ?? this.recipienteDestinoId,
    usuarioId: usuarioId ?? this.usuarioId,
    tipoOperacion: tipoOperacion ?? this.tipoOperacion,
    fechaMovimiento: fechaMovimiento ?? this.fechaMovimiento,
    volumenTrasegadoLitros:
        volumenTrasegadoLitros ?? this.volumenTrasegadoLitros,
    mermaLitros: mermaLitros ?? this.mermaLitros,
    porcentajeCorte: porcentajeCorte.present
        ? porcentajeCorte.value
        : this.porcentajeCorte,
    motivoOperacion: motivoOperacion ?? this.motivoOperacion,
  );
  TrasiegoMovimientoRow copyWithCompanion(TrasiegosMovimientosCompanion data) {
    return TrasiegoMovimientoRow(
      id: data.id.present ? data.id.value : this.id,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      loteVinoOrigenId: data.loteVinoOrigenId.present
          ? data.loteVinoOrigenId.value
          : this.loteVinoOrigenId,
      loteVinoDestinoId: data.loteVinoDestinoId.present
          ? data.loteVinoDestinoId.value
          : this.loteVinoDestinoId,
      recipienteOrigenId: data.recipienteOrigenId.present
          ? data.recipienteOrigenId.value
          : this.recipienteOrigenId,
      recipienteDestinoId: data.recipienteDestinoId.present
          ? data.recipienteDestinoId.value
          : this.recipienteDestinoId,
      usuarioId: data.usuarioId.present ? data.usuarioId.value : this.usuarioId,
      tipoOperacion: data.tipoOperacion.present
          ? data.tipoOperacion.value
          : this.tipoOperacion,
      fechaMovimiento: data.fechaMovimiento.present
          ? data.fechaMovimiento.value
          : this.fechaMovimiento,
      volumenTrasegadoLitros: data.volumenTrasegadoLitros.present
          ? data.volumenTrasegadoLitros.value
          : this.volumenTrasegadoLitros,
      mermaLitros: data.mermaLitros.present
          ? data.mermaLitros.value
          : this.mermaLitros,
      porcentajeCorte: data.porcentajeCorte.present
          ? data.porcentajeCorte.value
          : this.porcentajeCorte,
      motivoOperacion: data.motivoOperacion.present
          ? data.motivoOperacion.value
          : this.motivoOperacion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrasiegoMovimientoRow(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('loteVinoOrigenId: $loteVinoOrigenId, ')
          ..write('loteVinoDestinoId: $loteVinoDestinoId, ')
          ..write('recipienteOrigenId: $recipienteOrigenId, ')
          ..write('recipienteDestinoId: $recipienteDestinoId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('tipoOperacion: $tipoOperacion, ')
          ..write('fechaMovimiento: $fechaMovimiento, ')
          ..write('volumenTrasegadoLitros: $volumenTrasegadoLitros, ')
          ..write('mermaLitros: $mermaLitros, ')
          ..write('porcentajeCorte: $porcentajeCorte, ')
          ..write('motivoOperacion: $motivoOperacion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    loteVinoOrigenId,
    loteVinoDestinoId,
    recipienteOrigenId,
    recipienteDestinoId,
    usuarioId,
    tipoOperacion,
    fechaMovimiento,
    volumenTrasegadoLitros,
    mermaLitros,
    porcentajeCorte,
    motivoOperacion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrasiegoMovimientoRow &&
          other.id == this.id &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.loteVinoOrigenId == this.loteVinoOrigenId &&
          other.loteVinoDestinoId == this.loteVinoDestinoId &&
          other.recipienteOrigenId == this.recipienteOrigenId &&
          other.recipienteDestinoId == this.recipienteDestinoId &&
          other.usuarioId == this.usuarioId &&
          other.tipoOperacion == this.tipoOperacion &&
          other.fechaMovimiento == this.fechaMovimiento &&
          other.volumenTrasegadoLitros == this.volumenTrasegadoLitros &&
          other.mermaLitros == this.mermaLitros &&
          other.porcentajeCorte == this.porcentajeCorte &&
          other.motivoOperacion == this.motivoOperacion);
}

class TrasiegosMovimientosCompanion
    extends UpdateCompanion<TrasiegoMovimientoRow> {
  final Value<String> id;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> loteVinoOrigenId;
  final Value<String?> loteVinoDestinoId;
  final Value<String> recipienteOrigenId;
  final Value<String> recipienteDestinoId;
  final Value<String> usuarioId;
  final Value<String> tipoOperacion;
  final Value<DateTime> fechaMovimiento;
  final Value<double> volumenTrasegadoLitros;
  final Value<double> mermaLitros;
  final Value<double?> porcentajeCorte;
  final Value<String> motivoOperacion;
  final Value<int> rowid;
  const TrasiegosMovimientosCompanion({
    this.id = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.loteVinoOrigenId = const Value.absent(),
    this.loteVinoDestinoId = const Value.absent(),
    this.recipienteOrigenId = const Value.absent(),
    this.recipienteDestinoId = const Value.absent(),
    this.usuarioId = const Value.absent(),
    this.tipoOperacion = const Value.absent(),
    this.fechaMovimiento = const Value.absent(),
    this.volumenTrasegadoLitros = const Value.absent(),
    this.mermaLitros = const Value.absent(),
    this.porcentajeCorte = const Value.absent(),
    this.motivoOperacion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrasiegosMovimientosCompanion.insert({
    required String id,
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isDeleted = const Value.absent(),
    required String loteVinoOrigenId,
    this.loteVinoDestinoId = const Value.absent(),
    required String recipienteOrigenId,
    required String recipienteDestinoId,
    required String usuarioId,
    required String tipoOperacion,
    required DateTime fechaMovimiento,
    required double volumenTrasegadoLitros,
    this.mermaLitros = const Value.absent(),
    this.porcentajeCorte = const Value.absent(),
    required String motivoOperacion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       loteVinoOrigenId = Value(loteVinoOrigenId),
       recipienteOrigenId = Value(recipienteOrigenId),
       recipienteDestinoId = Value(recipienteDestinoId),
       usuarioId = Value(usuarioId),
       tipoOperacion = Value(tipoOperacion),
       fechaMovimiento = Value(fechaMovimiento),
       volumenTrasegadoLitros = Value(volumenTrasegadoLitros),
       motivoOperacion = Value(motivoOperacion);
  static Insertable<TrasiegoMovimientoRow> custom({
    Expression<String>? id,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? loteVinoOrigenId,
    Expression<String>? loteVinoDestinoId,
    Expression<String>? recipienteOrigenId,
    Expression<String>? recipienteDestinoId,
    Expression<String>? usuarioId,
    Expression<String>? tipoOperacion,
    Expression<DateTime>? fechaMovimiento,
    Expression<double>? volumenTrasegadoLitros,
    Expression<double>? mermaLitros,
    Expression<double>? porcentajeCorte,
    Expression<String>? motivoOperacion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (loteVinoOrigenId != null) 'lote_vino_origen_id': loteVinoOrigenId,
      if (loteVinoDestinoId != null) 'lote_vino_destino_id': loteVinoDestinoId,
      if (recipienteOrigenId != null)
        'recipiente_origen_id': recipienteOrigenId,
      if (recipienteDestinoId != null)
        'recipiente_destino_id': recipienteDestinoId,
      if (usuarioId != null) 'usuario_id': usuarioId,
      if (tipoOperacion != null) 'tipo_operacion': tipoOperacion,
      if (fechaMovimiento != null) 'fecha_movimiento': fechaMovimiento,
      if (volumenTrasegadoLitros != null)
        'volumen_trasegado_litros': volumenTrasegadoLitros,
      if (mermaLitros != null) 'merma_litros': mermaLitros,
      if (porcentajeCorte != null) 'porcentaje_corte': porcentajeCorte,
      if (motivoOperacion != null) 'motivo_operacion': motivoOperacion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrasiegosMovimientosCompanion copyWith({
    Value<String>? id,
    Value<String>? syncStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? loteVinoOrigenId,
    Value<String?>? loteVinoDestinoId,
    Value<String>? recipienteOrigenId,
    Value<String>? recipienteDestinoId,
    Value<String>? usuarioId,
    Value<String>? tipoOperacion,
    Value<DateTime>? fechaMovimiento,
    Value<double>? volumenTrasegadoLitros,
    Value<double>? mermaLitros,
    Value<double?>? porcentajeCorte,
    Value<String>? motivoOperacion,
    Value<int>? rowid,
  }) {
    return TrasiegosMovimientosCompanion(
      id: id ?? this.id,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      loteVinoOrigenId: loteVinoOrigenId ?? this.loteVinoOrigenId,
      loteVinoDestinoId: loteVinoDestinoId ?? this.loteVinoDestinoId,
      recipienteOrigenId: recipienteOrigenId ?? this.recipienteOrigenId,
      recipienteDestinoId: recipienteDestinoId ?? this.recipienteDestinoId,
      usuarioId: usuarioId ?? this.usuarioId,
      tipoOperacion: tipoOperacion ?? this.tipoOperacion,
      fechaMovimiento: fechaMovimiento ?? this.fechaMovimiento,
      volumenTrasegadoLitros:
          volumenTrasegadoLitros ?? this.volumenTrasegadoLitros,
      mermaLitros: mermaLitros ?? this.mermaLitros,
      porcentajeCorte: porcentajeCorte ?? this.porcentajeCorte,
      motivoOperacion: motivoOperacion ?? this.motivoOperacion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (loteVinoOrigenId.present) {
      map['lote_vino_origen_id'] = Variable<String>(loteVinoOrigenId.value);
    }
    if (loteVinoDestinoId.present) {
      map['lote_vino_destino_id'] = Variable<String>(loteVinoDestinoId.value);
    }
    if (recipienteOrigenId.present) {
      map['recipiente_origen_id'] = Variable<String>(recipienteOrigenId.value);
    }
    if (recipienteDestinoId.present) {
      map['recipiente_destino_id'] = Variable<String>(
        recipienteDestinoId.value,
      );
    }
    if (usuarioId.present) {
      map['usuario_id'] = Variable<String>(usuarioId.value);
    }
    if (tipoOperacion.present) {
      map['tipo_operacion'] = Variable<String>(tipoOperacion.value);
    }
    if (fechaMovimiento.present) {
      map['fecha_movimiento'] = Variable<DateTime>(fechaMovimiento.value);
    }
    if (volumenTrasegadoLitros.present) {
      map['volumen_trasegado_litros'] = Variable<double>(
        volumenTrasegadoLitros.value,
      );
    }
    if (mermaLitros.present) {
      map['merma_litros'] = Variable<double>(mermaLitros.value);
    }
    if (porcentajeCorte.present) {
      map['porcentaje_corte'] = Variable<double>(porcentajeCorte.value);
    }
    if (motivoOperacion.present) {
      map['motivo_operacion'] = Variable<String>(motivoOperacion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrasiegosMovimientosCompanion(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('loteVinoOrigenId: $loteVinoOrigenId, ')
          ..write('loteVinoDestinoId: $loteVinoDestinoId, ')
          ..write('recipienteOrigenId: $recipienteOrigenId, ')
          ..write('recipienteDestinoId: $recipienteDestinoId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('tipoOperacion: $tipoOperacion, ')
          ..write('fechaMovimiento: $fechaMovimiento, ')
          ..write('volumenTrasegadoLitros: $volumenTrasegadoLitros, ')
          ..write('mermaLitros: $mermaLitros, ')
          ..write('porcentajeCorte: $porcentajeCorte, ')
          ..write('motivoOperacion: $motivoOperacion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrdenesEmbotelladoTable extends OrdenesEmbotellado
    with TableInfo<$OrdenesEmbotelladoTable, OrdenEmbotelladoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrdenesEmbotelladoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _loteVinoIdMeta = const VerificationMeta(
    'loteVinoId',
  );
  @override
  late final GeneratedColumn<String> loteVinoId = GeneratedColumn<String>(
    'lote_vino_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lotes_vino (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _usuarioIdMeta = const VerificationMeta(
    'usuarioId',
  );
  @override
  late final GeneratedColumn<String> usuarioId = GeneratedColumn<String>(
    'usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _codigoLoteEmbotelladoMeta =
      const VerificationMeta('codigoLoteEmbotellado');
  @override
  late final GeneratedColumn<String> codigoLoteEmbotellado =
      GeneratedColumn<String>(
        'codigo_lote_embotellado',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
      );
  static const VerificationMeta _fechaEmbotelladoMeta = const VerificationMeta(
    'fechaEmbotellado',
  );
  @override
  late final GeneratedColumn<DateTime> fechaEmbotellado =
      GeneratedColumn<DateTime>(
        'fecha_embotellado',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _volumenEnvasadoLitrosMeta =
      const VerificationMeta('volumenEnvasadoLitros');
  @override
  late final GeneratedColumn<double> volumenEnvasadoLitros =
      GeneratedColumn<double>(
        'volumen_envasado_litros',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _botellasProducidasMeta =
      const VerificationMeta('botellasProducidas');
  @override
  late final GeneratedColumn<int> botellasProducidas = GeneratedColumn<int>(
    'botellas_producidas',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mermaBotellasMeta = const VerificationMeta(
    'mermaBotellas',
  );
  @override
  late final GeneratedColumn<int> mermaBotellas = GeneratedColumn<int>(
    'merma_botellas',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _mermaCorchosMeta = const VerificationMeta(
    'mermaCorchos',
  );
  @override
  late final GeneratedColumn<int> mermaCorchos = GeneratedColumn<int>(
    'merma_corchos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _gradoAlcoholicoFinalMeta =
      const VerificationMeta('gradoAlcoholicoFinal');
  @override
  late final GeneratedColumn<double> gradoAlcoholicoFinal =
      GeneratedColumn<double>(
        'grado_alcoholico_final',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _phFinalMeta = const VerificationMeta(
    'phFinal',
  );
  @override
  late final GeneratedColumn<double> phFinal = GeneratedColumn<double>(
    'ph_final',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acidezTotalFinalGlMeta =
      const VerificationMeta('acidezTotalFinalGl');
  @override
  late final GeneratedColumn<double> acidezTotalFinalGl =
      GeneratedColumn<double>(
        'acidez_total_final_gl',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _acidezVolatilFinalGlMeta =
      const VerificationMeta('acidezVolatilFinalGl');
  @override
  late final GeneratedColumn<double> acidezVolatilFinalGl =
      GeneratedColumn<double>(
        'acidez_volatil_final_gl',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _azucarResidualFinalGlMeta =
      const VerificationMeta('azucarResidualFinalGl');
  @override
  late final GeneratedColumn<double> azucarResidualFinalGl =
      GeneratedColumn<double>(
        'azucar_residual_final_gl',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _so2LibreFinalMglMeta = const VerificationMeta(
    'so2LibreFinalMgl',
  );
  @override
  late final GeneratedColumn<double> so2LibreFinalMgl = GeneratedColumn<double>(
    'so2_libre_final_mgl',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _so2TotalFinalMglMeta = const VerificationMeta(
    'so2TotalFinalMgl',
  );
  @override
  late final GeneratedColumn<double> so2TotalFinalMgl = GeneratedColumn<double>(
    'so2_total_final_mgl',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    loteVinoId,
    usuarioId,
    codigoLoteEmbotellado,
    fechaEmbotellado,
    volumenEnvasadoLitros,
    botellasProducidas,
    mermaBotellas,
    mermaCorchos,
    gradoAlcoholicoFinal,
    phFinal,
    acidezTotalFinalGl,
    acidezVolatilFinalGl,
    azucarResidualFinalGl,
    so2LibreFinalMgl,
    so2TotalFinalMgl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ordenes_embotellado';
  @override
  VerificationContext validateIntegrity(
    Insertable<OrdenEmbotelladoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('lote_vino_id')) {
      context.handle(
        _loteVinoIdMeta,
        loteVinoId.isAcceptableOrUnknown(
          data['lote_vino_id']!,
          _loteVinoIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_loteVinoIdMeta);
    }
    if (data.containsKey('usuario_id')) {
      context.handle(
        _usuarioIdMeta,
        usuarioId.isAcceptableOrUnknown(data['usuario_id']!, _usuarioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_usuarioIdMeta);
    }
    if (data.containsKey('codigo_lote_embotellado')) {
      context.handle(
        _codigoLoteEmbotelladoMeta,
        codigoLoteEmbotellado.isAcceptableOrUnknown(
          data['codigo_lote_embotellado']!,
          _codigoLoteEmbotelladoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_codigoLoteEmbotelladoMeta);
    }
    if (data.containsKey('fecha_embotellado')) {
      context.handle(
        _fechaEmbotelladoMeta,
        fechaEmbotellado.isAcceptableOrUnknown(
          data['fecha_embotellado']!,
          _fechaEmbotelladoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaEmbotelladoMeta);
    }
    if (data.containsKey('volumen_envasado_litros')) {
      context.handle(
        _volumenEnvasadoLitrosMeta,
        volumenEnvasadoLitros.isAcceptableOrUnknown(
          data['volumen_envasado_litros']!,
          _volumenEnvasadoLitrosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_volumenEnvasadoLitrosMeta);
    }
    if (data.containsKey('botellas_producidas')) {
      context.handle(
        _botellasProducidasMeta,
        botellasProducidas.isAcceptableOrUnknown(
          data['botellas_producidas']!,
          _botellasProducidasMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_botellasProducidasMeta);
    }
    if (data.containsKey('merma_botellas')) {
      context.handle(
        _mermaBotellasMeta,
        mermaBotellas.isAcceptableOrUnknown(
          data['merma_botellas']!,
          _mermaBotellasMeta,
        ),
      );
    }
    if (data.containsKey('merma_corchos')) {
      context.handle(
        _mermaCorchosMeta,
        mermaCorchos.isAcceptableOrUnknown(
          data['merma_corchos']!,
          _mermaCorchosMeta,
        ),
      );
    }
    if (data.containsKey('grado_alcoholico_final')) {
      context.handle(
        _gradoAlcoholicoFinalMeta,
        gradoAlcoholicoFinal.isAcceptableOrUnknown(
          data['grado_alcoholico_final']!,
          _gradoAlcoholicoFinalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gradoAlcoholicoFinalMeta);
    }
    if (data.containsKey('ph_final')) {
      context.handle(
        _phFinalMeta,
        phFinal.isAcceptableOrUnknown(data['ph_final']!, _phFinalMeta),
      );
    } else if (isInserting) {
      context.missing(_phFinalMeta);
    }
    if (data.containsKey('acidez_total_final_gl')) {
      context.handle(
        _acidezTotalFinalGlMeta,
        acidezTotalFinalGl.isAcceptableOrUnknown(
          data['acidez_total_final_gl']!,
          _acidezTotalFinalGlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_acidezTotalFinalGlMeta);
    }
    if (data.containsKey('acidez_volatil_final_gl')) {
      context.handle(
        _acidezVolatilFinalGlMeta,
        acidezVolatilFinalGl.isAcceptableOrUnknown(
          data['acidez_volatil_final_gl']!,
          _acidezVolatilFinalGlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_acidezVolatilFinalGlMeta);
    }
    if (data.containsKey('azucar_residual_final_gl')) {
      context.handle(
        _azucarResidualFinalGlMeta,
        azucarResidualFinalGl.isAcceptableOrUnknown(
          data['azucar_residual_final_gl']!,
          _azucarResidualFinalGlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_azucarResidualFinalGlMeta);
    }
    if (data.containsKey('so2_libre_final_mgl')) {
      context.handle(
        _so2LibreFinalMglMeta,
        so2LibreFinalMgl.isAcceptableOrUnknown(
          data['so2_libre_final_mgl']!,
          _so2LibreFinalMglMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_so2LibreFinalMglMeta);
    }
    if (data.containsKey('so2_total_final_mgl')) {
      context.handle(
        _so2TotalFinalMglMeta,
        so2TotalFinalMgl.isAcceptableOrUnknown(
          data['so2_total_final_mgl']!,
          _so2TotalFinalMglMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_so2TotalFinalMglMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrdenEmbotelladoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrdenEmbotelladoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      loteVinoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lote_vino_id'],
      )!,
      usuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}usuario_id'],
      )!,
      codigoLoteEmbotellado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo_lote_embotellado'],
      )!,
      fechaEmbotellado: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_embotellado'],
      )!,
      volumenEnvasadoLitros: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volumen_envasado_litros'],
      )!,
      botellasProducidas: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}botellas_producidas'],
      )!,
      mermaBotellas: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}merma_botellas'],
      )!,
      mermaCorchos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}merma_corchos'],
      )!,
      gradoAlcoholicoFinal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grado_alcoholico_final'],
      )!,
      phFinal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ph_final'],
      )!,
      acidezTotalFinalGl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}acidez_total_final_gl'],
      )!,
      acidezVolatilFinalGl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}acidez_volatil_final_gl'],
      )!,
      azucarResidualFinalGl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}azucar_residual_final_gl'],
      )!,
      so2LibreFinalMgl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}so2_libre_final_mgl'],
      )!,
      so2TotalFinalMgl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}so2_total_final_mgl'],
      )!,
    );
  }

  @override
  $OrdenesEmbotelladoTable createAlias(String alias) {
    return $OrdenesEmbotelladoTable(attachedDatabase, alias);
  }
}

class OrdenEmbotelladoRow extends DataClass
    implements Insertable<OrdenEmbotelladoRow> {
  final String id;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String loteVinoId;
  final String usuarioId;
  final String codigoLoteEmbotellado;
  final DateTime fechaEmbotellado;
  final double volumenEnvasadoLitros;
  final int botellasProducidas;
  final int mermaBotellas;
  final int mermaCorchos;
  final double gradoAlcoholicoFinal;
  final double phFinal;
  final double acidezTotalFinalGl;
  final double acidezVolatilFinalGl;
  final double azucarResidualFinalGl;
  final double so2LibreFinalMgl;
  final double so2TotalFinalMgl;
  const OrdenEmbotelladoRow({
    required this.id,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.loteVinoId,
    required this.usuarioId,
    required this.codigoLoteEmbotellado,
    required this.fechaEmbotellado,
    required this.volumenEnvasadoLitros,
    required this.botellasProducidas,
    required this.mermaBotellas,
    required this.mermaCorchos,
    required this.gradoAlcoholicoFinal,
    required this.phFinal,
    required this.acidezTotalFinalGl,
    required this.acidezVolatilFinalGl,
    required this.azucarResidualFinalGl,
    required this.so2LibreFinalMgl,
    required this.so2TotalFinalMgl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['lote_vino_id'] = Variable<String>(loteVinoId);
    map['usuario_id'] = Variable<String>(usuarioId);
    map['codigo_lote_embotellado'] = Variable<String>(codigoLoteEmbotellado);
    map['fecha_embotellado'] = Variable<DateTime>(fechaEmbotellado);
    map['volumen_envasado_litros'] = Variable<double>(volumenEnvasadoLitros);
    map['botellas_producidas'] = Variable<int>(botellasProducidas);
    map['merma_botellas'] = Variable<int>(mermaBotellas);
    map['merma_corchos'] = Variable<int>(mermaCorchos);
    map['grado_alcoholico_final'] = Variable<double>(gradoAlcoholicoFinal);
    map['ph_final'] = Variable<double>(phFinal);
    map['acidez_total_final_gl'] = Variable<double>(acidezTotalFinalGl);
    map['acidez_volatil_final_gl'] = Variable<double>(acidezVolatilFinalGl);
    map['azucar_residual_final_gl'] = Variable<double>(azucarResidualFinalGl);
    map['so2_libre_final_mgl'] = Variable<double>(so2LibreFinalMgl);
    map['so2_total_final_mgl'] = Variable<double>(so2TotalFinalMgl);
    return map;
  }

  OrdenesEmbotelladoCompanion toCompanion(bool nullToAbsent) {
    return OrdenesEmbotelladoCompanion(
      id: Value(id),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      loteVinoId: Value(loteVinoId),
      usuarioId: Value(usuarioId),
      codigoLoteEmbotellado: Value(codigoLoteEmbotellado),
      fechaEmbotellado: Value(fechaEmbotellado),
      volumenEnvasadoLitros: Value(volumenEnvasadoLitros),
      botellasProducidas: Value(botellasProducidas),
      mermaBotellas: Value(mermaBotellas),
      mermaCorchos: Value(mermaCorchos),
      gradoAlcoholicoFinal: Value(gradoAlcoholicoFinal),
      phFinal: Value(phFinal),
      acidezTotalFinalGl: Value(acidezTotalFinalGl),
      acidezVolatilFinalGl: Value(acidezVolatilFinalGl),
      azucarResidualFinalGl: Value(azucarResidualFinalGl),
      so2LibreFinalMgl: Value(so2LibreFinalMgl),
      so2TotalFinalMgl: Value(so2TotalFinalMgl),
    );
  }

  factory OrdenEmbotelladoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrdenEmbotelladoRow(
      id: serializer.fromJson<String>(json['id']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      loteVinoId: serializer.fromJson<String>(json['loteVinoId']),
      usuarioId: serializer.fromJson<String>(json['usuarioId']),
      codigoLoteEmbotellado: serializer.fromJson<String>(
        json['codigoLoteEmbotellado'],
      ),
      fechaEmbotellado: serializer.fromJson<DateTime>(json['fechaEmbotellado']),
      volumenEnvasadoLitros: serializer.fromJson<double>(
        json['volumenEnvasadoLitros'],
      ),
      botellasProducidas: serializer.fromJson<int>(json['botellasProducidas']),
      mermaBotellas: serializer.fromJson<int>(json['mermaBotellas']),
      mermaCorchos: serializer.fromJson<int>(json['mermaCorchos']),
      gradoAlcoholicoFinal: serializer.fromJson<double>(
        json['gradoAlcoholicoFinal'],
      ),
      phFinal: serializer.fromJson<double>(json['phFinal']),
      acidezTotalFinalGl: serializer.fromJson<double>(
        json['acidezTotalFinalGl'],
      ),
      acidezVolatilFinalGl: serializer.fromJson<double>(
        json['acidezVolatilFinalGl'],
      ),
      azucarResidualFinalGl: serializer.fromJson<double>(
        json['azucarResidualFinalGl'],
      ),
      so2LibreFinalMgl: serializer.fromJson<double>(json['so2LibreFinalMgl']),
      so2TotalFinalMgl: serializer.fromJson<double>(json['so2TotalFinalMgl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'loteVinoId': serializer.toJson<String>(loteVinoId),
      'usuarioId': serializer.toJson<String>(usuarioId),
      'codigoLoteEmbotellado': serializer.toJson<String>(codigoLoteEmbotellado),
      'fechaEmbotellado': serializer.toJson<DateTime>(fechaEmbotellado),
      'volumenEnvasadoLitros': serializer.toJson<double>(volumenEnvasadoLitros),
      'botellasProducidas': serializer.toJson<int>(botellasProducidas),
      'mermaBotellas': serializer.toJson<int>(mermaBotellas),
      'mermaCorchos': serializer.toJson<int>(mermaCorchos),
      'gradoAlcoholicoFinal': serializer.toJson<double>(gradoAlcoholicoFinal),
      'phFinal': serializer.toJson<double>(phFinal),
      'acidezTotalFinalGl': serializer.toJson<double>(acidezTotalFinalGl),
      'acidezVolatilFinalGl': serializer.toJson<double>(acidezVolatilFinalGl),
      'azucarResidualFinalGl': serializer.toJson<double>(azucarResidualFinalGl),
      'so2LibreFinalMgl': serializer.toJson<double>(so2LibreFinalMgl),
      'so2TotalFinalMgl': serializer.toJson<double>(so2TotalFinalMgl),
    };
  }

  OrdenEmbotelladoRow copyWith({
    String? id,
    String? syncStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
    String? loteVinoId,
    String? usuarioId,
    String? codigoLoteEmbotellado,
    DateTime? fechaEmbotellado,
    double? volumenEnvasadoLitros,
    int? botellasProducidas,
    int? mermaBotellas,
    int? mermaCorchos,
    double? gradoAlcoholicoFinal,
    double? phFinal,
    double? acidezTotalFinalGl,
    double? acidezVolatilFinalGl,
    double? azucarResidualFinalGl,
    double? so2LibreFinalMgl,
    double? so2TotalFinalMgl,
  }) => OrdenEmbotelladoRow(
    id: id ?? this.id,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    loteVinoId: loteVinoId ?? this.loteVinoId,
    usuarioId: usuarioId ?? this.usuarioId,
    codigoLoteEmbotellado: codigoLoteEmbotellado ?? this.codigoLoteEmbotellado,
    fechaEmbotellado: fechaEmbotellado ?? this.fechaEmbotellado,
    volumenEnvasadoLitros: volumenEnvasadoLitros ?? this.volumenEnvasadoLitros,
    botellasProducidas: botellasProducidas ?? this.botellasProducidas,
    mermaBotellas: mermaBotellas ?? this.mermaBotellas,
    mermaCorchos: mermaCorchos ?? this.mermaCorchos,
    gradoAlcoholicoFinal: gradoAlcoholicoFinal ?? this.gradoAlcoholicoFinal,
    phFinal: phFinal ?? this.phFinal,
    acidezTotalFinalGl: acidezTotalFinalGl ?? this.acidezTotalFinalGl,
    acidezVolatilFinalGl: acidezVolatilFinalGl ?? this.acidezVolatilFinalGl,
    azucarResidualFinalGl: azucarResidualFinalGl ?? this.azucarResidualFinalGl,
    so2LibreFinalMgl: so2LibreFinalMgl ?? this.so2LibreFinalMgl,
    so2TotalFinalMgl: so2TotalFinalMgl ?? this.so2TotalFinalMgl,
  );
  OrdenEmbotelladoRow copyWithCompanion(OrdenesEmbotelladoCompanion data) {
    return OrdenEmbotelladoRow(
      id: data.id.present ? data.id.value : this.id,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      loteVinoId: data.loteVinoId.present
          ? data.loteVinoId.value
          : this.loteVinoId,
      usuarioId: data.usuarioId.present ? data.usuarioId.value : this.usuarioId,
      codigoLoteEmbotellado: data.codigoLoteEmbotellado.present
          ? data.codigoLoteEmbotellado.value
          : this.codigoLoteEmbotellado,
      fechaEmbotellado: data.fechaEmbotellado.present
          ? data.fechaEmbotellado.value
          : this.fechaEmbotellado,
      volumenEnvasadoLitros: data.volumenEnvasadoLitros.present
          ? data.volumenEnvasadoLitros.value
          : this.volumenEnvasadoLitros,
      botellasProducidas: data.botellasProducidas.present
          ? data.botellasProducidas.value
          : this.botellasProducidas,
      mermaBotellas: data.mermaBotellas.present
          ? data.mermaBotellas.value
          : this.mermaBotellas,
      mermaCorchos: data.mermaCorchos.present
          ? data.mermaCorchos.value
          : this.mermaCorchos,
      gradoAlcoholicoFinal: data.gradoAlcoholicoFinal.present
          ? data.gradoAlcoholicoFinal.value
          : this.gradoAlcoholicoFinal,
      phFinal: data.phFinal.present ? data.phFinal.value : this.phFinal,
      acidezTotalFinalGl: data.acidezTotalFinalGl.present
          ? data.acidezTotalFinalGl.value
          : this.acidezTotalFinalGl,
      acidezVolatilFinalGl: data.acidezVolatilFinalGl.present
          ? data.acidezVolatilFinalGl.value
          : this.acidezVolatilFinalGl,
      azucarResidualFinalGl: data.azucarResidualFinalGl.present
          ? data.azucarResidualFinalGl.value
          : this.azucarResidualFinalGl,
      so2LibreFinalMgl: data.so2LibreFinalMgl.present
          ? data.so2LibreFinalMgl.value
          : this.so2LibreFinalMgl,
      so2TotalFinalMgl: data.so2TotalFinalMgl.present
          ? data.so2TotalFinalMgl.value
          : this.so2TotalFinalMgl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrdenEmbotelladoRow(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('loteVinoId: $loteVinoId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('codigoLoteEmbotellado: $codigoLoteEmbotellado, ')
          ..write('fechaEmbotellado: $fechaEmbotellado, ')
          ..write('volumenEnvasadoLitros: $volumenEnvasadoLitros, ')
          ..write('botellasProducidas: $botellasProducidas, ')
          ..write('mermaBotellas: $mermaBotellas, ')
          ..write('mermaCorchos: $mermaCorchos, ')
          ..write('gradoAlcoholicoFinal: $gradoAlcoholicoFinal, ')
          ..write('phFinal: $phFinal, ')
          ..write('acidezTotalFinalGl: $acidezTotalFinalGl, ')
          ..write('acidezVolatilFinalGl: $acidezVolatilFinalGl, ')
          ..write('azucarResidualFinalGl: $azucarResidualFinalGl, ')
          ..write('so2LibreFinalMgl: $so2LibreFinalMgl, ')
          ..write('so2TotalFinalMgl: $so2TotalFinalMgl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    loteVinoId,
    usuarioId,
    codigoLoteEmbotellado,
    fechaEmbotellado,
    volumenEnvasadoLitros,
    botellasProducidas,
    mermaBotellas,
    mermaCorchos,
    gradoAlcoholicoFinal,
    phFinal,
    acidezTotalFinalGl,
    acidezVolatilFinalGl,
    azucarResidualFinalGl,
    so2LibreFinalMgl,
    so2TotalFinalMgl,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrdenEmbotelladoRow &&
          other.id == this.id &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.loteVinoId == this.loteVinoId &&
          other.usuarioId == this.usuarioId &&
          other.codigoLoteEmbotellado == this.codigoLoteEmbotellado &&
          other.fechaEmbotellado == this.fechaEmbotellado &&
          other.volumenEnvasadoLitros == this.volumenEnvasadoLitros &&
          other.botellasProducidas == this.botellasProducidas &&
          other.mermaBotellas == this.mermaBotellas &&
          other.mermaCorchos == this.mermaCorchos &&
          other.gradoAlcoholicoFinal == this.gradoAlcoholicoFinal &&
          other.phFinal == this.phFinal &&
          other.acidezTotalFinalGl == this.acidezTotalFinalGl &&
          other.acidezVolatilFinalGl == this.acidezVolatilFinalGl &&
          other.azucarResidualFinalGl == this.azucarResidualFinalGl &&
          other.so2LibreFinalMgl == this.so2LibreFinalMgl &&
          other.so2TotalFinalMgl == this.so2TotalFinalMgl);
}

class OrdenesEmbotelladoCompanion extends UpdateCompanion<OrdenEmbotelladoRow> {
  final Value<String> id;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> loteVinoId;
  final Value<String> usuarioId;
  final Value<String> codigoLoteEmbotellado;
  final Value<DateTime> fechaEmbotellado;
  final Value<double> volumenEnvasadoLitros;
  final Value<int> botellasProducidas;
  final Value<int> mermaBotellas;
  final Value<int> mermaCorchos;
  final Value<double> gradoAlcoholicoFinal;
  final Value<double> phFinal;
  final Value<double> acidezTotalFinalGl;
  final Value<double> acidezVolatilFinalGl;
  final Value<double> azucarResidualFinalGl;
  final Value<double> so2LibreFinalMgl;
  final Value<double> so2TotalFinalMgl;
  final Value<int> rowid;
  const OrdenesEmbotelladoCompanion({
    this.id = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.loteVinoId = const Value.absent(),
    this.usuarioId = const Value.absent(),
    this.codigoLoteEmbotellado = const Value.absent(),
    this.fechaEmbotellado = const Value.absent(),
    this.volumenEnvasadoLitros = const Value.absent(),
    this.botellasProducidas = const Value.absent(),
    this.mermaBotellas = const Value.absent(),
    this.mermaCorchos = const Value.absent(),
    this.gradoAlcoholicoFinal = const Value.absent(),
    this.phFinal = const Value.absent(),
    this.acidezTotalFinalGl = const Value.absent(),
    this.acidezVolatilFinalGl = const Value.absent(),
    this.azucarResidualFinalGl = const Value.absent(),
    this.so2LibreFinalMgl = const Value.absent(),
    this.so2TotalFinalMgl = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OrdenesEmbotelladoCompanion.insert({
    required String id,
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isDeleted = const Value.absent(),
    required String loteVinoId,
    required String usuarioId,
    required String codigoLoteEmbotellado,
    required DateTime fechaEmbotellado,
    required double volumenEnvasadoLitros,
    required int botellasProducidas,
    this.mermaBotellas = const Value.absent(),
    this.mermaCorchos = const Value.absent(),
    required double gradoAlcoholicoFinal,
    required double phFinal,
    required double acidezTotalFinalGl,
    required double acidezVolatilFinalGl,
    required double azucarResidualFinalGl,
    required double so2LibreFinalMgl,
    required double so2TotalFinalMgl,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       loteVinoId = Value(loteVinoId),
       usuarioId = Value(usuarioId),
       codigoLoteEmbotellado = Value(codigoLoteEmbotellado),
       fechaEmbotellado = Value(fechaEmbotellado),
       volumenEnvasadoLitros = Value(volumenEnvasadoLitros),
       botellasProducidas = Value(botellasProducidas),
       gradoAlcoholicoFinal = Value(gradoAlcoholicoFinal),
       phFinal = Value(phFinal),
       acidezTotalFinalGl = Value(acidezTotalFinalGl),
       acidezVolatilFinalGl = Value(acidezVolatilFinalGl),
       azucarResidualFinalGl = Value(azucarResidualFinalGl),
       so2LibreFinalMgl = Value(so2LibreFinalMgl),
       so2TotalFinalMgl = Value(so2TotalFinalMgl);
  static Insertable<OrdenEmbotelladoRow> custom({
    Expression<String>? id,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? loteVinoId,
    Expression<String>? usuarioId,
    Expression<String>? codigoLoteEmbotellado,
    Expression<DateTime>? fechaEmbotellado,
    Expression<double>? volumenEnvasadoLitros,
    Expression<int>? botellasProducidas,
    Expression<int>? mermaBotellas,
    Expression<int>? mermaCorchos,
    Expression<double>? gradoAlcoholicoFinal,
    Expression<double>? phFinal,
    Expression<double>? acidezTotalFinalGl,
    Expression<double>? acidezVolatilFinalGl,
    Expression<double>? azucarResidualFinalGl,
    Expression<double>? so2LibreFinalMgl,
    Expression<double>? so2TotalFinalMgl,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (loteVinoId != null) 'lote_vino_id': loteVinoId,
      if (usuarioId != null) 'usuario_id': usuarioId,
      if (codigoLoteEmbotellado != null)
        'codigo_lote_embotellado': codigoLoteEmbotellado,
      if (fechaEmbotellado != null) 'fecha_embotellado': fechaEmbotellado,
      if (volumenEnvasadoLitros != null)
        'volumen_envasado_litros': volumenEnvasadoLitros,
      if (botellasProducidas != null) 'botellas_producidas': botellasProducidas,
      if (mermaBotellas != null) 'merma_botellas': mermaBotellas,
      if (mermaCorchos != null) 'merma_corchos': mermaCorchos,
      if (gradoAlcoholicoFinal != null)
        'grado_alcoholico_final': gradoAlcoholicoFinal,
      if (phFinal != null) 'ph_final': phFinal,
      if (acidezTotalFinalGl != null)
        'acidez_total_final_gl': acidezTotalFinalGl,
      if (acidezVolatilFinalGl != null)
        'acidez_volatil_final_gl': acidezVolatilFinalGl,
      if (azucarResidualFinalGl != null)
        'azucar_residual_final_gl': azucarResidualFinalGl,
      if (so2LibreFinalMgl != null) 'so2_libre_final_mgl': so2LibreFinalMgl,
      if (so2TotalFinalMgl != null) 'so2_total_final_mgl': so2TotalFinalMgl,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OrdenesEmbotelladoCompanion copyWith({
    Value<String>? id,
    Value<String>? syncStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? loteVinoId,
    Value<String>? usuarioId,
    Value<String>? codigoLoteEmbotellado,
    Value<DateTime>? fechaEmbotellado,
    Value<double>? volumenEnvasadoLitros,
    Value<int>? botellasProducidas,
    Value<int>? mermaBotellas,
    Value<int>? mermaCorchos,
    Value<double>? gradoAlcoholicoFinal,
    Value<double>? phFinal,
    Value<double>? acidezTotalFinalGl,
    Value<double>? acidezVolatilFinalGl,
    Value<double>? azucarResidualFinalGl,
    Value<double>? so2LibreFinalMgl,
    Value<double>? so2TotalFinalMgl,
    Value<int>? rowid,
  }) {
    return OrdenesEmbotelladoCompanion(
      id: id ?? this.id,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      loteVinoId: loteVinoId ?? this.loteVinoId,
      usuarioId: usuarioId ?? this.usuarioId,
      codigoLoteEmbotellado:
          codigoLoteEmbotellado ?? this.codigoLoteEmbotellado,
      fechaEmbotellado: fechaEmbotellado ?? this.fechaEmbotellado,
      volumenEnvasadoLitros:
          volumenEnvasadoLitros ?? this.volumenEnvasadoLitros,
      botellasProducidas: botellasProducidas ?? this.botellasProducidas,
      mermaBotellas: mermaBotellas ?? this.mermaBotellas,
      mermaCorchos: mermaCorchos ?? this.mermaCorchos,
      gradoAlcoholicoFinal: gradoAlcoholicoFinal ?? this.gradoAlcoholicoFinal,
      phFinal: phFinal ?? this.phFinal,
      acidezTotalFinalGl: acidezTotalFinalGl ?? this.acidezTotalFinalGl,
      acidezVolatilFinalGl: acidezVolatilFinalGl ?? this.acidezVolatilFinalGl,
      azucarResidualFinalGl:
          azucarResidualFinalGl ?? this.azucarResidualFinalGl,
      so2LibreFinalMgl: so2LibreFinalMgl ?? this.so2LibreFinalMgl,
      so2TotalFinalMgl: so2TotalFinalMgl ?? this.so2TotalFinalMgl,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (loteVinoId.present) {
      map['lote_vino_id'] = Variable<String>(loteVinoId.value);
    }
    if (usuarioId.present) {
      map['usuario_id'] = Variable<String>(usuarioId.value);
    }
    if (codigoLoteEmbotellado.present) {
      map['codigo_lote_embotellado'] = Variable<String>(
        codigoLoteEmbotellado.value,
      );
    }
    if (fechaEmbotellado.present) {
      map['fecha_embotellado'] = Variable<DateTime>(fechaEmbotellado.value);
    }
    if (volumenEnvasadoLitros.present) {
      map['volumen_envasado_litros'] = Variable<double>(
        volumenEnvasadoLitros.value,
      );
    }
    if (botellasProducidas.present) {
      map['botellas_producidas'] = Variable<int>(botellasProducidas.value);
    }
    if (mermaBotellas.present) {
      map['merma_botellas'] = Variable<int>(mermaBotellas.value);
    }
    if (mermaCorchos.present) {
      map['merma_corchos'] = Variable<int>(mermaCorchos.value);
    }
    if (gradoAlcoholicoFinal.present) {
      map['grado_alcoholico_final'] = Variable<double>(
        gradoAlcoholicoFinal.value,
      );
    }
    if (phFinal.present) {
      map['ph_final'] = Variable<double>(phFinal.value);
    }
    if (acidezTotalFinalGl.present) {
      map['acidez_total_final_gl'] = Variable<double>(acidezTotalFinalGl.value);
    }
    if (acidezVolatilFinalGl.present) {
      map['acidez_volatil_final_gl'] = Variable<double>(
        acidezVolatilFinalGl.value,
      );
    }
    if (azucarResidualFinalGl.present) {
      map['azucar_residual_final_gl'] = Variable<double>(
        azucarResidualFinalGl.value,
      );
    }
    if (so2LibreFinalMgl.present) {
      map['so2_libre_final_mgl'] = Variable<double>(so2LibreFinalMgl.value);
    }
    if (so2TotalFinalMgl.present) {
      map['so2_total_final_mgl'] = Variable<double>(so2TotalFinalMgl.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrdenesEmbotelladoCompanion(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('loteVinoId: $loteVinoId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('codigoLoteEmbotellado: $codigoLoteEmbotellado, ')
          ..write('fechaEmbotellado: $fechaEmbotellado, ')
          ..write('volumenEnvasadoLitros: $volumenEnvasadoLitros, ')
          ..write('botellasProducidas: $botellasProducidas, ')
          ..write('mermaBotellas: $mermaBotellas, ')
          ..write('mermaCorchos: $mermaCorchos, ')
          ..write('gradoAlcoholicoFinal: $gradoAlcoholicoFinal, ')
          ..write('phFinal: $phFinal, ')
          ..write('acidezTotalFinalGl: $acidezTotalFinalGl, ')
          ..write('acidezVolatilFinalGl: $acidezVolatilFinalGl, ')
          ..write('azucarResidualFinalGl: $azucarResidualFinalGl, ')
          ..write('so2LibreFinalMgl: $so2LibreFinalMgl, ')
          ..write('so2TotalFinalMgl: $so2TotalFinalMgl, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InsumosCatalogoTable extends InsumosCatalogo
    with TableInfo<$InsumosCatalogoTable, InsumoCatalogoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InsumosCatalogoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _nombreInsumoMeta = const VerificationMeta(
    'nombreInsumo',
  );
  @override
  late final GeneratedColumn<String> nombreInsumo = GeneratedColumn<String>(
    'nombre_insumo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _categoriaMeta = const VerificationMeta(
    'categoria',
  );
  @override
  late final GeneratedColumn<String> categoria = GeneratedColumn<String>(
    'categoria',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unidadBaseMeta = const VerificationMeta(
    'unidadBase',
  );
  @override
  late final GeneratedColumn<String> unidadBase = GeneratedColumn<String>(
    'unidad_base',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stockMinimoAlertaMeta = const VerificationMeta(
    'stockMinimoAlerta',
  );
  @override
  late final GeneratedColumn<double> stockMinimoAlerta =
      GeneratedColumn<double>(
        'stock_minimo_alerta',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _saldoActualCalculadoMeta =
      const VerificationMeta('saldoActualCalculado');
  @override
  late final GeneratedColumn<double> saldoActualCalculado =
      GeneratedColumn<double>(
        'saldo_actual_calculado',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    nombreInsumo,
    categoria,
    unidadBase,
    stockMinimoAlerta,
    saldoActualCalculado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'insumos_catalogo';
  @override
  VerificationContext validateIntegrity(
    Insertable<InsumoCatalogoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('nombre_insumo')) {
      context.handle(
        _nombreInsumoMeta,
        nombreInsumo.isAcceptableOrUnknown(
          data['nombre_insumo']!,
          _nombreInsumoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nombreInsumoMeta);
    }
    if (data.containsKey('categoria')) {
      context.handle(
        _categoriaMeta,
        categoria.isAcceptableOrUnknown(data['categoria']!, _categoriaMeta),
      );
    } else if (isInserting) {
      context.missing(_categoriaMeta);
    }
    if (data.containsKey('unidad_base')) {
      context.handle(
        _unidadBaseMeta,
        unidadBase.isAcceptableOrUnknown(data['unidad_base']!, _unidadBaseMeta),
      );
    } else if (isInserting) {
      context.missing(_unidadBaseMeta);
    }
    if (data.containsKey('stock_minimo_alerta')) {
      context.handle(
        _stockMinimoAlertaMeta,
        stockMinimoAlerta.isAcceptableOrUnknown(
          data['stock_minimo_alerta']!,
          _stockMinimoAlertaMeta,
        ),
      );
    }
    if (data.containsKey('saldo_actual_calculado')) {
      context.handle(
        _saldoActualCalculadoMeta,
        saldoActualCalculado.isAcceptableOrUnknown(
          data['saldo_actual_calculado']!,
          _saldoActualCalculadoMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InsumoCatalogoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InsumoCatalogoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      nombreInsumo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre_insumo'],
      )!,
      categoria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}categoria'],
      )!,
      unidadBase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unidad_base'],
      )!,
      stockMinimoAlerta: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stock_minimo_alerta'],
      )!,
      saldoActualCalculado: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}saldo_actual_calculado'],
      )!,
    );
  }

  @override
  $InsumosCatalogoTable createAlias(String alias) {
    return $InsumosCatalogoTable(attachedDatabase, alias);
  }
}

class InsumoCatalogoRow extends DataClass
    implements Insertable<InsumoCatalogoRow> {
  final String id;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String nombreInsumo;
  final String categoria;
  final String unidadBase;
  final double stockMinimoAlerta;
  final double saldoActualCalculado;
  const InsumoCatalogoRow({
    required this.id,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.nombreInsumo,
    required this.categoria,
    required this.unidadBase,
    required this.stockMinimoAlerta,
    required this.saldoActualCalculado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['nombre_insumo'] = Variable<String>(nombreInsumo);
    map['categoria'] = Variable<String>(categoria);
    map['unidad_base'] = Variable<String>(unidadBase);
    map['stock_minimo_alerta'] = Variable<double>(stockMinimoAlerta);
    map['saldo_actual_calculado'] = Variable<double>(saldoActualCalculado);
    return map;
  }

  InsumosCatalogoCompanion toCompanion(bool nullToAbsent) {
    return InsumosCatalogoCompanion(
      id: Value(id),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      nombreInsumo: Value(nombreInsumo),
      categoria: Value(categoria),
      unidadBase: Value(unidadBase),
      stockMinimoAlerta: Value(stockMinimoAlerta),
      saldoActualCalculado: Value(saldoActualCalculado),
    );
  }

  factory InsumoCatalogoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InsumoCatalogoRow(
      id: serializer.fromJson<String>(json['id']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      nombreInsumo: serializer.fromJson<String>(json['nombreInsumo']),
      categoria: serializer.fromJson<String>(json['categoria']),
      unidadBase: serializer.fromJson<String>(json['unidadBase']),
      stockMinimoAlerta: serializer.fromJson<double>(json['stockMinimoAlerta']),
      saldoActualCalculado: serializer.fromJson<double>(
        json['saldoActualCalculado'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'nombreInsumo': serializer.toJson<String>(nombreInsumo),
      'categoria': serializer.toJson<String>(categoria),
      'unidadBase': serializer.toJson<String>(unidadBase),
      'stockMinimoAlerta': serializer.toJson<double>(stockMinimoAlerta),
      'saldoActualCalculado': serializer.toJson<double>(saldoActualCalculado),
    };
  }

  InsumoCatalogoRow copyWith({
    String? id,
    String? syncStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
    String? nombreInsumo,
    String? categoria,
    String? unidadBase,
    double? stockMinimoAlerta,
    double? saldoActualCalculado,
  }) => InsumoCatalogoRow(
    id: id ?? this.id,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    nombreInsumo: nombreInsumo ?? this.nombreInsumo,
    categoria: categoria ?? this.categoria,
    unidadBase: unidadBase ?? this.unidadBase,
    stockMinimoAlerta: stockMinimoAlerta ?? this.stockMinimoAlerta,
    saldoActualCalculado: saldoActualCalculado ?? this.saldoActualCalculado,
  );
  InsumoCatalogoRow copyWithCompanion(InsumosCatalogoCompanion data) {
    return InsumoCatalogoRow(
      id: data.id.present ? data.id.value : this.id,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      nombreInsumo: data.nombreInsumo.present
          ? data.nombreInsumo.value
          : this.nombreInsumo,
      categoria: data.categoria.present ? data.categoria.value : this.categoria,
      unidadBase: data.unidadBase.present
          ? data.unidadBase.value
          : this.unidadBase,
      stockMinimoAlerta: data.stockMinimoAlerta.present
          ? data.stockMinimoAlerta.value
          : this.stockMinimoAlerta,
      saldoActualCalculado: data.saldoActualCalculado.present
          ? data.saldoActualCalculado.value
          : this.saldoActualCalculado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InsumoCatalogoRow(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('nombreInsumo: $nombreInsumo, ')
          ..write('categoria: $categoria, ')
          ..write('unidadBase: $unidadBase, ')
          ..write('stockMinimoAlerta: $stockMinimoAlerta, ')
          ..write('saldoActualCalculado: $saldoActualCalculado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    nombreInsumo,
    categoria,
    unidadBase,
    stockMinimoAlerta,
    saldoActualCalculado,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InsumoCatalogoRow &&
          other.id == this.id &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.nombreInsumo == this.nombreInsumo &&
          other.categoria == this.categoria &&
          other.unidadBase == this.unidadBase &&
          other.stockMinimoAlerta == this.stockMinimoAlerta &&
          other.saldoActualCalculado == this.saldoActualCalculado);
}

class InsumosCatalogoCompanion extends UpdateCompanion<InsumoCatalogoRow> {
  final Value<String> id;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> nombreInsumo;
  final Value<String> categoria;
  final Value<String> unidadBase;
  final Value<double> stockMinimoAlerta;
  final Value<double> saldoActualCalculado;
  final Value<int> rowid;
  const InsumosCatalogoCompanion({
    this.id = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.nombreInsumo = const Value.absent(),
    this.categoria = const Value.absent(),
    this.unidadBase = const Value.absent(),
    this.stockMinimoAlerta = const Value.absent(),
    this.saldoActualCalculado = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InsumosCatalogoCompanion.insert({
    required String id,
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isDeleted = const Value.absent(),
    required String nombreInsumo,
    required String categoria,
    required String unidadBase,
    this.stockMinimoAlerta = const Value.absent(),
    this.saldoActualCalculado = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       nombreInsumo = Value(nombreInsumo),
       categoria = Value(categoria),
       unidadBase = Value(unidadBase);
  static Insertable<InsumoCatalogoRow> custom({
    Expression<String>? id,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? nombreInsumo,
    Expression<String>? categoria,
    Expression<String>? unidadBase,
    Expression<double>? stockMinimoAlerta,
    Expression<double>? saldoActualCalculado,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (nombreInsumo != null) 'nombre_insumo': nombreInsumo,
      if (categoria != null) 'categoria': categoria,
      if (unidadBase != null) 'unidad_base': unidadBase,
      if (stockMinimoAlerta != null) 'stock_minimo_alerta': stockMinimoAlerta,
      if (saldoActualCalculado != null)
        'saldo_actual_calculado': saldoActualCalculado,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InsumosCatalogoCompanion copyWith({
    Value<String>? id,
    Value<String>? syncStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? nombreInsumo,
    Value<String>? categoria,
    Value<String>? unidadBase,
    Value<double>? stockMinimoAlerta,
    Value<double>? saldoActualCalculado,
    Value<int>? rowid,
  }) {
    return InsumosCatalogoCompanion(
      id: id ?? this.id,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      nombreInsumo: nombreInsumo ?? this.nombreInsumo,
      categoria: categoria ?? this.categoria,
      unidadBase: unidadBase ?? this.unidadBase,
      stockMinimoAlerta: stockMinimoAlerta ?? this.stockMinimoAlerta,
      saldoActualCalculado: saldoActualCalculado ?? this.saldoActualCalculado,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (nombreInsumo.present) {
      map['nombre_insumo'] = Variable<String>(nombreInsumo.value);
    }
    if (categoria.present) {
      map['categoria'] = Variable<String>(categoria.value);
    }
    if (unidadBase.present) {
      map['unidad_base'] = Variable<String>(unidadBase.value);
    }
    if (stockMinimoAlerta.present) {
      map['stock_minimo_alerta'] = Variable<double>(stockMinimoAlerta.value);
    }
    if (saldoActualCalculado.present) {
      map['saldo_actual_calculado'] = Variable<double>(
        saldoActualCalculado.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InsumosCatalogoCompanion(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('nombreInsumo: $nombreInsumo, ')
          ..write('categoria: $categoria, ')
          ..write('unidadBase: $unidadBase, ')
          ..write('stockMinimoAlerta: $stockMinimoAlerta, ')
          ..write('saldoActualCalculado: $saldoActualCalculado, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LotesInsumoTable extends LotesInsumo
    with TableInfo<$LotesInsumoTable, LoteInsumoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LotesInsumoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _insumoCatalogoIdMeta = const VerificationMeta(
    'insumoCatalogoId',
  );
  @override
  late final GeneratedColumn<String> insumoCatalogoId = GeneratedColumn<String>(
    'insumo_catalogo_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES insumos_catalogo (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _codigoLoteProveedorMeta =
      const VerificationMeta('codigoLoteProveedor');
  @override
  late final GeneratedColumn<String> codigoLoteProveedor =
      GeneratedColumn<String>(
        'codigo_lote_proveedor',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _fechaIngresoMeta = const VerificationMeta(
    'fechaIngreso',
  );
  @override
  late final GeneratedColumn<DateTime> fechaIngreso = GeneratedColumn<DateTime>(
    'fecha_ingreso',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaVencimientoMeta = const VerificationMeta(
    'fechaVencimiento',
  );
  @override
  late final GeneratedColumn<DateTime> fechaVencimiento =
      GeneratedColumn<DateTime>(
        'fecha_vencimiento',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _cantidadInicialMeta = const VerificationMeta(
    'cantidadInicial',
  );
  @override
  late final GeneratedColumn<double> cantidadInicial = GeneratedColumn<double>(
    'cantidad_inicial',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cantidadDisponibleMeta =
      const VerificationMeta('cantidadDisponible');
  @override
  late final GeneratedColumn<double> cantidadDisponible =
      GeneratedColumn<double>(
        'cantidad_disponible',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    insumoCatalogoId,
    codigoLoteProveedor,
    fechaIngreso,
    fechaVencimiento,
    cantidadInicial,
    cantidadDisponible,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lotes_insumo';
  @override
  VerificationContext validateIntegrity(
    Insertable<LoteInsumoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('insumo_catalogo_id')) {
      context.handle(
        _insumoCatalogoIdMeta,
        insumoCatalogoId.isAcceptableOrUnknown(
          data['insumo_catalogo_id']!,
          _insumoCatalogoIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_insumoCatalogoIdMeta);
    }
    if (data.containsKey('codigo_lote_proveedor')) {
      context.handle(
        _codigoLoteProveedorMeta,
        codigoLoteProveedor.isAcceptableOrUnknown(
          data['codigo_lote_proveedor']!,
          _codigoLoteProveedorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_codigoLoteProveedorMeta);
    }
    if (data.containsKey('fecha_ingreso')) {
      context.handle(
        _fechaIngresoMeta,
        fechaIngreso.isAcceptableOrUnknown(
          data['fecha_ingreso']!,
          _fechaIngresoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaIngresoMeta);
    }
    if (data.containsKey('fecha_vencimiento')) {
      context.handle(
        _fechaVencimientoMeta,
        fechaVencimiento.isAcceptableOrUnknown(
          data['fecha_vencimiento']!,
          _fechaVencimientoMeta,
        ),
      );
    }
    if (data.containsKey('cantidad_inicial')) {
      context.handle(
        _cantidadInicialMeta,
        cantidadInicial.isAcceptableOrUnknown(
          data['cantidad_inicial']!,
          _cantidadInicialMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cantidadInicialMeta);
    }
    if (data.containsKey('cantidad_disponible')) {
      context.handle(
        _cantidadDisponibleMeta,
        cantidadDisponible.isAcceptableOrUnknown(
          data['cantidad_disponible']!,
          _cantidadDisponibleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cantidadDisponibleMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {insumoCatalogoId, codigoLoteProveedor},
  ];
  @override
  LoteInsumoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LoteInsumoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      insumoCatalogoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}insumo_catalogo_id'],
      )!,
      codigoLoteProveedor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo_lote_proveedor'],
      )!,
      fechaIngreso: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_ingreso'],
      )!,
      fechaVencimiento: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_vencimiento'],
      ),
      cantidadInicial: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cantidad_inicial'],
      )!,
      cantidadDisponible: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cantidad_disponible'],
      )!,
    );
  }

  @override
  $LotesInsumoTable createAlias(String alias) {
    return $LotesInsumoTable(attachedDatabase, alias);
  }
}

class LoteInsumoRow extends DataClass implements Insertable<LoteInsumoRow> {
  final String id;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String insumoCatalogoId;
  final String codigoLoteProveedor;
  final DateTime fechaIngreso;
  final DateTime? fechaVencimiento;
  final double cantidadInicial;
  final double cantidadDisponible;
  const LoteInsumoRow({
    required this.id,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.insumoCatalogoId,
    required this.codigoLoteProveedor,
    required this.fechaIngreso,
    this.fechaVencimiento,
    required this.cantidadInicial,
    required this.cantidadDisponible,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['insumo_catalogo_id'] = Variable<String>(insumoCatalogoId);
    map['codigo_lote_proveedor'] = Variable<String>(codigoLoteProveedor);
    map['fecha_ingreso'] = Variable<DateTime>(fechaIngreso);
    if (!nullToAbsent || fechaVencimiento != null) {
      map['fecha_vencimiento'] = Variable<DateTime>(fechaVencimiento);
    }
    map['cantidad_inicial'] = Variable<double>(cantidadInicial);
    map['cantidad_disponible'] = Variable<double>(cantidadDisponible);
    return map;
  }

  LotesInsumoCompanion toCompanion(bool nullToAbsent) {
    return LotesInsumoCompanion(
      id: Value(id),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      insumoCatalogoId: Value(insumoCatalogoId),
      codigoLoteProveedor: Value(codigoLoteProveedor),
      fechaIngreso: Value(fechaIngreso),
      fechaVencimiento: fechaVencimiento == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaVencimiento),
      cantidadInicial: Value(cantidadInicial),
      cantidadDisponible: Value(cantidadDisponible),
    );
  }

  factory LoteInsumoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LoteInsumoRow(
      id: serializer.fromJson<String>(json['id']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      insumoCatalogoId: serializer.fromJson<String>(json['insumoCatalogoId']),
      codigoLoteProveedor: serializer.fromJson<String>(
        json['codigoLoteProveedor'],
      ),
      fechaIngreso: serializer.fromJson<DateTime>(json['fechaIngreso']),
      fechaVencimiento: serializer.fromJson<DateTime?>(
        json['fechaVencimiento'],
      ),
      cantidadInicial: serializer.fromJson<double>(json['cantidadInicial']),
      cantidadDisponible: serializer.fromJson<double>(
        json['cantidadDisponible'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'insumoCatalogoId': serializer.toJson<String>(insumoCatalogoId),
      'codigoLoteProveedor': serializer.toJson<String>(codigoLoteProveedor),
      'fechaIngreso': serializer.toJson<DateTime>(fechaIngreso),
      'fechaVencimiento': serializer.toJson<DateTime?>(fechaVencimiento),
      'cantidadInicial': serializer.toJson<double>(cantidadInicial),
      'cantidadDisponible': serializer.toJson<double>(cantidadDisponible),
    };
  }

  LoteInsumoRow copyWith({
    String? id,
    String? syncStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
    String? insumoCatalogoId,
    String? codigoLoteProveedor,
    DateTime? fechaIngreso,
    Value<DateTime?> fechaVencimiento = const Value.absent(),
    double? cantidadInicial,
    double? cantidadDisponible,
  }) => LoteInsumoRow(
    id: id ?? this.id,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    insumoCatalogoId: insumoCatalogoId ?? this.insumoCatalogoId,
    codigoLoteProveedor: codigoLoteProveedor ?? this.codigoLoteProveedor,
    fechaIngreso: fechaIngreso ?? this.fechaIngreso,
    fechaVencimiento: fechaVencimiento.present
        ? fechaVencimiento.value
        : this.fechaVencimiento,
    cantidadInicial: cantidadInicial ?? this.cantidadInicial,
    cantidadDisponible: cantidadDisponible ?? this.cantidadDisponible,
  );
  LoteInsumoRow copyWithCompanion(LotesInsumoCompanion data) {
    return LoteInsumoRow(
      id: data.id.present ? data.id.value : this.id,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      insumoCatalogoId: data.insumoCatalogoId.present
          ? data.insumoCatalogoId.value
          : this.insumoCatalogoId,
      codigoLoteProveedor: data.codigoLoteProveedor.present
          ? data.codigoLoteProveedor.value
          : this.codigoLoteProveedor,
      fechaIngreso: data.fechaIngreso.present
          ? data.fechaIngreso.value
          : this.fechaIngreso,
      fechaVencimiento: data.fechaVencimiento.present
          ? data.fechaVencimiento.value
          : this.fechaVencimiento,
      cantidadInicial: data.cantidadInicial.present
          ? data.cantidadInicial.value
          : this.cantidadInicial,
      cantidadDisponible: data.cantidadDisponible.present
          ? data.cantidadDisponible.value
          : this.cantidadDisponible,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LoteInsumoRow(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('insumoCatalogoId: $insumoCatalogoId, ')
          ..write('codigoLoteProveedor: $codigoLoteProveedor, ')
          ..write('fechaIngreso: $fechaIngreso, ')
          ..write('fechaVencimiento: $fechaVencimiento, ')
          ..write('cantidadInicial: $cantidadInicial, ')
          ..write('cantidadDisponible: $cantidadDisponible')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    insumoCatalogoId,
    codigoLoteProveedor,
    fechaIngreso,
    fechaVencimiento,
    cantidadInicial,
    cantidadDisponible,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoteInsumoRow &&
          other.id == this.id &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.insumoCatalogoId == this.insumoCatalogoId &&
          other.codigoLoteProveedor == this.codigoLoteProveedor &&
          other.fechaIngreso == this.fechaIngreso &&
          other.fechaVencimiento == this.fechaVencimiento &&
          other.cantidadInicial == this.cantidadInicial &&
          other.cantidadDisponible == this.cantidadDisponible);
}

class LotesInsumoCompanion extends UpdateCompanion<LoteInsumoRow> {
  final Value<String> id;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> insumoCatalogoId;
  final Value<String> codigoLoteProveedor;
  final Value<DateTime> fechaIngreso;
  final Value<DateTime?> fechaVencimiento;
  final Value<double> cantidadInicial;
  final Value<double> cantidadDisponible;
  final Value<int> rowid;
  const LotesInsumoCompanion({
    this.id = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.insumoCatalogoId = const Value.absent(),
    this.codigoLoteProveedor = const Value.absent(),
    this.fechaIngreso = const Value.absent(),
    this.fechaVencimiento = const Value.absent(),
    this.cantidadInicial = const Value.absent(),
    this.cantidadDisponible = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LotesInsumoCompanion.insert({
    required String id,
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isDeleted = const Value.absent(),
    required String insumoCatalogoId,
    required String codigoLoteProveedor,
    required DateTime fechaIngreso,
    this.fechaVencimiento = const Value.absent(),
    required double cantidadInicial,
    required double cantidadDisponible,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       insumoCatalogoId = Value(insumoCatalogoId),
       codigoLoteProveedor = Value(codigoLoteProveedor),
       fechaIngreso = Value(fechaIngreso),
       cantidadInicial = Value(cantidadInicial),
       cantidadDisponible = Value(cantidadDisponible);
  static Insertable<LoteInsumoRow> custom({
    Expression<String>? id,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? insumoCatalogoId,
    Expression<String>? codigoLoteProveedor,
    Expression<DateTime>? fechaIngreso,
    Expression<DateTime>? fechaVencimiento,
    Expression<double>? cantidadInicial,
    Expression<double>? cantidadDisponible,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (insumoCatalogoId != null) 'insumo_catalogo_id': insumoCatalogoId,
      if (codigoLoteProveedor != null)
        'codigo_lote_proveedor': codigoLoteProveedor,
      if (fechaIngreso != null) 'fecha_ingreso': fechaIngreso,
      if (fechaVencimiento != null) 'fecha_vencimiento': fechaVencimiento,
      if (cantidadInicial != null) 'cantidad_inicial': cantidadInicial,
      if (cantidadDisponible != null) 'cantidad_disponible': cantidadDisponible,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LotesInsumoCompanion copyWith({
    Value<String>? id,
    Value<String>? syncStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? insumoCatalogoId,
    Value<String>? codigoLoteProveedor,
    Value<DateTime>? fechaIngreso,
    Value<DateTime?>? fechaVencimiento,
    Value<double>? cantidadInicial,
    Value<double>? cantidadDisponible,
    Value<int>? rowid,
  }) {
    return LotesInsumoCompanion(
      id: id ?? this.id,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      insumoCatalogoId: insumoCatalogoId ?? this.insumoCatalogoId,
      codigoLoteProveedor: codigoLoteProveedor ?? this.codigoLoteProveedor,
      fechaIngreso: fechaIngreso ?? this.fechaIngreso,
      fechaVencimiento: fechaVencimiento ?? this.fechaVencimiento,
      cantidadInicial: cantidadInicial ?? this.cantidadInicial,
      cantidadDisponible: cantidadDisponible ?? this.cantidadDisponible,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (insumoCatalogoId.present) {
      map['insumo_catalogo_id'] = Variable<String>(insumoCatalogoId.value);
    }
    if (codigoLoteProveedor.present) {
      map['codigo_lote_proveedor'] = Variable<String>(
        codigoLoteProveedor.value,
      );
    }
    if (fechaIngreso.present) {
      map['fecha_ingreso'] = Variable<DateTime>(fechaIngreso.value);
    }
    if (fechaVencimiento.present) {
      map['fecha_vencimiento'] = Variable<DateTime>(fechaVencimiento.value);
    }
    if (cantidadInicial.present) {
      map['cantidad_inicial'] = Variable<double>(cantidadInicial.value);
    }
    if (cantidadDisponible.present) {
      map['cantidad_disponible'] = Variable<double>(cantidadDisponible.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LotesInsumoCompanion(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('insumoCatalogoId: $insumoCatalogoId, ')
          ..write('codigoLoteProveedor: $codigoLoteProveedor, ')
          ..write('fechaIngreso: $fechaIngreso, ')
          ..write('fechaVencimiento: $fechaVencimiento, ')
          ..write('cantidadInicial: $cantidadInicial, ')
          ..write('cantidadDisponible: $cantidadDisponible, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MovimientosInventarioTable extends MovimientosInventario
    with TableInfo<$MovimientosInventarioTable, MovimientoInventarioRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovimientosInventarioTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _loteInsumoIdMeta = const VerificationMeta(
    'loteInsumoId',
  );
  @override
  late final GeneratedColumn<String> loteInsumoId = GeneratedColumn<String>(
    'lote_insumo_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lotes_insumo (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _loteVinoIdMeta = const VerificationMeta(
    'loteVinoId',
  );
  @override
  late final GeneratedColumn<String> loteVinoId = GeneratedColumn<String>(
    'lote_vino_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lotes_vino (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _ordenEmbotelladoIdMeta =
      const VerificationMeta('ordenEmbotelladoId');
  @override
  late final GeneratedColumn<String> ordenEmbotelladoId =
      GeneratedColumn<String>(
        'orden_embotellado_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES ordenes_embotellado (id) ON DELETE RESTRICT',
        ),
      );
  static const VerificationMeta _usuarioIdMeta = const VerificationMeta(
    'usuarioId',
  );
  @override
  late final GeneratedColumn<String> usuarioId = GeneratedColumn<String>(
    'usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _fechaMovimientoMeta = const VerificationMeta(
    'fechaMovimiento',
  );
  @override
  late final GeneratedColumn<DateTime> fechaMovimiento =
      GeneratedColumn<DateTime>(
        'fecha_movimiento',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _tipoMovimientoMeta = const VerificationMeta(
    'tipoMovimiento',
  );
  @override
  late final GeneratedColumn<String> tipoMovimiento = GeneratedColumn<String>(
    'tipo_movimiento',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _etapaAplicacionMeta = const VerificationMeta(
    'etapaAplicacion',
  );
  @override
  late final GeneratedColumn<String> etapaAplicacion = GeneratedColumn<String>(
    'etapa_aplicacion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cantidadDeltaMeta = const VerificationMeta(
    'cantidadDelta',
  );
  @override
  late final GeneratedColumn<double> cantidadDelta = GeneratedColumn<double>(
    'cantidad_delta',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pendienteConciliacionMeta =
      const VerificationMeta('pendienteConciliacion');
  @override
  late final GeneratedColumn<bool> pendienteConciliacion =
      GeneratedColumn<bool>(
        'pendiente_conciliacion',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("pendiente_conciliacion" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _motivoObservacionMeta = const VerificationMeta(
    'motivoObservacion',
  );
  @override
  late final GeneratedColumn<String> motivoObservacion =
      GeneratedColumn<String>(
        'motivo_observacion',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    loteInsumoId,
    loteVinoId,
    ordenEmbotelladoId,
    usuarioId,
    fechaMovimiento,
    tipoMovimiento,
    etapaAplicacion,
    cantidadDelta,
    pendienteConciliacion,
    motivoObservacion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movimientos_inventario';
  @override
  VerificationContext validateIntegrity(
    Insertable<MovimientoInventarioRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('lote_insumo_id')) {
      context.handle(
        _loteInsumoIdMeta,
        loteInsumoId.isAcceptableOrUnknown(
          data['lote_insumo_id']!,
          _loteInsumoIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_loteInsumoIdMeta);
    }
    if (data.containsKey('lote_vino_id')) {
      context.handle(
        _loteVinoIdMeta,
        loteVinoId.isAcceptableOrUnknown(
          data['lote_vino_id']!,
          _loteVinoIdMeta,
        ),
      );
    }
    if (data.containsKey('orden_embotellado_id')) {
      context.handle(
        _ordenEmbotelladoIdMeta,
        ordenEmbotelladoId.isAcceptableOrUnknown(
          data['orden_embotellado_id']!,
          _ordenEmbotelladoIdMeta,
        ),
      );
    }
    if (data.containsKey('usuario_id')) {
      context.handle(
        _usuarioIdMeta,
        usuarioId.isAcceptableOrUnknown(data['usuario_id']!, _usuarioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_usuarioIdMeta);
    }
    if (data.containsKey('fecha_movimiento')) {
      context.handle(
        _fechaMovimientoMeta,
        fechaMovimiento.isAcceptableOrUnknown(
          data['fecha_movimiento']!,
          _fechaMovimientoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaMovimientoMeta);
    }
    if (data.containsKey('tipo_movimiento')) {
      context.handle(
        _tipoMovimientoMeta,
        tipoMovimiento.isAcceptableOrUnknown(
          data['tipo_movimiento']!,
          _tipoMovimientoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tipoMovimientoMeta);
    }
    if (data.containsKey('etapa_aplicacion')) {
      context.handle(
        _etapaAplicacionMeta,
        etapaAplicacion.isAcceptableOrUnknown(
          data['etapa_aplicacion']!,
          _etapaAplicacionMeta,
        ),
      );
    }
    if (data.containsKey('cantidad_delta')) {
      context.handle(
        _cantidadDeltaMeta,
        cantidadDelta.isAcceptableOrUnknown(
          data['cantidad_delta']!,
          _cantidadDeltaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cantidadDeltaMeta);
    }
    if (data.containsKey('pendiente_conciliacion')) {
      context.handle(
        _pendienteConciliacionMeta,
        pendienteConciliacion.isAcceptableOrUnknown(
          data['pendiente_conciliacion']!,
          _pendienteConciliacionMeta,
        ),
      );
    }
    if (data.containsKey('motivo_observacion')) {
      context.handle(
        _motivoObservacionMeta,
        motivoObservacion.isAcceptableOrUnknown(
          data['motivo_observacion']!,
          _motivoObservacionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MovimientoInventarioRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MovimientoInventarioRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      loteInsumoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lote_insumo_id'],
      )!,
      loteVinoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lote_vino_id'],
      ),
      ordenEmbotelladoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}orden_embotellado_id'],
      ),
      usuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}usuario_id'],
      )!,
      fechaMovimiento: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_movimiento'],
      )!,
      tipoMovimiento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_movimiento'],
      )!,
      etapaAplicacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}etapa_aplicacion'],
      ),
      cantidadDelta: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cantidad_delta'],
      )!,
      pendienteConciliacion: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pendiente_conciliacion'],
      )!,
      motivoObservacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo_observacion'],
      ),
    );
  }

  @override
  $MovimientosInventarioTable createAlias(String alias) {
    return $MovimientosInventarioTable(attachedDatabase, alias);
  }
}

class MovimientoInventarioRow extends DataClass
    implements Insertable<MovimientoInventarioRow> {
  final String id;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String loteInsumoId;
  final String? loteVinoId;
  final String? ordenEmbotelladoId;
  final String usuarioId;
  final DateTime fechaMovimiento;
  final String tipoMovimiento;
  final String? etapaAplicacion;
  final double cantidadDelta;
  final bool pendienteConciliacion;
  final String? motivoObservacion;
  const MovimientoInventarioRow({
    required this.id,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.loteInsumoId,
    this.loteVinoId,
    this.ordenEmbotelladoId,
    required this.usuarioId,
    required this.fechaMovimiento,
    required this.tipoMovimiento,
    this.etapaAplicacion,
    required this.cantidadDelta,
    required this.pendienteConciliacion,
    this.motivoObservacion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['lote_insumo_id'] = Variable<String>(loteInsumoId);
    if (!nullToAbsent || loteVinoId != null) {
      map['lote_vino_id'] = Variable<String>(loteVinoId);
    }
    if (!nullToAbsent || ordenEmbotelladoId != null) {
      map['orden_embotellado_id'] = Variable<String>(ordenEmbotelladoId);
    }
    map['usuario_id'] = Variable<String>(usuarioId);
    map['fecha_movimiento'] = Variable<DateTime>(fechaMovimiento);
    map['tipo_movimiento'] = Variable<String>(tipoMovimiento);
    if (!nullToAbsent || etapaAplicacion != null) {
      map['etapa_aplicacion'] = Variable<String>(etapaAplicacion);
    }
    map['cantidad_delta'] = Variable<double>(cantidadDelta);
    map['pendiente_conciliacion'] = Variable<bool>(pendienteConciliacion);
    if (!nullToAbsent || motivoObservacion != null) {
      map['motivo_observacion'] = Variable<String>(motivoObservacion);
    }
    return map;
  }

  MovimientosInventarioCompanion toCompanion(bool nullToAbsent) {
    return MovimientosInventarioCompanion(
      id: Value(id),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      loteInsumoId: Value(loteInsumoId),
      loteVinoId: loteVinoId == null && nullToAbsent
          ? const Value.absent()
          : Value(loteVinoId),
      ordenEmbotelladoId: ordenEmbotelladoId == null && nullToAbsent
          ? const Value.absent()
          : Value(ordenEmbotelladoId),
      usuarioId: Value(usuarioId),
      fechaMovimiento: Value(fechaMovimiento),
      tipoMovimiento: Value(tipoMovimiento),
      etapaAplicacion: etapaAplicacion == null && nullToAbsent
          ? const Value.absent()
          : Value(etapaAplicacion),
      cantidadDelta: Value(cantidadDelta),
      pendienteConciliacion: Value(pendienteConciliacion),
      motivoObservacion: motivoObservacion == null && nullToAbsent
          ? const Value.absent()
          : Value(motivoObservacion),
    );
  }

  factory MovimientoInventarioRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MovimientoInventarioRow(
      id: serializer.fromJson<String>(json['id']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      loteInsumoId: serializer.fromJson<String>(json['loteInsumoId']),
      loteVinoId: serializer.fromJson<String?>(json['loteVinoId']),
      ordenEmbotelladoId: serializer.fromJson<String?>(
        json['ordenEmbotelladoId'],
      ),
      usuarioId: serializer.fromJson<String>(json['usuarioId']),
      fechaMovimiento: serializer.fromJson<DateTime>(json['fechaMovimiento']),
      tipoMovimiento: serializer.fromJson<String>(json['tipoMovimiento']),
      etapaAplicacion: serializer.fromJson<String?>(json['etapaAplicacion']),
      cantidadDelta: serializer.fromJson<double>(json['cantidadDelta']),
      pendienteConciliacion: serializer.fromJson<bool>(
        json['pendienteConciliacion'],
      ),
      motivoObservacion: serializer.fromJson<String?>(
        json['motivoObservacion'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'loteInsumoId': serializer.toJson<String>(loteInsumoId),
      'loteVinoId': serializer.toJson<String?>(loteVinoId),
      'ordenEmbotelladoId': serializer.toJson<String?>(ordenEmbotelladoId),
      'usuarioId': serializer.toJson<String>(usuarioId),
      'fechaMovimiento': serializer.toJson<DateTime>(fechaMovimiento),
      'tipoMovimiento': serializer.toJson<String>(tipoMovimiento),
      'etapaAplicacion': serializer.toJson<String?>(etapaAplicacion),
      'cantidadDelta': serializer.toJson<double>(cantidadDelta),
      'pendienteConciliacion': serializer.toJson<bool>(pendienteConciliacion),
      'motivoObservacion': serializer.toJson<String?>(motivoObservacion),
    };
  }

  MovimientoInventarioRow copyWith({
    String? id,
    String? syncStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
    String? loteInsumoId,
    Value<String?> loteVinoId = const Value.absent(),
    Value<String?> ordenEmbotelladoId = const Value.absent(),
    String? usuarioId,
    DateTime? fechaMovimiento,
    String? tipoMovimiento,
    Value<String?> etapaAplicacion = const Value.absent(),
    double? cantidadDelta,
    bool? pendienteConciliacion,
    Value<String?> motivoObservacion = const Value.absent(),
  }) => MovimientoInventarioRow(
    id: id ?? this.id,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    loteInsumoId: loteInsumoId ?? this.loteInsumoId,
    loteVinoId: loteVinoId.present ? loteVinoId.value : this.loteVinoId,
    ordenEmbotelladoId: ordenEmbotelladoId.present
        ? ordenEmbotelladoId.value
        : this.ordenEmbotelladoId,
    usuarioId: usuarioId ?? this.usuarioId,
    fechaMovimiento: fechaMovimiento ?? this.fechaMovimiento,
    tipoMovimiento: tipoMovimiento ?? this.tipoMovimiento,
    etapaAplicacion: etapaAplicacion.present
        ? etapaAplicacion.value
        : this.etapaAplicacion,
    cantidadDelta: cantidadDelta ?? this.cantidadDelta,
    pendienteConciliacion: pendienteConciliacion ?? this.pendienteConciliacion,
    motivoObservacion: motivoObservacion.present
        ? motivoObservacion.value
        : this.motivoObservacion,
  );
  MovimientoInventarioRow copyWithCompanion(
    MovimientosInventarioCompanion data,
  ) {
    return MovimientoInventarioRow(
      id: data.id.present ? data.id.value : this.id,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      loteInsumoId: data.loteInsumoId.present
          ? data.loteInsumoId.value
          : this.loteInsumoId,
      loteVinoId: data.loteVinoId.present
          ? data.loteVinoId.value
          : this.loteVinoId,
      ordenEmbotelladoId: data.ordenEmbotelladoId.present
          ? data.ordenEmbotelladoId.value
          : this.ordenEmbotelladoId,
      usuarioId: data.usuarioId.present ? data.usuarioId.value : this.usuarioId,
      fechaMovimiento: data.fechaMovimiento.present
          ? data.fechaMovimiento.value
          : this.fechaMovimiento,
      tipoMovimiento: data.tipoMovimiento.present
          ? data.tipoMovimiento.value
          : this.tipoMovimiento,
      etapaAplicacion: data.etapaAplicacion.present
          ? data.etapaAplicacion.value
          : this.etapaAplicacion,
      cantidadDelta: data.cantidadDelta.present
          ? data.cantidadDelta.value
          : this.cantidadDelta,
      pendienteConciliacion: data.pendienteConciliacion.present
          ? data.pendienteConciliacion.value
          : this.pendienteConciliacion,
      motivoObservacion: data.motivoObservacion.present
          ? data.motivoObservacion.value
          : this.motivoObservacion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MovimientoInventarioRow(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('loteInsumoId: $loteInsumoId, ')
          ..write('loteVinoId: $loteVinoId, ')
          ..write('ordenEmbotelladoId: $ordenEmbotelladoId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('fechaMovimiento: $fechaMovimiento, ')
          ..write('tipoMovimiento: $tipoMovimiento, ')
          ..write('etapaAplicacion: $etapaAplicacion, ')
          ..write('cantidadDelta: $cantidadDelta, ')
          ..write('pendienteConciliacion: $pendienteConciliacion, ')
          ..write('motivoObservacion: $motivoObservacion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    loteInsumoId,
    loteVinoId,
    ordenEmbotelladoId,
    usuarioId,
    fechaMovimiento,
    tipoMovimiento,
    etapaAplicacion,
    cantidadDelta,
    pendienteConciliacion,
    motivoObservacion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MovimientoInventarioRow &&
          other.id == this.id &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.loteInsumoId == this.loteInsumoId &&
          other.loteVinoId == this.loteVinoId &&
          other.ordenEmbotelladoId == this.ordenEmbotelladoId &&
          other.usuarioId == this.usuarioId &&
          other.fechaMovimiento == this.fechaMovimiento &&
          other.tipoMovimiento == this.tipoMovimiento &&
          other.etapaAplicacion == this.etapaAplicacion &&
          other.cantidadDelta == this.cantidadDelta &&
          other.pendienteConciliacion == this.pendienteConciliacion &&
          other.motivoObservacion == this.motivoObservacion);
}

class MovimientosInventarioCompanion
    extends UpdateCompanion<MovimientoInventarioRow> {
  final Value<String> id;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> loteInsumoId;
  final Value<String?> loteVinoId;
  final Value<String?> ordenEmbotelladoId;
  final Value<String> usuarioId;
  final Value<DateTime> fechaMovimiento;
  final Value<String> tipoMovimiento;
  final Value<String?> etapaAplicacion;
  final Value<double> cantidadDelta;
  final Value<bool> pendienteConciliacion;
  final Value<String?> motivoObservacion;
  final Value<int> rowid;
  const MovimientosInventarioCompanion({
    this.id = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.loteInsumoId = const Value.absent(),
    this.loteVinoId = const Value.absent(),
    this.ordenEmbotelladoId = const Value.absent(),
    this.usuarioId = const Value.absent(),
    this.fechaMovimiento = const Value.absent(),
    this.tipoMovimiento = const Value.absent(),
    this.etapaAplicacion = const Value.absent(),
    this.cantidadDelta = const Value.absent(),
    this.pendienteConciliacion = const Value.absent(),
    this.motivoObservacion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MovimientosInventarioCompanion.insert({
    required String id,
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isDeleted = const Value.absent(),
    required String loteInsumoId,
    this.loteVinoId = const Value.absent(),
    this.ordenEmbotelladoId = const Value.absent(),
    required String usuarioId,
    required DateTime fechaMovimiento,
    required String tipoMovimiento,
    this.etapaAplicacion = const Value.absent(),
    required double cantidadDelta,
    this.pendienteConciliacion = const Value.absent(),
    this.motivoObservacion = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       loteInsumoId = Value(loteInsumoId),
       usuarioId = Value(usuarioId),
       fechaMovimiento = Value(fechaMovimiento),
       tipoMovimiento = Value(tipoMovimiento),
       cantidadDelta = Value(cantidadDelta);
  static Insertable<MovimientoInventarioRow> custom({
    Expression<String>? id,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? loteInsumoId,
    Expression<String>? loteVinoId,
    Expression<String>? ordenEmbotelladoId,
    Expression<String>? usuarioId,
    Expression<DateTime>? fechaMovimiento,
    Expression<String>? tipoMovimiento,
    Expression<String>? etapaAplicacion,
    Expression<double>? cantidadDelta,
    Expression<bool>? pendienteConciliacion,
    Expression<String>? motivoObservacion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (loteInsumoId != null) 'lote_insumo_id': loteInsumoId,
      if (loteVinoId != null) 'lote_vino_id': loteVinoId,
      if (ordenEmbotelladoId != null)
        'orden_embotellado_id': ordenEmbotelladoId,
      if (usuarioId != null) 'usuario_id': usuarioId,
      if (fechaMovimiento != null) 'fecha_movimiento': fechaMovimiento,
      if (tipoMovimiento != null) 'tipo_movimiento': tipoMovimiento,
      if (etapaAplicacion != null) 'etapa_aplicacion': etapaAplicacion,
      if (cantidadDelta != null) 'cantidad_delta': cantidadDelta,
      if (pendienteConciliacion != null)
        'pendiente_conciliacion': pendienteConciliacion,
      if (motivoObservacion != null) 'motivo_observacion': motivoObservacion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MovimientosInventarioCompanion copyWith({
    Value<String>? id,
    Value<String>? syncStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? loteInsumoId,
    Value<String?>? loteVinoId,
    Value<String?>? ordenEmbotelladoId,
    Value<String>? usuarioId,
    Value<DateTime>? fechaMovimiento,
    Value<String>? tipoMovimiento,
    Value<String?>? etapaAplicacion,
    Value<double>? cantidadDelta,
    Value<bool>? pendienteConciliacion,
    Value<String?>? motivoObservacion,
    Value<int>? rowid,
  }) {
    return MovimientosInventarioCompanion(
      id: id ?? this.id,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      loteInsumoId: loteInsumoId ?? this.loteInsumoId,
      loteVinoId: loteVinoId ?? this.loteVinoId,
      ordenEmbotelladoId: ordenEmbotelladoId ?? this.ordenEmbotelladoId,
      usuarioId: usuarioId ?? this.usuarioId,
      fechaMovimiento: fechaMovimiento ?? this.fechaMovimiento,
      tipoMovimiento: tipoMovimiento ?? this.tipoMovimiento,
      etapaAplicacion: etapaAplicacion ?? this.etapaAplicacion,
      cantidadDelta: cantidadDelta ?? this.cantidadDelta,
      pendienteConciliacion:
          pendienteConciliacion ?? this.pendienteConciliacion,
      motivoObservacion: motivoObservacion ?? this.motivoObservacion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (loteInsumoId.present) {
      map['lote_insumo_id'] = Variable<String>(loteInsumoId.value);
    }
    if (loteVinoId.present) {
      map['lote_vino_id'] = Variable<String>(loteVinoId.value);
    }
    if (ordenEmbotelladoId.present) {
      map['orden_embotellado_id'] = Variable<String>(ordenEmbotelladoId.value);
    }
    if (usuarioId.present) {
      map['usuario_id'] = Variable<String>(usuarioId.value);
    }
    if (fechaMovimiento.present) {
      map['fecha_movimiento'] = Variable<DateTime>(fechaMovimiento.value);
    }
    if (tipoMovimiento.present) {
      map['tipo_movimiento'] = Variable<String>(tipoMovimiento.value);
    }
    if (etapaAplicacion.present) {
      map['etapa_aplicacion'] = Variable<String>(etapaAplicacion.value);
    }
    if (cantidadDelta.present) {
      map['cantidad_delta'] = Variable<double>(cantidadDelta.value);
    }
    if (pendienteConciliacion.present) {
      map['pendiente_conciliacion'] = Variable<bool>(
        pendienteConciliacion.value,
      );
    }
    if (motivoObservacion.present) {
      map['motivo_observacion'] = Variable<String>(motivoObservacion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovimientosInventarioCompanion(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('loteInsumoId: $loteInsumoId, ')
          ..write('loteVinoId: $loteVinoId, ')
          ..write('ordenEmbotelladoId: $ordenEmbotelladoId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('fechaMovimiento: $fechaMovimiento, ')
          ..write('tipoMovimiento: $tipoMovimiento, ')
          ..write('etapaAplicacion: $etapaAplicacion, ')
          ..write('cantidadDelta: $cantidadDelta, ')
          ..write('pendienteConciliacion: $pendienteConciliacion, ')
          ..write('motivoObservacion: $motivoObservacion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AlertasOperativasTable extends AlertasOperativas
    with TableInfo<$AlertasOperativasTable, AlertaOperativaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlertasOperativasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _medicionFermentacionIdMeta =
      const VerificationMeta('medicionFermentacionId');
  @override
  late final GeneratedColumn<String> medicionFermentacionId =
      GeneratedColumn<String>(
        'medicion_fermentacion_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES mediciones_fermentacion (id) ON DELETE RESTRICT',
        ),
      );
  static const VerificationMeta _loteInsumoIdMeta = const VerificationMeta(
    'loteInsumoId',
  );
  @override
  late final GeneratedColumn<String> loteInsumoId = GeneratedColumn<String>(
    'lote_insumo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lotes_insumo (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _tipoAlertaMeta = const VerificationMeta(
    'tipoAlerta',
  );
  @override
  late final GeneratedColumn<String> tipoAlerta = GeneratedColumn<String>(
    'tipo_alerta',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _severidadMeta = const VerificationMeta(
    'severidad',
  );
  @override
  late final GeneratedColumn<String> severidad = GeneratedColumn<String>(
    'severidad',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mensajeMeta = const VerificationMeta(
    'mensaje',
  );
  @override
  late final GeneratedColumn<String> mensaje = GeneratedColumn<String>(
    'mensaje',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accionSugeridaMeta = const VerificationMeta(
    'accionSugerida',
  );
  @override
  late final GeneratedColumn<String> accionSugerida = GeneratedColumn<String>(
    'accion_sugerida',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaGeneracionMeta = const VerificationMeta(
    'fechaGeneracion',
  );
  @override
  late final GeneratedColumn<DateTime> fechaGeneracion =
      GeneratedColumn<DateTime>(
        'fecha_generacion',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _atendidaMeta = const VerificationMeta(
    'atendida',
  );
  @override
  late final GeneratedColumn<bool> atendida = GeneratedColumn<bool>(
    'atendida',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("atendida" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    medicionFermentacionId,
    loteInsumoId,
    tipoAlerta,
    severidad,
    mensaje,
    accionSugerida,
    fechaGeneracion,
    atendida,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'alertas_operativas';
  @override
  VerificationContext validateIntegrity(
    Insertable<AlertaOperativaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('medicion_fermentacion_id')) {
      context.handle(
        _medicionFermentacionIdMeta,
        medicionFermentacionId.isAcceptableOrUnknown(
          data['medicion_fermentacion_id']!,
          _medicionFermentacionIdMeta,
        ),
      );
    }
    if (data.containsKey('lote_insumo_id')) {
      context.handle(
        _loteInsumoIdMeta,
        loteInsumoId.isAcceptableOrUnknown(
          data['lote_insumo_id']!,
          _loteInsumoIdMeta,
        ),
      );
    }
    if (data.containsKey('tipo_alerta')) {
      context.handle(
        _tipoAlertaMeta,
        tipoAlerta.isAcceptableOrUnknown(data['tipo_alerta']!, _tipoAlertaMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoAlertaMeta);
    }
    if (data.containsKey('severidad')) {
      context.handle(
        _severidadMeta,
        severidad.isAcceptableOrUnknown(data['severidad']!, _severidadMeta),
      );
    } else if (isInserting) {
      context.missing(_severidadMeta);
    }
    if (data.containsKey('mensaje')) {
      context.handle(
        _mensajeMeta,
        mensaje.isAcceptableOrUnknown(data['mensaje']!, _mensajeMeta),
      );
    } else if (isInserting) {
      context.missing(_mensajeMeta);
    }
    if (data.containsKey('accion_sugerida')) {
      context.handle(
        _accionSugeridaMeta,
        accionSugerida.isAcceptableOrUnknown(
          data['accion_sugerida']!,
          _accionSugeridaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accionSugeridaMeta);
    }
    if (data.containsKey('fecha_generacion')) {
      context.handle(
        _fechaGeneracionMeta,
        fechaGeneracion.isAcceptableOrUnknown(
          data['fecha_generacion']!,
          _fechaGeneracionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaGeneracionMeta);
    }
    if (data.containsKey('atendida')) {
      context.handle(
        _atendidaMeta,
        atendida.isAcceptableOrUnknown(data['atendida']!, _atendidaMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AlertaOperativaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AlertaOperativaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      medicionFermentacionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medicion_fermentacion_id'],
      ),
      loteInsumoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lote_insumo_id'],
      ),
      tipoAlerta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_alerta'],
      )!,
      severidad: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}severidad'],
      )!,
      mensaje: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mensaje'],
      )!,
      accionSugerida: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}accion_sugerida'],
      )!,
      fechaGeneracion: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_generacion'],
      )!,
      atendida: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}atendida'],
      )!,
    );
  }

  @override
  $AlertasOperativasTable createAlias(String alias) {
    return $AlertasOperativasTable(attachedDatabase, alias);
  }
}

class AlertaOperativaRow extends DataClass
    implements Insertable<AlertaOperativaRow> {
  final String id;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String? medicionFermentacionId;
  final String? loteInsumoId;
  final String tipoAlerta;
  final String severidad;
  final String mensaje;
  final String accionSugerida;
  final DateTime fechaGeneracion;
  final bool atendida;
  const AlertaOperativaRow({
    required this.id,
    required this.syncStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
    this.medicionFermentacionId,
    this.loteInsumoId,
    required this.tipoAlerta,
    required this.severidad,
    required this.mensaje,
    required this.accionSugerida,
    required this.fechaGeneracion,
    required this.atendida,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || medicionFermentacionId != null) {
      map['medicion_fermentacion_id'] = Variable<String>(
        medicionFermentacionId,
      );
    }
    if (!nullToAbsent || loteInsumoId != null) {
      map['lote_insumo_id'] = Variable<String>(loteInsumoId);
    }
    map['tipo_alerta'] = Variable<String>(tipoAlerta);
    map['severidad'] = Variable<String>(severidad);
    map['mensaje'] = Variable<String>(mensaje);
    map['accion_sugerida'] = Variable<String>(accionSugerida);
    map['fecha_generacion'] = Variable<DateTime>(fechaGeneracion);
    map['atendida'] = Variable<bool>(atendida);
    return map;
  }

  AlertasOperativasCompanion toCompanion(bool nullToAbsent) {
    return AlertasOperativasCompanion(
      id: Value(id),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      medicionFermentacionId: medicionFermentacionId == null && nullToAbsent
          ? const Value.absent()
          : Value(medicionFermentacionId),
      loteInsumoId: loteInsumoId == null && nullToAbsent
          ? const Value.absent()
          : Value(loteInsumoId),
      tipoAlerta: Value(tipoAlerta),
      severidad: Value(severidad),
      mensaje: Value(mensaje),
      accionSugerida: Value(accionSugerida),
      fechaGeneracion: Value(fechaGeneracion),
      atendida: Value(atendida),
    );
  }

  factory AlertaOperativaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AlertaOperativaRow(
      id: serializer.fromJson<String>(json['id']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      medicionFermentacionId: serializer.fromJson<String?>(
        json['medicionFermentacionId'],
      ),
      loteInsumoId: serializer.fromJson<String?>(json['loteInsumoId']),
      tipoAlerta: serializer.fromJson<String>(json['tipoAlerta']),
      severidad: serializer.fromJson<String>(json['severidad']),
      mensaje: serializer.fromJson<String>(json['mensaje']),
      accionSugerida: serializer.fromJson<String>(json['accionSugerida']),
      fechaGeneracion: serializer.fromJson<DateTime>(json['fechaGeneracion']),
      atendida: serializer.fromJson<bool>(json['atendida']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'medicionFermentacionId': serializer.toJson<String?>(
        medicionFermentacionId,
      ),
      'loteInsumoId': serializer.toJson<String?>(loteInsumoId),
      'tipoAlerta': serializer.toJson<String>(tipoAlerta),
      'severidad': serializer.toJson<String>(severidad),
      'mensaje': serializer.toJson<String>(mensaje),
      'accionSugerida': serializer.toJson<String>(accionSugerida),
      'fechaGeneracion': serializer.toJson<DateTime>(fechaGeneracion),
      'atendida': serializer.toJson<bool>(atendida),
    };
  }

  AlertaOperativaRow copyWith({
    String? id,
    String? syncStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
    Value<String?> medicionFermentacionId = const Value.absent(),
    Value<String?> loteInsumoId = const Value.absent(),
    String? tipoAlerta,
    String? severidad,
    String? mensaje,
    String? accionSugerida,
    DateTime? fechaGeneracion,
    bool? atendida,
  }) => AlertaOperativaRow(
    id: id ?? this.id,
    syncStatus: syncStatus ?? this.syncStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    medicionFermentacionId: medicionFermentacionId.present
        ? medicionFermentacionId.value
        : this.medicionFermentacionId,
    loteInsumoId: loteInsumoId.present ? loteInsumoId.value : this.loteInsumoId,
    tipoAlerta: tipoAlerta ?? this.tipoAlerta,
    severidad: severidad ?? this.severidad,
    mensaje: mensaje ?? this.mensaje,
    accionSugerida: accionSugerida ?? this.accionSugerida,
    fechaGeneracion: fechaGeneracion ?? this.fechaGeneracion,
    atendida: atendida ?? this.atendida,
  );
  AlertaOperativaRow copyWithCompanion(AlertasOperativasCompanion data) {
    return AlertaOperativaRow(
      id: data.id.present ? data.id.value : this.id,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      medicionFermentacionId: data.medicionFermentacionId.present
          ? data.medicionFermentacionId.value
          : this.medicionFermentacionId,
      loteInsumoId: data.loteInsumoId.present
          ? data.loteInsumoId.value
          : this.loteInsumoId,
      tipoAlerta: data.tipoAlerta.present
          ? data.tipoAlerta.value
          : this.tipoAlerta,
      severidad: data.severidad.present ? data.severidad.value : this.severidad,
      mensaje: data.mensaje.present ? data.mensaje.value : this.mensaje,
      accionSugerida: data.accionSugerida.present
          ? data.accionSugerida.value
          : this.accionSugerida,
      fechaGeneracion: data.fechaGeneracion.present
          ? data.fechaGeneracion.value
          : this.fechaGeneracion,
      atendida: data.atendida.present ? data.atendida.value : this.atendida,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AlertaOperativaRow(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('medicionFermentacionId: $medicionFermentacionId, ')
          ..write('loteInsumoId: $loteInsumoId, ')
          ..write('tipoAlerta: $tipoAlerta, ')
          ..write('severidad: $severidad, ')
          ..write('mensaje: $mensaje, ')
          ..write('accionSugerida: $accionSugerida, ')
          ..write('fechaGeneracion: $fechaGeneracion, ')
          ..write('atendida: $atendida')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncStatus,
    createdAt,
    updatedAt,
    isDeleted,
    medicionFermentacionId,
    loteInsumoId,
    tipoAlerta,
    severidad,
    mensaje,
    accionSugerida,
    fechaGeneracion,
    atendida,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AlertaOperativaRow &&
          other.id == this.id &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.medicionFermentacionId == this.medicionFermentacionId &&
          other.loteInsumoId == this.loteInsumoId &&
          other.tipoAlerta == this.tipoAlerta &&
          other.severidad == this.severidad &&
          other.mensaje == this.mensaje &&
          other.accionSugerida == this.accionSugerida &&
          other.fechaGeneracion == this.fechaGeneracion &&
          other.atendida == this.atendida);
}

class AlertasOperativasCompanion extends UpdateCompanion<AlertaOperativaRow> {
  final Value<String> id;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String?> medicionFermentacionId;
  final Value<String?> loteInsumoId;
  final Value<String> tipoAlerta;
  final Value<String> severidad;
  final Value<String> mensaje;
  final Value<String> accionSugerida;
  final Value<DateTime> fechaGeneracion;
  final Value<bool> atendida;
  final Value<int> rowid;
  const AlertasOperativasCompanion({
    this.id = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.medicionFermentacionId = const Value.absent(),
    this.loteInsumoId = const Value.absent(),
    this.tipoAlerta = const Value.absent(),
    this.severidad = const Value.absent(),
    this.mensaje = const Value.absent(),
    this.accionSugerida = const Value.absent(),
    this.fechaGeneracion = const Value.absent(),
    this.atendida = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AlertasOperativasCompanion.insert({
    required String id,
    this.syncStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isDeleted = const Value.absent(),
    this.medicionFermentacionId = const Value.absent(),
    this.loteInsumoId = const Value.absent(),
    required String tipoAlerta,
    required String severidad,
    required String mensaje,
    required String accionSugerida,
    required DateTime fechaGeneracion,
    this.atendida = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       tipoAlerta = Value(tipoAlerta),
       severidad = Value(severidad),
       mensaje = Value(mensaje),
       accionSugerida = Value(accionSugerida),
       fechaGeneracion = Value(fechaGeneracion);
  static Insertable<AlertaOperativaRow> custom({
    Expression<String>? id,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? medicionFermentacionId,
    Expression<String>? loteInsumoId,
    Expression<String>? tipoAlerta,
    Expression<String>? severidad,
    Expression<String>? mensaje,
    Expression<String>? accionSugerida,
    Expression<DateTime>? fechaGeneracion,
    Expression<bool>? atendida,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (medicionFermentacionId != null)
        'medicion_fermentacion_id': medicionFermentacionId,
      if (loteInsumoId != null) 'lote_insumo_id': loteInsumoId,
      if (tipoAlerta != null) 'tipo_alerta': tipoAlerta,
      if (severidad != null) 'severidad': severidad,
      if (mensaje != null) 'mensaje': mensaje,
      if (accionSugerida != null) 'accion_sugerida': accionSugerida,
      if (fechaGeneracion != null) 'fecha_generacion': fechaGeneracion,
      if (atendida != null) 'atendida': atendida,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AlertasOperativasCompanion copyWith({
    Value<String>? id,
    Value<String>? syncStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String?>? medicionFermentacionId,
    Value<String?>? loteInsumoId,
    Value<String>? tipoAlerta,
    Value<String>? severidad,
    Value<String>? mensaje,
    Value<String>? accionSugerida,
    Value<DateTime>? fechaGeneracion,
    Value<bool>? atendida,
    Value<int>? rowid,
  }) {
    return AlertasOperativasCompanion(
      id: id ?? this.id,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      medicionFermentacionId:
          medicionFermentacionId ?? this.medicionFermentacionId,
      loteInsumoId: loteInsumoId ?? this.loteInsumoId,
      tipoAlerta: tipoAlerta ?? this.tipoAlerta,
      severidad: severidad ?? this.severidad,
      mensaje: mensaje ?? this.mensaje,
      accionSugerida: accionSugerida ?? this.accionSugerida,
      fechaGeneracion: fechaGeneracion ?? this.fechaGeneracion,
      atendida: atendida ?? this.atendida,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (medicionFermentacionId.present) {
      map['medicion_fermentacion_id'] = Variable<String>(
        medicionFermentacionId.value,
      );
    }
    if (loteInsumoId.present) {
      map['lote_insumo_id'] = Variable<String>(loteInsumoId.value);
    }
    if (tipoAlerta.present) {
      map['tipo_alerta'] = Variable<String>(tipoAlerta.value);
    }
    if (severidad.present) {
      map['severidad'] = Variable<String>(severidad.value);
    }
    if (mensaje.present) {
      map['mensaje'] = Variable<String>(mensaje.value);
    }
    if (accionSugerida.present) {
      map['accion_sugerida'] = Variable<String>(accionSugerida.value);
    }
    if (fechaGeneracion.present) {
      map['fecha_generacion'] = Variable<DateTime>(fechaGeneracion.value);
    }
    if (atendida.present) {
      map['atendida'] = Variable<bool>(atendida.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlertasOperativasCompanion(')
          ..write('id: $id, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('medicionFermentacionId: $medicionFermentacionId, ')
          ..write('loteInsumoId: $loteInsumoId, ')
          ..write('tipoAlerta: $tipoAlerta, ')
          ..write('severidad: $severidad, ')
          ..write('mensaje: $mensaje, ')
          ..write('accionSugerida: $accionSugerida, ')
          ..write('fechaGeneracion: $fechaGeneracion, ')
          ..write('atendida: $atendida, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncOutboxTable extends SyncOutbox
    with TableInfo<$SyncOutboxTable, SyncOutboxRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncOutboxTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entidadNombreMeta = const VerificationMeta(
    'entidadNombre',
  );
  @override
  late final GeneratedColumn<String> entidadNombre = GeneratedColumn<String>(
    'entidad_nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entidadIdMeta = const VerificationMeta(
    'entidadId',
  );
  @override
  late final GeneratedColumn<String> entidadId = GeneratedColumn<String>(
    'entidad_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operacionMeta = const VerificationMeta(
    'operacion',
  );
  @override
  late final GeneratedColumn<String> operacion = GeneratedColumn<String>(
    'operacion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _reintentosMeta = const VerificationMeta(
    'reintentos',
  );
  @override
  late final GeneratedColumn<int> reintentos = GeneratedColumn<int>(
    'reintentos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _ultimoErrorMeta = const VerificationMeta(
    'ultimoError',
  );
  @override
  late final GeneratedColumn<String> ultimoError = GeneratedColumn<String>(
    'ultimo_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _processedAtMeta = const VerificationMeta(
    'processedAt',
  );
  @override
  late final GeneratedColumn<DateTime> processedAt = GeneratedColumn<DateTime>(
    'processed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entidadNombre,
    entidadId,
    operacion,
    payloadJson,
    estado,
    reintentos,
    ultimoError,
    createdAt,
    processedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_outbox';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncOutboxRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('entidad_nombre')) {
      context.handle(
        _entidadNombreMeta,
        entidadNombre.isAcceptableOrUnknown(
          data['entidad_nombre']!,
          _entidadNombreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_entidadNombreMeta);
    }
    if (data.containsKey('entidad_id')) {
      context.handle(
        _entidadIdMeta,
        entidadId.isAcceptableOrUnknown(data['entidad_id']!, _entidadIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entidadIdMeta);
    }
    if (data.containsKey('operacion')) {
      context.handle(
        _operacionMeta,
        operacion.isAcceptableOrUnknown(data['operacion']!, _operacionMeta),
      );
    } else if (isInserting) {
      context.missing(_operacionMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('reintentos')) {
      context.handle(
        _reintentosMeta,
        reintentos.isAcceptableOrUnknown(data['reintentos']!, _reintentosMeta),
      );
    }
    if (data.containsKey('ultimo_error')) {
      context.handle(
        _ultimoErrorMeta,
        ultimoError.isAcceptableOrUnknown(
          data['ultimo_error']!,
          _ultimoErrorMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('processed_at')) {
      context.handle(
        _processedAtMeta,
        processedAt.isAcceptableOrUnknown(
          data['processed_at']!,
          _processedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncOutboxRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncOutboxRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      entidadNombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entidad_nombre'],
      )!,
      entidadId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entidad_id'],
      )!,
      operacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operacion'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      reintentos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reintentos'],
      )!,
      ultimoError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ultimo_error'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      processedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}processed_at'],
      ),
    );
  }

  @override
  $SyncOutboxTable createAlias(String alias) {
    return $SyncOutboxTable(attachedDatabase, alias);
  }
}

class SyncOutboxRow extends DataClass implements Insertable<SyncOutboxRow> {
  final String id;
  final String entidadNombre;
  final String entidadId;
  final String operacion;
  final String payloadJson;
  final String estado;
  final int reintentos;
  final String? ultimoError;
  final DateTime createdAt;
  final DateTime? processedAt;
  const SyncOutboxRow({
    required this.id,
    required this.entidadNombre,
    required this.entidadId,
    required this.operacion,
    required this.payloadJson,
    required this.estado,
    required this.reintentos,
    this.ultimoError,
    required this.createdAt,
    this.processedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['entidad_nombre'] = Variable<String>(entidadNombre);
    map['entidad_id'] = Variable<String>(entidadId);
    map['operacion'] = Variable<String>(operacion);
    map['payload_json'] = Variable<String>(payloadJson);
    map['estado'] = Variable<String>(estado);
    map['reintentos'] = Variable<int>(reintentos);
    if (!nullToAbsent || ultimoError != null) {
      map['ultimo_error'] = Variable<String>(ultimoError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || processedAt != null) {
      map['processed_at'] = Variable<DateTime>(processedAt);
    }
    return map;
  }

  SyncOutboxCompanion toCompanion(bool nullToAbsent) {
    return SyncOutboxCompanion(
      id: Value(id),
      entidadNombre: Value(entidadNombre),
      entidadId: Value(entidadId),
      operacion: Value(operacion),
      payloadJson: Value(payloadJson),
      estado: Value(estado),
      reintentos: Value(reintentos),
      ultimoError: ultimoError == null && nullToAbsent
          ? const Value.absent()
          : Value(ultimoError),
      createdAt: Value(createdAt),
      processedAt: processedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(processedAt),
    );
  }

  factory SyncOutboxRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncOutboxRow(
      id: serializer.fromJson<String>(json['id']),
      entidadNombre: serializer.fromJson<String>(json['entidadNombre']),
      entidadId: serializer.fromJson<String>(json['entidadId']),
      operacion: serializer.fromJson<String>(json['operacion']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      estado: serializer.fromJson<String>(json['estado']),
      reintentos: serializer.fromJson<int>(json['reintentos']),
      ultimoError: serializer.fromJson<String?>(json['ultimoError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      processedAt: serializer.fromJson<DateTime?>(json['processedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'entidadNombre': serializer.toJson<String>(entidadNombre),
      'entidadId': serializer.toJson<String>(entidadId),
      'operacion': serializer.toJson<String>(operacion),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'estado': serializer.toJson<String>(estado),
      'reintentos': serializer.toJson<int>(reintentos),
      'ultimoError': serializer.toJson<String?>(ultimoError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'processedAt': serializer.toJson<DateTime?>(processedAt),
    };
  }

  SyncOutboxRow copyWith({
    String? id,
    String? entidadNombre,
    String? entidadId,
    String? operacion,
    String? payloadJson,
    String? estado,
    int? reintentos,
    Value<String?> ultimoError = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> processedAt = const Value.absent(),
  }) => SyncOutboxRow(
    id: id ?? this.id,
    entidadNombre: entidadNombre ?? this.entidadNombre,
    entidadId: entidadId ?? this.entidadId,
    operacion: operacion ?? this.operacion,
    payloadJson: payloadJson ?? this.payloadJson,
    estado: estado ?? this.estado,
    reintentos: reintentos ?? this.reintentos,
    ultimoError: ultimoError.present ? ultimoError.value : this.ultimoError,
    createdAt: createdAt ?? this.createdAt,
    processedAt: processedAt.present ? processedAt.value : this.processedAt,
  );
  SyncOutboxRow copyWithCompanion(SyncOutboxCompanion data) {
    return SyncOutboxRow(
      id: data.id.present ? data.id.value : this.id,
      entidadNombre: data.entidadNombre.present
          ? data.entidadNombre.value
          : this.entidadNombre,
      entidadId: data.entidadId.present ? data.entidadId.value : this.entidadId,
      operacion: data.operacion.present ? data.operacion.value : this.operacion,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      estado: data.estado.present ? data.estado.value : this.estado,
      reintentos: data.reintentos.present
          ? data.reintentos.value
          : this.reintentos,
      ultimoError: data.ultimoError.present
          ? data.ultimoError.value
          : this.ultimoError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      processedAt: data.processedAt.present
          ? data.processedAt.value
          : this.processedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxRow(')
          ..write('id: $id, ')
          ..write('entidadNombre: $entidadNombre, ')
          ..write('entidadId: $entidadId, ')
          ..write('operacion: $operacion, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('estado: $estado, ')
          ..write('reintentos: $reintentos, ')
          ..write('ultimoError: $ultimoError, ')
          ..write('createdAt: $createdAt, ')
          ..write('processedAt: $processedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entidadNombre,
    entidadId,
    operacion,
    payloadJson,
    estado,
    reintentos,
    ultimoError,
    createdAt,
    processedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncOutboxRow &&
          other.id == this.id &&
          other.entidadNombre == this.entidadNombre &&
          other.entidadId == this.entidadId &&
          other.operacion == this.operacion &&
          other.payloadJson == this.payloadJson &&
          other.estado == this.estado &&
          other.reintentos == this.reintentos &&
          other.ultimoError == this.ultimoError &&
          other.createdAt == this.createdAt &&
          other.processedAt == this.processedAt);
}

class SyncOutboxCompanion extends UpdateCompanion<SyncOutboxRow> {
  final Value<String> id;
  final Value<String> entidadNombre;
  final Value<String> entidadId;
  final Value<String> operacion;
  final Value<String> payloadJson;
  final Value<String> estado;
  final Value<int> reintentos;
  final Value<String?> ultimoError;
  final Value<DateTime> createdAt;
  final Value<DateTime?> processedAt;
  final Value<int> rowid;
  const SyncOutboxCompanion({
    this.id = const Value.absent(),
    this.entidadNombre = const Value.absent(),
    this.entidadId = const Value.absent(),
    this.operacion = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.estado = const Value.absent(),
    this.reintentos = const Value.absent(),
    this.ultimoError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.processedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncOutboxCompanion.insert({
    required String id,
    required String entidadNombre,
    required String entidadId,
    required String operacion,
    required String payloadJson,
    this.estado = const Value.absent(),
    this.reintentos = const Value.absent(),
    this.ultimoError = const Value.absent(),
    required DateTime createdAt,
    this.processedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       entidadNombre = Value(entidadNombre),
       entidadId = Value(entidadId),
       operacion = Value(operacion),
       payloadJson = Value(payloadJson),
       createdAt = Value(createdAt);
  static Insertable<SyncOutboxRow> custom({
    Expression<String>? id,
    Expression<String>? entidadNombre,
    Expression<String>? entidadId,
    Expression<String>? operacion,
    Expression<String>? payloadJson,
    Expression<String>? estado,
    Expression<int>? reintentos,
    Expression<String>? ultimoError,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? processedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entidadNombre != null) 'entidad_nombre': entidadNombre,
      if (entidadId != null) 'entidad_id': entidadId,
      if (operacion != null) 'operacion': operacion,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (estado != null) 'estado': estado,
      if (reintentos != null) 'reintentos': reintentos,
      if (ultimoError != null) 'ultimo_error': ultimoError,
      if (createdAt != null) 'created_at': createdAt,
      if (processedAt != null) 'processed_at': processedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncOutboxCompanion copyWith({
    Value<String>? id,
    Value<String>? entidadNombre,
    Value<String>? entidadId,
    Value<String>? operacion,
    Value<String>? payloadJson,
    Value<String>? estado,
    Value<int>? reintentos,
    Value<String?>? ultimoError,
    Value<DateTime>? createdAt,
    Value<DateTime?>? processedAt,
    Value<int>? rowid,
  }) {
    return SyncOutboxCompanion(
      id: id ?? this.id,
      entidadNombre: entidadNombre ?? this.entidadNombre,
      entidadId: entidadId ?? this.entidadId,
      operacion: operacion ?? this.operacion,
      payloadJson: payloadJson ?? this.payloadJson,
      estado: estado ?? this.estado,
      reintentos: reintentos ?? this.reintentos,
      ultimoError: ultimoError ?? this.ultimoError,
      createdAt: createdAt ?? this.createdAt,
      processedAt: processedAt ?? this.processedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (entidadNombre.present) {
      map['entidad_nombre'] = Variable<String>(entidadNombre.value);
    }
    if (entidadId.present) {
      map['entidad_id'] = Variable<String>(entidadId.value);
    }
    if (operacion.present) {
      map['operacion'] = Variable<String>(operacion.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (reintentos.present) {
      map['reintentos'] = Variable<int>(reintentos.value);
    }
    if (ultimoError.present) {
      map['ultimo_error'] = Variable<String>(ultimoError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (processedAt.present) {
      map['processed_at'] = Variable<DateTime>(processedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxCompanion(')
          ..write('id: $id, ')
          ..write('entidadNombre: $entidadNombre, ')
          ..write('entidadId: $entidadId, ')
          ..write('operacion: $operacion, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('estado: $estado, ')
          ..write('reintentos: $reintentos, ')
          ..write('ultimoError: $ultimoError, ')
          ..write('createdAt: $createdAt, ')
          ..write('processedAt: $processedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsuariosTable usuarios = $UsuariosTable(this);
  late final $ParametrosFermentacionTable parametrosFermentacion =
      $ParametrosFermentacionTable(this);
  late final $RecipientesTable recipientes = $RecipientesTable(this);
  late final $ProveedoresParcelasTable proveedoresParcelas =
      $ProveedoresParcelasTable(this);
  late final $MuestreosMadurezTable muestreosMadurez = $MuestreosMadurezTable(
    this,
  );
  late final $LotesVinoTable lotesVino = $LotesVinoTable(this);
  late final $RecepcionesUvaTable recepcionesUva = $RecepcionesUvaTable(this);
  late final $PesadasRecepcionTable pesadasRecepcion = $PesadasRecepcionTable(
    this,
  );
  late final $MedicionesFermentacionTable medicionesFermentacion =
      $MedicionesFermentacionTable(this);
  late final $TrasiegosMovimientosTable trasiegosMovimientos =
      $TrasiegosMovimientosTable(this);
  late final $OrdenesEmbotelladoTable ordenesEmbotellado =
      $OrdenesEmbotelladoTable(this);
  late final $InsumosCatalogoTable insumosCatalogo = $InsumosCatalogoTable(
    this,
  );
  late final $LotesInsumoTable lotesInsumo = $LotesInsumoTable(this);
  late final $MovimientosInventarioTable movimientosInventario =
      $MovimientosInventarioTable(this);
  late final $AlertasOperativasTable alertasOperativas =
      $AlertasOperativasTable(this);
  late final $SyncOutboxTable syncOutbox = $SyncOutboxTable(this);
  late final Index ixUsuariosCorreo = Index(
    'ix_usuarios_correo',
    'CREATE INDEX ix_usuarios_correo ON usuarios (correo)',
  );
  late final Index ixUsuariosUpdatedAt = Index(
    'ix_usuarios_updated_at',
    'CREATE INDEX ix_usuarios_updated_at ON usuarios (updated_at)',
  );
  late final Index ixParamFermUpdatedAt = Index(
    'ix_param_ferm_updated_at',
    'CREATE INDEX ix_param_ferm_updated_at ON parametros_fermentacion (updated_at)',
  );
  late final Index ixRecipientesUpdatedAt = Index(
    'ix_recipientes_updated_at',
    'CREATE INDEX ix_recipientes_updated_at ON recipientes (updated_at)',
  );
  late final Index ixProveedoresParcelasUpdatedAt = Index(
    'ix_proveedores_parcelas_updated_at',
    'CREATE INDEX ix_proveedores_parcelas_updated_at ON proveedores_parcelas (updated_at)',
  );
  late final Index ixMuestreosParcelaFecha = Index(
    'ix_muestreos_parcela_fecha',
    'CREATE INDEX ix_muestreos_parcela_fecha ON muestreos_madurez (proveedor_parcela_id, fecha_muestreo)',
  );
  late final Index ixMuestreosMadurezUpdatedAt = Index(
    'ix_muestreos_madurez_updated_at',
    'CREATE INDEX ix_muestreos_madurez_updated_at ON muestreos_madurez (updated_at)',
  );
  late final Index ixLotesVinoEtapa = Index(
    'ix_lotes_vino_etapa',
    'CREATE INDEX ix_lotes_vino_etapa ON lotes_vino (etapa_actual, anio_campana)',
  );
  late final Index ixLotesVinoUpdatedAt = Index(
    'ix_lotes_vino_updated_at',
    'CREATE INDEX ix_lotes_vino_updated_at ON lotes_vino (updated_at)',
  );
  late final Index ixRecepcionesParcelaFecha = Index(
    'ix_recepciones_parcela_fecha',
    'CREATE INDEX ix_recepciones_parcela_fecha ON recepciones_uva (proveedor_parcela_id, fecha_recepcion)',
  );
  late final Index ixRecepcionesLoteVino = Index(
    'ix_recepciones_lote_vino',
    'CREATE INDEX ix_recepciones_lote_vino ON recepciones_uva (lote_vino_id)',
  );
  late final Index ixRecepcionesUvaUpdatedAt = Index(
    'ix_recepciones_uva_updated_at',
    'CREATE INDEX ix_recepciones_uva_updated_at ON recepciones_uva (updated_at)',
  );
  late final Index ixPesadasRecepcionId = Index(
    'ix_pesadas_recepcion_id',
    'CREATE INDEX ix_pesadas_recepcion_id ON pesadas_recepcion (recepcion_uva_id, numero_pesada)',
  );
  late final Index ixPesadasRecepcionUpdatedAt = Index(
    'ix_pesadas_recepcion_updated_at',
    'CREATE INDEX ix_pesadas_recepcion_updated_at ON pesadas_recepcion (updated_at)',
  );
  late final Index ixMedicionesLoteFecha = Index(
    'ix_mediciones_lote_fecha',
    'CREATE INDEX ix_mediciones_lote_fecha ON mediciones_fermentacion (lote_vino_id, fecha_medicion)',
  );
  late final Index ixMedFermUpdatedAt = Index(
    'ix_med_ferm_updated_at',
    'CREATE INDEX ix_med_ferm_updated_at ON mediciones_fermentacion (updated_at)',
  );
  late final Index ixTrasiegosOrigenFecha = Index(
    'ix_trasiegos_origen_fecha',
    'CREATE INDEX ix_trasiegos_origen_fecha ON trasiegos_movimientos (lote_vino_origen_id, fecha_movimiento)',
  );
  late final Index ixTrasiegosDestinoFecha = Index(
    'ix_trasiegos_destino_fecha',
    'CREATE INDEX ix_trasiegos_destino_fecha ON trasiegos_movimientos (lote_vino_destino_id, fecha_movimiento)',
  );
  late final Index ixTrasiegosUpdatedAt = Index(
    'ix_trasiegos_updated_at',
    'CREATE INDEX ix_trasiegos_updated_at ON trasiegos_movimientos (updated_at)',
  );
  late final Index ixOrdenesEmbotelladoLote = Index(
    'ix_ordenes_embotellado_lote',
    'CREATE INDEX ix_ordenes_embotellado_lote ON ordenes_embotellado (lote_vino_id, fecha_embotellado)',
  );
  late final Index ixEmbotelladoUpdatedAt = Index(
    'ix_embotellado_updated_at',
    'CREATE INDEX ix_embotellado_updated_at ON ordenes_embotellado (updated_at)',
  );
  late final Index ixInsumosCatalogoUpdatedAt = Index(
    'ix_insumos_catalogo_updated_at',
    'CREATE INDEX ix_insumos_catalogo_updated_at ON insumos_catalogo (updated_at)',
  );
  late final Index ixLotesInsumoFefo = Index(
    'ix_lotes_insumo_fefo',
    'CREATE INDEX ix_lotes_insumo_fefo ON lotes_insumo (insumo_catalogo_id, fecha_vencimiento)',
  );
  late final Index ixLotesInsumoUpdatedAt = Index(
    'ix_lotes_insumo_updated_at',
    'CREATE INDEX ix_lotes_insumo_updated_at ON lotes_insumo (updated_at)',
  );
  late final Index ixMovInvLoteInsumoFecha = Index(
    'ix_mov_inv_lote_insumo_fecha',
    'CREATE INDEX ix_mov_inv_lote_insumo_fecha ON movimientos_inventario (lote_insumo_id, fecha_movimiento)',
  );
  late final Index ixMovInvLoteVino = Index(
    'ix_mov_inv_lote_vino',
    'CREATE INDEX ix_mov_inv_lote_vino ON movimientos_inventario (lote_vino_id)',
  );
  late final Index ixMovInvOrdenEmbotellado = Index(
    'ix_mov_inv_orden_embotellado',
    'CREATE INDEX ix_mov_inv_orden_embotellado ON movimientos_inventario (orden_embotellado_id)',
  );
  late final Index ixMovInvPendienteConciliacion = Index(
    'ix_mov_inv_pendiente_conciliacion',
    'CREATE INDEX ix_mov_inv_pendiente_conciliacion ON movimientos_inventario (pendiente_conciliacion, fecha_movimiento)',
  );
  late final Index ixMovInvUpdatedAt = Index(
    'ix_mov_inv_updated_at',
    'CREATE INDEX ix_mov_inv_updated_at ON movimientos_inventario (updated_at)',
  );
  late final Index ixAlertasPendientes = Index(
    'ix_alertas_pendientes',
    'CREATE INDEX ix_alertas_pendientes ON alertas_operativas (atendida, severidad, fecha_generacion)',
  );
  late final Index ixAlertasUpdatedAt = Index(
    'ix_alertas_updated_at',
    'CREATE INDEX ix_alertas_updated_at ON alertas_operativas (updated_at)',
  );
  late final Index ixSyncOutboxEstadoFecha = Index(
    'ix_sync_outbox_estado_fecha',
    'CREATE INDEX ix_sync_outbox_estado_fecha ON sync_outbox (estado, created_at)',
  );
  late final Index ixSyncOutboxEntidad = Index(
    'ix_sync_outbox_entidad',
    'CREATE INDEX ix_sync_outbox_entidad ON sync_outbox (entidad_nombre, entidad_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    usuarios,
    parametrosFermentacion,
    recipientes,
    proveedoresParcelas,
    muestreosMadurez,
    lotesVino,
    recepcionesUva,
    pesadasRecepcion,
    medicionesFermentacion,
    trasiegosMovimientos,
    ordenesEmbotellado,
    insumosCatalogo,
    lotesInsumo,
    movimientosInventario,
    alertasOperativas,
    syncOutbox,
    ixUsuariosCorreo,
    ixUsuariosUpdatedAt,
    ixParamFermUpdatedAt,
    ixRecipientesUpdatedAt,
    ixProveedoresParcelasUpdatedAt,
    ixMuestreosParcelaFecha,
    ixMuestreosMadurezUpdatedAt,
    ixLotesVinoEtapa,
    ixLotesVinoUpdatedAt,
    ixRecepcionesParcelaFecha,
    ixRecepcionesLoteVino,
    ixRecepcionesUvaUpdatedAt,
    ixPesadasRecepcionId,
    ixPesadasRecepcionUpdatedAt,
    ixMedicionesLoteFecha,
    ixMedFermUpdatedAt,
    ixTrasiegosOrigenFecha,
    ixTrasiegosDestinoFecha,
    ixTrasiegosUpdatedAt,
    ixOrdenesEmbotelladoLote,
    ixEmbotelladoUpdatedAt,
    ixInsumosCatalogoUpdatedAt,
    ixLotesInsumoFefo,
    ixLotesInsumoUpdatedAt,
    ixMovInvLoteInsumoFecha,
    ixMovInvLoteVino,
    ixMovInvOrdenEmbotellado,
    ixMovInvPendienteConciliacion,
    ixMovInvUpdatedAt,
    ixAlertasPendientes,
    ixAlertasUpdatedAt,
    ixSyncOutboxEstadoFecha,
    ixSyncOutboxEntidad,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'recepciones_uva',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('pesadas_recepcion', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$UsuariosTableCreateCompanionBuilder = UsuariosCompanion Function({
  required String id,
  Value<String> syncStatus,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<bool> isDeleted,
  required String nombre,
  required String apellido,
  required String correo,
  Value<String?> passwordHash,
  required String rol,
  Value<String> estado,
  Value<bool> requiereCambioPassword,
  Value<DateTime?> passwordUpdatedAt,
  Value<int> rowid,
});
typedef $$UsuariosTableUpdateCompanionBuilder = UsuariosCompanion Function({
  Value<String> id,
  Value<String> syncStatus,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<bool> isDeleted,
  Value<String> nombre,
  Value<String> apellido,
  Value<String> correo,
  Value<String?> passwordHash,
  Value<String> rol,
  Value<String> estado,
  Value<bool> requiereCambioPassword,
  Value<DateTime?> passwordUpdatedAt,
  Value<int> rowid,
});

final class $$UsuariosTableReferences
    extends BaseReferences<_$AppDatabase, $UsuariosTable, UsuarioRow> {
  $$UsuariosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MuestreosMadurezTable, List<MuestreoMadurezRow>>
  _muestreosMadurezRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.muestreosMadurez,
    aliasName: 'usuarios__id__muestreos_madurez__usuario_id',
  );

  $$MuestreosMadurezTableProcessedTableManager get muestreosMadurezRefs {
    final manager = $$MuestreosMadurezTableTableManager(
      $_db,
      $_db.muestreosMadurez,
    ).filter((f) => f.usuarioId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _muestreosMadurezRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RecepcionesUvaTable, List<RecepcionUvaRow>>
  _recepcionesUvaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.recepcionesUva,
    aliasName: 'usuarios__id__recepciones_uva__usuario_id',
  );

  $$RecepcionesUvaTableProcessedTableManager get recepcionesUvaRefs {
    final manager = $$RecepcionesUvaTableTableManager(
      $_db,
      $_db.recepcionesUva,
    ).filter((f) => f.usuarioId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_recepcionesUvaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MedicionesFermentacionTable,
    List<MedicionFermentacionRow>
  >
  _medicionesFermentacionRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.medicionesFermentacion,
        aliasName: 'usuarios__id__mediciones_fermentacion__usuario_id',
      );

  $$MedicionesFermentacionTableProcessedTableManager
  get medicionesFermentacionRefs {
    final manager = $$MedicionesFermentacionTableTableManager(
      $_db,
      $_db.medicionesFermentacion,
    ).filter((f) => f.usuarioId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _medicionesFermentacionRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $TrasiegosMovimientosTable,
    List<TrasiegoMovimientoRow>
  >
  _trasiegosMovimientosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.trasiegosMovimientos,
        aliasName: 'usuarios__id__trasiegos_movimientos__usuario_id',
      );

  $$TrasiegosMovimientosTableProcessedTableManager
  get trasiegosMovimientosRefs {
    final manager = $$TrasiegosMovimientosTableTableManager(
      $_db,
      $_db.trasiegosMovimientos,
    ).filter((f) => f.usuarioId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _trasiegosMovimientosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $OrdenesEmbotelladoTable,
    List<OrdenEmbotelladoRow>
  >
  _ordenesEmbotelladoRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.ordenesEmbotellado,
        aliasName: 'usuarios__id__ordenes_embotellado__usuario_id',
      );

  $$OrdenesEmbotelladoTableProcessedTableManager get ordenesEmbotelladoRefs {
    final manager = $$OrdenesEmbotelladoTableTableManager(
      $_db,
      $_db.ordenesEmbotellado,
    ).filter((f) => f.usuarioId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _ordenesEmbotelladoRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MovimientosInventarioTable,
    List<MovimientoInventarioRow>
  >
  _movimientosInventarioRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.movimientosInventario,
        aliasName: 'usuarios__id__movimientos_inventario__usuario_id',
      );

  $$MovimientosInventarioTableProcessedTableManager
  get movimientosInventarioRefs {
    final manager = $$MovimientosInventarioTableTableManager(
      $_db,
      $_db.movimientosInventario,
    ).filter((f) => f.usuarioId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _movimientosInventarioRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UsuariosTableFilterComposer
    extends Composer<_$AppDatabase, $UsuariosTable> {
  $$UsuariosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get apellido => $composableBuilder(
    column: $table.apellido,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get correo => $composableBuilder(
    column: $table.correo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rol => $composableBuilder(
    column: $table.rol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get requiereCambioPassword => $composableBuilder(
    column: $table.requiereCambioPassword,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get passwordUpdatedAt => $composableBuilder(
    column: $table.passwordUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> muestreosMadurezRefs(
    Expression<bool> Function($$MuestreosMadurezTableFilterComposer f) f,
  ) {
    final $$MuestreosMadurezTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.muestreosMadurez,
      getReferencedColumn: (t) => t.usuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MuestreosMadurezTableFilterComposer(
            $db: $db,
            $table: $db.muestreosMadurez,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recepcionesUvaRefs(
    Expression<bool> Function($$RecepcionesUvaTableFilterComposer f) f,
  ) {
    final $$RecepcionesUvaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recepcionesUva,
      getReferencedColumn: (t) => t.usuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecepcionesUvaTableFilterComposer(
            $db: $db,
            $table: $db.recepcionesUva,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> medicionesFermentacionRefs(
    Expression<bool> Function($$MedicionesFermentacionTableFilterComposer f) f,
  ) {
    final $$MedicionesFermentacionTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicionesFermentacion,
          getReferencedColumn: (t) => t.usuarioId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicionesFermentacionTableFilterComposer(
                $db: $db,
                $table: $db.medicionesFermentacion,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> trasiegosMovimientosRefs(
    Expression<bool> Function($$TrasiegosMovimientosTableFilterComposer f) f,
  ) {
    final $$TrasiegosMovimientosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trasiegosMovimientos,
      getReferencedColumn: (t) => t.usuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrasiegosMovimientosTableFilterComposer(
            $db: $db,
            $table: $db.trasiegosMovimientos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> ordenesEmbotelladoRefs(
    Expression<bool> Function($$OrdenesEmbotelladoTableFilterComposer f) f,
  ) {
    final $$OrdenesEmbotelladoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ordenesEmbotellado,
      getReferencedColumn: (t) => t.usuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesEmbotelladoTableFilterComposer(
            $db: $db,
            $table: $db.ordenesEmbotellado,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> movimientosInventarioRefs(
    Expression<bool> Function($$MovimientosInventarioTableFilterComposer f) f,
  ) {
    final $$MovimientosInventarioTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.movimientosInventario,
          getReferencedColumn: (t) => t.usuarioId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MovimientosInventarioTableFilterComposer(
                $db: $db,
                $table: $db.movimientosInventario,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$UsuariosTableOrderingComposer
    extends Composer<_$AppDatabase, $UsuariosTable> {
  $$UsuariosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get apellido => $composableBuilder(
    column: $table.apellido,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get correo => $composableBuilder(
    column: $table.correo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rol => $composableBuilder(
    column: $table.rol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get requiereCambioPassword => $composableBuilder(
    column: $table.requiereCambioPassword,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get passwordUpdatedAt => $composableBuilder(
    column: $table.passwordUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsuariosTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsuariosTable> {
  $$UsuariosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get apellido =>
      $composableBuilder(column: $table.apellido, builder: (column) => column);

  GeneratedColumn<String> get correo =>
      $composableBuilder(column: $table.correo, builder: (column) => column);

  GeneratedColumn<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rol =>
      $composableBuilder(column: $table.rol, builder: (column) => column);

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<bool> get requiereCambioPassword => $composableBuilder(
    column: $table.requiereCambioPassword,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get passwordUpdatedAt => $composableBuilder(
    column: $table.passwordUpdatedAt,
    builder: (column) => column,
  );

  Expression<T> muestreosMadurezRefs<T extends Object>(
    Expression<T> Function($$MuestreosMadurezTableAnnotationComposer a) f,
  ) {
    final $$MuestreosMadurezTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.muestreosMadurez,
      getReferencedColumn: (t) => t.usuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MuestreosMadurezTableAnnotationComposer(
            $db: $db,
            $table: $db.muestreosMadurez,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> recepcionesUvaRefs<T extends Object>(
    Expression<T> Function($$RecepcionesUvaTableAnnotationComposer a) f,
  ) {
    final $$RecepcionesUvaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recepcionesUva,
      getReferencedColumn: (t) => t.usuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecepcionesUvaTableAnnotationComposer(
            $db: $db,
            $table: $db.recepcionesUva,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> medicionesFermentacionRefs<T extends Object>(
    Expression<T> Function($$MedicionesFermentacionTableAnnotationComposer a) f,
  ) {
    final $$MedicionesFermentacionTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicionesFermentacion,
          getReferencedColumn: (t) => t.usuarioId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicionesFermentacionTableAnnotationComposer(
                $db: $db,
                $table: $db.medicionesFermentacion,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> trasiegosMovimientosRefs<T extends Object>(
    Expression<T> Function($$TrasiegosMovimientosTableAnnotationComposer a) f,
  ) {
    final $$TrasiegosMovimientosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.trasiegosMovimientos,
          getReferencedColumn: (t) => t.usuarioId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TrasiegosMovimientosTableAnnotationComposer(
                $db: $db,
                $table: $db.trasiegosMovimientos,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> ordenesEmbotelladoRefs<T extends Object>(
    Expression<T> Function($$OrdenesEmbotelladoTableAnnotationComposer a) f,
  ) {
    final $$OrdenesEmbotelladoTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.ordenesEmbotellado,
          getReferencedColumn: (t) => t.usuarioId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$OrdenesEmbotelladoTableAnnotationComposer(
                $db: $db,
                $table: $db.ordenesEmbotellado,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> movimientosInventarioRefs<T extends Object>(
    Expression<T> Function($$MovimientosInventarioTableAnnotationComposer a) f,
  ) {
    final $$MovimientosInventarioTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.movimientosInventario,
          getReferencedColumn: (t) => t.usuarioId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MovimientosInventarioTableAnnotationComposer(
                $db: $db,
                $table: $db.movimientosInventario,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$UsuariosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsuariosTable,
          UsuarioRow,
          $$UsuariosTableFilterComposer,
          $$UsuariosTableOrderingComposer,
          $$UsuariosTableAnnotationComposer,
          $$UsuariosTableCreateCompanionBuilder,
          $$UsuariosTableUpdateCompanionBuilder,
          (UsuarioRow, $$UsuariosTableReferences),
          UsuarioRow,
          PrefetchHooks Function({
            bool muestreosMadurezRefs,
            bool recepcionesUvaRefs,
            bool medicionesFermentacionRefs,
            bool trasiegosMovimientosRefs,
            bool ordenesEmbotelladoRefs,
            bool movimientosInventarioRefs,
          })
        > {
  $$UsuariosTableTableManager(_$AppDatabase db, $UsuariosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsuariosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsuariosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsuariosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> apellido = const Value.absent(),
                Value<String> correo = const Value.absent(),
                Value<String?> passwordHash = const Value.absent(),
                Value<String> rol = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<bool> requiereCambioPassword = const Value.absent(),
                Value<DateTime?> passwordUpdatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsuariosCompanion(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                nombre: nombre,
                apellido: apellido,
                correo: correo,
                passwordHash: passwordHash,
                rol: rol,
                estado: estado,
                requiereCambioPassword: requiereCambioPassword,
                passwordUpdatedAt: passwordUpdatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> syncStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isDeleted = const Value.absent(),
                required String nombre,
                required String apellido,
                required String correo,
                Value<String?> passwordHash = const Value.absent(),
                required String rol,
                Value<String> estado = const Value.absent(),
                Value<bool> requiereCambioPassword = const Value.absent(),
                Value<DateTime?> passwordUpdatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsuariosCompanion.insert(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                nombre: nombre,
                apellido: apellido,
                correo: correo,
                passwordHash: passwordHash,
                rol: rol,
                estado: estado,
                requiereCambioPassword: requiereCambioPassword,
                passwordUpdatedAt: passwordUpdatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UsuariosTable, UsuarioRow>(table),
                  $$UsuariosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                muestreosMadurezRefs = false,
                recepcionesUvaRefs = false,
                medicionesFermentacionRefs = false,
                trasiegosMovimientosRefs = false,
                ordenesEmbotelladoRefs = false,
                movimientosInventarioRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (muestreosMadurezRefs) db.muestreosMadurez,
                    if (recepcionesUvaRefs) db.recepcionesUva,
                    if (medicionesFermentacionRefs) db.medicionesFermentacion,
                    if (trasiegosMovimientosRefs) db.trasiegosMovimientos,
                    if (ordenesEmbotelladoRefs) db.ordenesEmbotellado,
                    if (movimientosInventarioRefs) db.movimientosInventario,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (muestreosMadurezRefs)
                        await $_getPrefetchedDataByColumns<
                          UsuarioRow,
                          $UsuariosTable,
                          MuestreoMadurezRow,
                          $MuestreosMadurezTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsuariosTableReferences
                              ._muestreosMadurezRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsuariosTableReferences(
                                db,
                                table,
                                p0,
                              ).muestreosMadurezRefs,
                          currentColumn: 'id',
                          referencedColumn: 'usuario_id',
                          typedResults: items,
                        ),
                      if (recepcionesUvaRefs)
                        await $_getPrefetchedDataByColumns<
                          UsuarioRow,
                          $UsuariosTable,
                          RecepcionUvaRow,
                          $RecepcionesUvaTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsuariosTableReferences
                              ._recepcionesUvaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsuariosTableReferences(
                                db,
                                table,
                                p0,
                              ).recepcionesUvaRefs,
                          currentColumn: 'id',
                          referencedColumn: 'usuario_id',
                          typedResults: items,
                        ),
                      if (medicionesFermentacionRefs)
                        await $_getPrefetchedDataByColumns<
                          UsuarioRow,
                          $UsuariosTable,
                          MedicionFermentacionRow,
                          $MedicionesFermentacionTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsuariosTableReferences
                              ._medicionesFermentacionRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsuariosTableReferences(
                                db,
                                table,
                                p0,
                              ).medicionesFermentacionRefs,
                          currentColumn: 'id',
                          referencedColumn: 'usuario_id',
                          typedResults: items,
                        ),
                      if (trasiegosMovimientosRefs)
                        await $_getPrefetchedDataByColumns<
                          UsuarioRow,
                          $UsuariosTable,
                          TrasiegoMovimientoRow,
                          $TrasiegosMovimientosTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsuariosTableReferences
                              ._trasiegosMovimientosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsuariosTableReferences(
                                db,
                                table,
                                p0,
                              ).trasiegosMovimientosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'usuario_id',
                          typedResults: items,
                        ),
                      if (ordenesEmbotelladoRefs)
                        await $_getPrefetchedDataByColumns<
                          UsuarioRow,
                          $UsuariosTable,
                          OrdenEmbotelladoRow,
                          $OrdenesEmbotelladoTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsuariosTableReferences
                              ._ordenesEmbotelladoRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsuariosTableReferences(
                                db,
                                table,
                                p0,
                              ).ordenesEmbotelladoRefs,
                          currentColumn: 'id',
                          referencedColumn: 'usuario_id',
                          typedResults: items,
                        ),
                      if (movimientosInventarioRefs)
                        await $_getPrefetchedDataByColumns<
                          UsuarioRow,
                          $UsuariosTable,
                          MovimientoInventarioRow,
                          $MovimientosInventarioTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsuariosTableReferences
                              ._movimientosInventarioRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsuariosTableReferences(
                                db,
                                table,
                                p0,
                              ).movimientosInventarioRefs,
                          currentColumn: 'id',
                          referencedColumn: 'usuario_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$UsuariosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsuariosTable,
      UsuarioRow,
      $$UsuariosTableFilterComposer,
      $$UsuariosTableOrderingComposer,
      $$UsuariosTableAnnotationComposer,
      $$UsuariosTableCreateCompanionBuilder,
      $$UsuariosTableUpdateCompanionBuilder,
      (UsuarioRow, $$UsuariosTableReferences),
      UsuarioRow,
      PrefetchHooks Function({
        bool muestreosMadurezRefs,
        bool recepcionesUvaRefs,
        bool medicionesFermentacionRefs,
        bool trasiegosMovimientosRefs,
        bool ordenesEmbotelladoRefs,
        bool movimientosInventarioRefs,
      })
    >;
typedef $$ParametrosFermentacionTableCreateCompanionBuilder =
    ParametrosFermentacionCompanion Function({
      required String id,
      Value<String> syncStatus,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isDeleted,
      required String nombrePerfil,
      required String estiloVino,
      required double tempMinC,
      required double tempMaxC,
      required double deltaDensidadMinDiaria,
      required int frecuenciaMedicionHoras,
      Value<int> rowid,
    });
typedef $$ParametrosFermentacionTableUpdateCompanionBuilder =
    ParametrosFermentacionCompanion Function({
      Value<String> id,
      Value<String> syncStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> nombrePerfil,
      Value<String> estiloVino,
      Value<double> tempMinC,
      Value<double> tempMaxC,
      Value<double> deltaDensidadMinDiaria,
      Value<int> frecuenciaMedicionHoras,
      Value<int> rowid,
    });

final class $$ParametrosFermentacionTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ParametrosFermentacionTable,
          ParametroFermentacionRow
        > {
  $$ParametrosFermentacionTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$LotesVinoTable, List<LoteVinoRow>>
  _lotesVinoRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.lotesVino,
    aliasName:
        'parametros_fermentacion__id__lotes_vino__parametro_fermentacion_id',
  );

  $$LotesVinoTableProcessedTableManager get lotesVinoRefs {
    final manager = $$LotesVinoTableTableManager($_db, $_db.lotesVino).filter(
      (f) =>
          f.parametroFermentacionId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_lotesVinoRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ParametrosFermentacionTableFilterComposer
    extends Composer<_$AppDatabase, $ParametrosFermentacionTable> {
  $$ParametrosFermentacionTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombrePerfil => $composableBuilder(
    column: $table.nombrePerfil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estiloVino => $composableBuilder(
    column: $table.estiloVino,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tempMinC => $composableBuilder(
    column: $table.tempMinC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tempMaxC => $composableBuilder(
    column: $table.tempMaxC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get deltaDensidadMinDiaria => $composableBuilder(
    column: $table.deltaDensidadMinDiaria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get frecuenciaMedicionHoras => $composableBuilder(
    column: $table.frecuenciaMedicionHoras,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> lotesVinoRefs(
    Expression<bool> Function($$LotesVinoTableFilterComposer f) f,
  ) {
    final $$LotesVinoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.parametroFermentacionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableFilterComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ParametrosFermentacionTableOrderingComposer
    extends Composer<_$AppDatabase, $ParametrosFermentacionTable> {
  $$ParametrosFermentacionTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombrePerfil => $composableBuilder(
    column: $table.nombrePerfil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estiloVino => $composableBuilder(
    column: $table.estiloVino,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tempMinC => $composableBuilder(
    column: $table.tempMinC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tempMaxC => $composableBuilder(
    column: $table.tempMaxC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get deltaDensidadMinDiaria => $composableBuilder(
    column: $table.deltaDensidadMinDiaria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get frecuenciaMedicionHoras => $composableBuilder(
    column: $table.frecuenciaMedicionHoras,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ParametrosFermentacionTableAnnotationComposer
    extends Composer<_$AppDatabase, $ParametrosFermentacionTable> {
  $$ParametrosFermentacionTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get nombrePerfil => $composableBuilder(
    column: $table.nombrePerfil,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estiloVino => $composableBuilder(
    column: $table.estiloVino,
    builder: (column) => column,
  );

  GeneratedColumn<double> get tempMinC =>
      $composableBuilder(column: $table.tempMinC, builder: (column) => column);

  GeneratedColumn<double> get tempMaxC =>
      $composableBuilder(column: $table.tempMaxC, builder: (column) => column);

  GeneratedColumn<double> get deltaDensidadMinDiaria => $composableBuilder(
    column: $table.deltaDensidadMinDiaria,
    builder: (column) => column,
  );

  GeneratedColumn<int> get frecuenciaMedicionHoras => $composableBuilder(
    column: $table.frecuenciaMedicionHoras,
    builder: (column) => column,
  );

  Expression<T> lotesVinoRefs<T extends Object>(
    Expression<T> Function($$LotesVinoTableAnnotationComposer a) f,
  ) {
    final $$LotesVinoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.parametroFermentacionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableAnnotationComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ParametrosFermentacionTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ParametrosFermentacionTable,
          ParametroFermentacionRow,
          $$ParametrosFermentacionTableFilterComposer,
          $$ParametrosFermentacionTableOrderingComposer,
          $$ParametrosFermentacionTableAnnotationComposer,
          $$ParametrosFermentacionTableCreateCompanionBuilder,
          $$ParametrosFermentacionTableUpdateCompanionBuilder,
          (ParametroFermentacionRow, $$ParametrosFermentacionTableReferences),
          ParametroFermentacionRow,
          PrefetchHooks Function({bool lotesVinoRefs})
        > {
  $$ParametrosFermentacionTableTableManager(
    _$AppDatabase db,
    $ParametrosFermentacionTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ParametrosFermentacionTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ParametrosFermentacionTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ParametrosFermentacionTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> nombrePerfil = const Value.absent(),
                Value<String> estiloVino = const Value.absent(),
                Value<double> tempMinC = const Value.absent(),
                Value<double> tempMaxC = const Value.absent(),
                Value<double> deltaDensidadMinDiaria = const Value.absent(),
                Value<int> frecuenciaMedicionHoras = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ParametrosFermentacionCompanion(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                nombrePerfil: nombrePerfil,
                estiloVino: estiloVino,
                tempMinC: tempMinC,
                tempMaxC: tempMaxC,
                deltaDensidadMinDiaria: deltaDensidadMinDiaria,
                frecuenciaMedicionHoras: frecuenciaMedicionHoras,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> syncStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isDeleted = const Value.absent(),
                required String nombrePerfil,
                required String estiloVino,
                required double tempMinC,
                required double tempMaxC,
                required double deltaDensidadMinDiaria,
                required int frecuenciaMedicionHoras,
                Value<int> rowid = const Value.absent(),
              }) => ParametrosFermentacionCompanion.insert(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                nombrePerfil: nombrePerfil,
                estiloVino: estiloVino,
                tempMinC: tempMinC,
                tempMaxC: tempMaxC,
                deltaDensidadMinDiaria: deltaDensidadMinDiaria,
                frecuenciaMedicionHoras: frecuenciaMedicionHoras,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ParametrosFermentacionTable,
                    ParametroFermentacionRow
                  >(table),
                  $$ParametrosFermentacionTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({lotesVinoRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (lotesVinoRefs) db.lotesVino],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (lotesVinoRefs)
                    await $_getPrefetchedDataByColumns<
                      ParametroFermentacionRow,
                      $ParametrosFermentacionTable,
                      LoteVinoRow,
                      $LotesVinoTable
                    >(
                      currentTable: table,
                      referencedTable: $$ParametrosFermentacionTableReferences
                          ._lotesVinoRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ParametrosFermentacionTableReferences(
                            db,
                            table,
                            p0,
                          ).lotesVinoRefs,
                      currentColumn: 'id',
                      referencedColumn: 'parametro_fermentacion_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ParametrosFermentacionTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ParametrosFermentacionTable,
      ParametroFermentacionRow,
      $$ParametrosFermentacionTableFilterComposer,
      $$ParametrosFermentacionTableOrderingComposer,
      $$ParametrosFermentacionTableAnnotationComposer,
      $$ParametrosFermentacionTableCreateCompanionBuilder,
      $$ParametrosFermentacionTableUpdateCompanionBuilder,
      (ParametroFermentacionRow, $$ParametrosFermentacionTableReferences),
      ParametroFermentacionRow,
      PrefetchHooks Function({bool lotesVinoRefs})
    >;
typedef $$RecipientesTableCreateCompanionBuilder =
    RecipientesCompanion Function({
      required String id,
      Value<String> syncStatus,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isDeleted,
      required String codigoRecipiente,
      required String tipo,
      required String materialRoble,
      Value<int> cantidadUnidades,
      required double capacidadLitros,
      Value<double> volumenOcupadoLitros,
      Value<String> estado,
      Value<int> rowid,
    });
typedef $$RecipientesTableUpdateCompanionBuilder =
    RecipientesCompanion Function({
      Value<String> id,
      Value<String> syncStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> codigoRecipiente,
      Value<String> tipo,
      Value<String> materialRoble,
      Value<int> cantidadUnidades,
      Value<double> capacidadLitros,
      Value<double> volumenOcupadoLitros,
      Value<String> estado,
      Value<int> rowid,
    });

final class $$RecipientesTableReferences
    extends BaseReferences<_$AppDatabase, $RecipientesTable, RecipienteRow> {
  $$RecipientesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LotesVinoTable, List<LoteVinoRow>>
  _lotesVinoRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.lotesVino,
    aliasName: 'recipientes__id__lotes_vino__recipiente_actual_id',
  );

  $$LotesVinoTableProcessedTableManager get lotesVinoRefs {
    final manager = $$LotesVinoTableTableManager($_db, $_db.lotesVino).filter(
      (f) => f.recipienteActualId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_lotesVinoRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RecipientesTableFilterComposer
    extends Composer<_$AppDatabase, $RecipientesTable> {
  $$RecipientesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codigoRecipiente => $composableBuilder(
    column: $table.codigoRecipiente,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get materialRoble => $composableBuilder(
    column: $table.materialRoble,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cantidadUnidades => $composableBuilder(
    column: $table.cantidadUnidades,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get capacidadLitros => $composableBuilder(
    column: $table.capacidadLitros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volumenOcupadoLitros => $composableBuilder(
    column: $table.volumenOcupadoLitros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> lotesVinoRefs(
    Expression<bool> Function($$LotesVinoTableFilterComposer f) f,
  ) {
    final $$LotesVinoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.recipienteActualId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableFilterComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RecipientesTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipientesTable> {
  $$RecipientesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigoRecipiente => $composableBuilder(
    column: $table.codigoRecipiente,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get materialRoble => $composableBuilder(
    column: $table.materialRoble,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cantidadUnidades => $composableBuilder(
    column: $table.cantidadUnidades,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get capacidadLitros => $composableBuilder(
    column: $table.capacidadLitros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volumenOcupadoLitros => $composableBuilder(
    column: $table.volumenOcupadoLitros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecipientesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipientesTable> {
  $$RecipientesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get codigoRecipiente => $composableBuilder(
    column: $table.codigoRecipiente,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get materialRoble => $composableBuilder(
    column: $table.materialRoble,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cantidadUnidades => $composableBuilder(
    column: $table.cantidadUnidades,
    builder: (column) => column,
  );

  GeneratedColumn<double> get capacidadLitros => $composableBuilder(
    column: $table.capacidadLitros,
    builder: (column) => column,
  );

  GeneratedColumn<double> get volumenOcupadoLitros => $composableBuilder(
    column: $table.volumenOcupadoLitros,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  Expression<T> lotesVinoRefs<T extends Object>(
    Expression<T> Function($$LotesVinoTableAnnotationComposer a) f,
  ) {
    final $$LotesVinoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.recipienteActualId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableAnnotationComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RecipientesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipientesTable,
          RecipienteRow,
          $$RecipientesTableFilterComposer,
          $$RecipientesTableOrderingComposer,
          $$RecipientesTableAnnotationComposer,
          $$RecipientesTableCreateCompanionBuilder,
          $$RecipientesTableUpdateCompanionBuilder,
          (RecipienteRow, $$RecipientesTableReferences),
          RecipienteRow,
          PrefetchHooks Function({bool lotesVinoRefs})
        > {
  $$RecipientesTableTableManager(_$AppDatabase db, $RecipientesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipientesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipientesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipientesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> codigoRecipiente = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<String> materialRoble = const Value.absent(),
                Value<int> cantidadUnidades = const Value.absent(),
                Value<double> capacidadLitros = const Value.absent(),
                Value<double> volumenOcupadoLitros = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipientesCompanion(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                codigoRecipiente: codigoRecipiente,
                tipo: tipo,
                materialRoble: materialRoble,
                cantidadUnidades: cantidadUnidades,
                capacidadLitros: capacidadLitros,
                volumenOcupadoLitros: volumenOcupadoLitros,
                estado: estado,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> syncStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isDeleted = const Value.absent(),
                required String codigoRecipiente,
                required String tipo,
                required String materialRoble,
                Value<int> cantidadUnidades = const Value.absent(),
                required double capacidadLitros,
                Value<double> volumenOcupadoLitros = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipientesCompanion.insert(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                codigoRecipiente: codigoRecipiente,
                tipo: tipo,
                materialRoble: materialRoble,
                cantidadUnidades: cantidadUnidades,
                capacidadLitros: capacidadLitros,
                volumenOcupadoLitros: volumenOcupadoLitros,
                estado: estado,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecipientesTable, RecipienteRow>(table),
                  $$RecipientesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({lotesVinoRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (lotesVinoRefs) db.lotesVino],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (lotesVinoRefs)
                    await $_getPrefetchedDataByColumns<
                      RecipienteRow,
                      $RecipientesTable,
                      LoteVinoRow,
                      $LotesVinoTable
                    >(
                      currentTable: table,
                      referencedTable: $$RecipientesTableReferences
                          ._lotesVinoRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$RecipientesTableReferences(
                            db,
                            table,
                            p0,
                          ).lotesVinoRefs,
                      currentColumn: 'id',
                      referencedColumn: 'recipiente_actual_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RecipientesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipientesTable,
      RecipienteRow,
      $$RecipientesTableFilterComposer,
      $$RecipientesTableOrderingComposer,
      $$RecipientesTableAnnotationComposer,
      $$RecipientesTableCreateCompanionBuilder,
      $$RecipientesTableUpdateCompanionBuilder,
      (RecipienteRow, $$RecipientesTableReferences),
      RecipienteRow,
      PrefetchHooks Function({bool lotesVinoRefs})
    >;
typedef $$ProveedoresParcelasTableCreateCompanionBuilder =
    ProveedoresParcelasCompanion Function({
      required String id,
      Value<String> syncStatus,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isDeleted,
      required String nombreProveedor,
      required String codigoParcela,
      required String ubicacionVinedo,
      required String variedadPrincipal,
      Value<int> rowid,
    });
typedef $$ProveedoresParcelasTableUpdateCompanionBuilder =
    ProveedoresParcelasCompanion Function({
      Value<String> id,
      Value<String> syncStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> nombreProveedor,
      Value<String> codigoParcela,
      Value<String> ubicacionVinedo,
      Value<String> variedadPrincipal,
      Value<int> rowid,
    });

final class $$ProveedoresParcelasTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProveedoresParcelasTable,
          ProveedorParcelaRow
        > {
  $$ProveedoresParcelasTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$MuestreosMadurezTable, List<MuestreoMadurezRow>>
  _muestreosMadurezRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.muestreosMadurez,
    aliasName:
        'proveedores_parcelas__id__muestreos_madurez__proveedor_parcela_id',
  );

  $$MuestreosMadurezTableProcessedTableManager get muestreosMadurezRefs {
    final manager =
        $$MuestreosMadurezTableTableManager($_db, $_db.muestreosMadurez).filter(
          (f) => f.proveedorParcelaId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _muestreosMadurezRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RecepcionesUvaTable, List<RecepcionUvaRow>>
  _recepcionesUvaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.recepcionesUva,
    aliasName:
        'proveedores_parcelas__id__recepciones_uva__proveedor_parcela_id',
  );

  $$RecepcionesUvaTableProcessedTableManager get recepcionesUvaRefs {
    final manager = $$RecepcionesUvaTableTableManager($_db, $_db.recepcionesUva)
        .filter(
          (f) => f.proveedorParcelaId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_recepcionesUvaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProveedoresParcelasTableFilterComposer
    extends Composer<_$AppDatabase, $ProveedoresParcelasTable> {
  $$ProveedoresParcelasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombreProveedor => $composableBuilder(
    column: $table.nombreProveedor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codigoParcela => $composableBuilder(
    column: $table.codigoParcela,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ubicacionVinedo => $composableBuilder(
    column: $table.ubicacionVinedo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get variedadPrincipal => $composableBuilder(
    column: $table.variedadPrincipal,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> muestreosMadurezRefs(
    Expression<bool> Function($$MuestreosMadurezTableFilterComposer f) f,
  ) {
    final $$MuestreosMadurezTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.muestreosMadurez,
      getReferencedColumn: (t) => t.proveedorParcelaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MuestreosMadurezTableFilterComposer(
            $db: $db,
            $table: $db.muestreosMadurez,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recepcionesUvaRefs(
    Expression<bool> Function($$RecepcionesUvaTableFilterComposer f) f,
  ) {
    final $$RecepcionesUvaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recepcionesUva,
      getReferencedColumn: (t) => t.proveedorParcelaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecepcionesUvaTableFilterComposer(
            $db: $db,
            $table: $db.recepcionesUva,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProveedoresParcelasTableOrderingComposer
    extends Composer<_$AppDatabase, $ProveedoresParcelasTable> {
  $$ProveedoresParcelasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombreProveedor => $composableBuilder(
    column: $table.nombreProveedor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigoParcela => $composableBuilder(
    column: $table.codigoParcela,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ubicacionVinedo => $composableBuilder(
    column: $table.ubicacionVinedo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get variedadPrincipal => $composableBuilder(
    column: $table.variedadPrincipal,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProveedoresParcelasTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProveedoresParcelasTable> {
  $$ProveedoresParcelasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get nombreProveedor => $composableBuilder(
    column: $table.nombreProveedor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get codigoParcela => $composableBuilder(
    column: $table.codigoParcela,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ubicacionVinedo => $composableBuilder(
    column: $table.ubicacionVinedo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get variedadPrincipal => $composableBuilder(
    column: $table.variedadPrincipal,
    builder: (column) => column,
  );

  Expression<T> muestreosMadurezRefs<T extends Object>(
    Expression<T> Function($$MuestreosMadurezTableAnnotationComposer a) f,
  ) {
    final $$MuestreosMadurezTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.muestreosMadurez,
      getReferencedColumn: (t) => t.proveedorParcelaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MuestreosMadurezTableAnnotationComposer(
            $db: $db,
            $table: $db.muestreosMadurez,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> recepcionesUvaRefs<T extends Object>(
    Expression<T> Function($$RecepcionesUvaTableAnnotationComposer a) f,
  ) {
    final $$RecepcionesUvaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recepcionesUva,
      getReferencedColumn: (t) => t.proveedorParcelaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecepcionesUvaTableAnnotationComposer(
            $db: $db,
            $table: $db.recepcionesUva,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProveedoresParcelasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProveedoresParcelasTable,
          ProveedorParcelaRow,
          $$ProveedoresParcelasTableFilterComposer,
          $$ProveedoresParcelasTableOrderingComposer,
          $$ProveedoresParcelasTableAnnotationComposer,
          $$ProveedoresParcelasTableCreateCompanionBuilder,
          $$ProveedoresParcelasTableUpdateCompanionBuilder,
          (ProveedorParcelaRow, $$ProveedoresParcelasTableReferences),
          ProveedorParcelaRow,
          PrefetchHooks Function({
            bool muestreosMadurezRefs,
            bool recepcionesUvaRefs,
          })
        > {
  $$ProveedoresParcelasTableTableManager(
    _$AppDatabase db,
    $ProveedoresParcelasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProveedoresParcelasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProveedoresParcelasTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ProveedoresParcelasTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> nombreProveedor = const Value.absent(),
                Value<String> codigoParcela = const Value.absent(),
                Value<String> ubicacionVinedo = const Value.absent(),
                Value<String> variedadPrincipal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProveedoresParcelasCompanion(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                nombreProveedor: nombreProveedor,
                codigoParcela: codigoParcela,
                ubicacionVinedo: ubicacionVinedo,
                variedadPrincipal: variedadPrincipal,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> syncStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isDeleted = const Value.absent(),
                required String nombreProveedor,
                required String codigoParcela,
                required String ubicacionVinedo,
                required String variedadPrincipal,
                Value<int> rowid = const Value.absent(),
              }) => ProveedoresParcelasCompanion.insert(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                nombreProveedor: nombreProveedor,
                codigoParcela: codigoParcela,
                ubicacionVinedo: ubicacionVinedo,
                variedadPrincipal: variedadPrincipal,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProveedoresParcelasTable, ProveedorParcelaRow>(
                    table,
                  ),
                  $$ProveedoresParcelasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({muestreosMadurezRefs = false, recepcionesUvaRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (muestreosMadurezRefs) db.muestreosMadurez,
                    if (recepcionesUvaRefs) db.recepcionesUva,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (muestreosMadurezRefs)
                        await $_getPrefetchedDataByColumns<
                          ProveedorParcelaRow,
                          $ProveedoresParcelasTable,
                          MuestreoMadurezRow,
                          $MuestreosMadurezTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProveedoresParcelasTableReferences
                              ._muestreosMadurezRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProveedoresParcelasTableReferences(
                                db,
                                table,
                                p0,
                              ).muestreosMadurezRefs,
                          currentColumn: 'id',
                          referencedColumn: 'proveedor_parcela_id',
                          typedResults: items,
                        ),
                      if (recepcionesUvaRefs)
                        await $_getPrefetchedDataByColumns<
                          ProveedorParcelaRow,
                          $ProveedoresParcelasTable,
                          RecepcionUvaRow,
                          $RecepcionesUvaTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProveedoresParcelasTableReferences
                              ._recepcionesUvaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProveedoresParcelasTableReferences(
                                db,
                                table,
                                p0,
                              ).recepcionesUvaRefs,
                          currentColumn: 'id',
                          referencedColumn: 'proveedor_parcela_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProveedoresParcelasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProveedoresParcelasTable,
      ProveedorParcelaRow,
      $$ProveedoresParcelasTableFilterComposer,
      $$ProveedoresParcelasTableOrderingComposer,
      $$ProveedoresParcelasTableAnnotationComposer,
      $$ProveedoresParcelasTableCreateCompanionBuilder,
      $$ProveedoresParcelasTableUpdateCompanionBuilder,
      (ProveedorParcelaRow, $$ProveedoresParcelasTableReferences),
      ProveedorParcelaRow,
      PrefetchHooks Function({
        bool muestreosMadurezRefs,
        bool recepcionesUvaRefs,
      })
    >;
typedef $$MuestreosMadurezTableCreateCompanionBuilder =
    MuestreosMadurezCompanion Function({
      required String id,
      Value<String> syncStatus,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isDeleted,
      required String proveedorParcelaId,
      required String usuarioId,
      required DateTime fechaMuestreo,
      required String variedadUva,
      required double gradosBrix,
      required double ph,
      required double acidezTotalGl,
      required String estadoSanitario,
      Value<bool> autorizadoCosecha,
      Value<String?> observaciones,
      Value<int> rowid,
    });
typedef $$MuestreosMadurezTableUpdateCompanionBuilder =
    MuestreosMadurezCompanion Function({
      Value<String> id,
      Value<String> syncStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> proveedorParcelaId,
      Value<String> usuarioId,
      Value<DateTime> fechaMuestreo,
      Value<String> variedadUva,
      Value<double> gradosBrix,
      Value<double> ph,
      Value<double> acidezTotalGl,
      Value<String> estadoSanitario,
      Value<bool> autorizadoCosecha,
      Value<String?> observaciones,
      Value<int> rowid,
    });

final class $$MuestreosMadurezTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MuestreosMadurezTable,
          MuestreoMadurezRow
        > {
  $$MuestreosMadurezTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProveedoresParcelasTable _proveedorParcelaIdTable(_$AppDatabase db) =>
      db.proveedoresParcelas.createAlias(
        'muestreos_madurez__proveedor_parcela_id__proveedores_parcelas__id',
      );

  $$ProveedoresParcelasTableProcessedTableManager get proveedorParcelaId {
    final $_column = $_itemColumn<String>('proveedor_parcela_id')!;

    final manager = $$ProveedoresParcelasTableTableManager(
      $_db,
      $_db.proveedoresParcelas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_proveedorParcelaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsuariosTable _usuarioIdTable(_$AppDatabase db) =>
      db.usuarios.createAlias('muestreos_madurez__usuario_id__usuarios__id');

  $$UsuariosTableProcessedTableManager get usuarioId {
    final $_column = $_itemColumn<String>('usuario_id')!;

    final manager = $$UsuariosTableTableManager(
      $_db,
      $_db.usuarios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_usuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$RecepcionesUvaTable, List<RecepcionUvaRow>>
  _recepcionesUvaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.recepcionesUva,
    aliasName: 'muestreos_madurez__id__recepciones_uva__muestreo_madurez_id',
  );

  $$RecepcionesUvaTableProcessedTableManager get recepcionesUvaRefs {
    final manager = $$RecepcionesUvaTableTableManager($_db, $_db.recepcionesUva)
        .filter(
          (f) => f.muestreoMadurezId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_recepcionesUvaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MuestreosMadurezTableFilterComposer
    extends Composer<_$AppDatabase, $MuestreosMadurezTable> {
  $$MuestreosMadurezTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaMuestreo => $composableBuilder(
    column: $table.fechaMuestreo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get variedadUva => $composableBuilder(
    column: $table.variedadUva,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gradosBrix => $composableBuilder(
    column: $table.gradosBrix,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ph => $composableBuilder(
    column: $table.ph,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get acidezTotalGl => $composableBuilder(
    column: $table.acidezTotalGl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estadoSanitario => $composableBuilder(
    column: $table.estadoSanitario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autorizadoCosecha => $composableBuilder(
    column: $table.autorizadoCosecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observaciones => $composableBuilder(
    column: $table.observaciones,
    builder: (column) => ColumnFilters(column),
  );

  $$ProveedoresParcelasTableFilterComposer get proveedorParcelaId {
    final $$ProveedoresParcelasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.proveedorParcelaId,
      referencedTable: $db.proveedoresParcelas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProveedoresParcelasTableFilterComposer(
            $db: $db,
            $table: $db.proveedoresParcelas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableFilterComposer get usuarioId {
    final $$UsuariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableFilterComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> recepcionesUvaRefs(
    Expression<bool> Function($$RecepcionesUvaTableFilterComposer f) f,
  ) {
    final $$RecepcionesUvaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recepcionesUva,
      getReferencedColumn: (t) => t.muestreoMadurezId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecepcionesUvaTableFilterComposer(
            $db: $db,
            $table: $db.recepcionesUva,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MuestreosMadurezTableOrderingComposer
    extends Composer<_$AppDatabase, $MuestreosMadurezTable> {
  $$MuestreosMadurezTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaMuestreo => $composableBuilder(
    column: $table.fechaMuestreo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get variedadUva => $composableBuilder(
    column: $table.variedadUva,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gradosBrix => $composableBuilder(
    column: $table.gradosBrix,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ph => $composableBuilder(
    column: $table.ph,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get acidezTotalGl => $composableBuilder(
    column: $table.acidezTotalGl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estadoSanitario => $composableBuilder(
    column: $table.estadoSanitario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autorizadoCosecha => $composableBuilder(
    column: $table.autorizadoCosecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observaciones => $composableBuilder(
    column: $table.observaciones,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProveedoresParcelasTableOrderingComposer get proveedorParcelaId {
    final $$ProveedoresParcelasTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.proveedorParcelaId,
          referencedTable: $db.proveedoresParcelas,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProveedoresParcelasTableOrderingComposer(
                $db: $db,
                $table: $db.proveedoresParcelas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$UsuariosTableOrderingComposer get usuarioId {
    final $$UsuariosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableOrderingComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MuestreosMadurezTableAnnotationComposer
    extends Composer<_$AppDatabase, $MuestreosMadurezTable> {
  $$MuestreosMadurezTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaMuestreo => $composableBuilder(
    column: $table.fechaMuestreo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get variedadUva => $composableBuilder(
    column: $table.variedadUva,
    builder: (column) => column,
  );

  GeneratedColumn<double> get gradosBrix => $composableBuilder(
    column: $table.gradosBrix,
    builder: (column) => column,
  );

  GeneratedColumn<double> get ph =>
      $composableBuilder(column: $table.ph, builder: (column) => column);

  GeneratedColumn<double> get acidezTotalGl => $composableBuilder(
    column: $table.acidezTotalGl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estadoSanitario => $composableBuilder(
    column: $table.estadoSanitario,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get autorizadoCosecha => $composableBuilder(
    column: $table.autorizadoCosecha,
    builder: (column) => column,
  );

  GeneratedColumn<String> get observaciones => $composableBuilder(
    column: $table.observaciones,
    builder: (column) => column,
  );

  $$ProveedoresParcelasTableAnnotationComposer get proveedorParcelaId {
    final $$ProveedoresParcelasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.proveedorParcelaId,
          referencedTable: $db.proveedoresParcelas,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProveedoresParcelasTableAnnotationComposer(
                $db: $db,
                $table: $db.proveedoresParcelas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$UsuariosTableAnnotationComposer get usuarioId {
    final $$UsuariosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableAnnotationComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> recepcionesUvaRefs<T extends Object>(
    Expression<T> Function($$RecepcionesUvaTableAnnotationComposer a) f,
  ) {
    final $$RecepcionesUvaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recepcionesUva,
      getReferencedColumn: (t) => t.muestreoMadurezId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecepcionesUvaTableAnnotationComposer(
            $db: $db,
            $table: $db.recepcionesUva,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MuestreosMadurezTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MuestreosMadurezTable,
          MuestreoMadurezRow,
          $$MuestreosMadurezTableFilterComposer,
          $$MuestreosMadurezTableOrderingComposer,
          $$MuestreosMadurezTableAnnotationComposer,
          $$MuestreosMadurezTableCreateCompanionBuilder,
          $$MuestreosMadurezTableUpdateCompanionBuilder,
          (MuestreoMadurezRow, $$MuestreosMadurezTableReferences),
          MuestreoMadurezRow,
          PrefetchHooks Function({
            bool proveedorParcelaId,
            bool usuarioId,
            bool recepcionesUvaRefs,
          })
        > {
  $$MuestreosMadurezTableTableManager(
    _$AppDatabase db,
    $MuestreosMadurezTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MuestreosMadurezTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MuestreosMadurezTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MuestreosMadurezTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> proveedorParcelaId = const Value.absent(),
                Value<String> usuarioId = const Value.absent(),
                Value<DateTime> fechaMuestreo = const Value.absent(),
                Value<String> variedadUva = const Value.absent(),
                Value<double> gradosBrix = const Value.absent(),
                Value<double> ph = const Value.absent(),
                Value<double> acidezTotalGl = const Value.absent(),
                Value<String> estadoSanitario = const Value.absent(),
                Value<bool> autorizadoCosecha = const Value.absent(),
                Value<String?> observaciones = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MuestreosMadurezCompanion(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                proveedorParcelaId: proveedorParcelaId,
                usuarioId: usuarioId,
                fechaMuestreo: fechaMuestreo,
                variedadUva: variedadUva,
                gradosBrix: gradosBrix,
                ph: ph,
                acidezTotalGl: acidezTotalGl,
                estadoSanitario: estadoSanitario,
                autorizadoCosecha: autorizadoCosecha,
                observaciones: observaciones,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> syncStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isDeleted = const Value.absent(),
                required String proveedorParcelaId,
                required String usuarioId,
                required DateTime fechaMuestreo,
                required String variedadUva,
                required double gradosBrix,
                required double ph,
                required double acidezTotalGl,
                required String estadoSanitario,
                Value<bool> autorizadoCosecha = const Value.absent(),
                Value<String?> observaciones = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MuestreosMadurezCompanion.insert(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                proveedorParcelaId: proveedorParcelaId,
                usuarioId: usuarioId,
                fechaMuestreo: fechaMuestreo,
                variedadUva: variedadUva,
                gradosBrix: gradosBrix,
                ph: ph,
                acidezTotalGl: acidezTotalGl,
                estadoSanitario: estadoSanitario,
                autorizadoCosecha: autorizadoCosecha,
                observaciones: observaciones,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MuestreosMadurezTable, MuestreoMadurezRow>(
                    table,
                  ),
                  $$MuestreosMadurezTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                proveedorParcelaId = false,
                usuarioId = false,
                recepcionesUvaRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (recepcionesUvaRefs) db.recepcionesUva,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (proveedorParcelaId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.proveedorParcelaId,
                            referencedTable: $$MuestreosMadurezTableReferences
                                ._proveedorParcelaIdTable(db),
                            referencedColumn: $$MuestreosMadurezTableReferences
                                ._proveedorParcelaIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (usuarioId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.usuarioId,
                            referencedTable: $$MuestreosMadurezTableReferences
                                ._usuarioIdTable(db),
                            referencedColumn: $$MuestreosMadurezTableReferences
                                ._usuarioIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (recepcionesUvaRefs)
                        await $_getPrefetchedDataByColumns<
                          MuestreoMadurezRow,
                          $MuestreosMadurezTable,
                          RecepcionUvaRow,
                          $RecepcionesUvaTable
                        >(
                          currentTable: table,
                          referencedTable: $$MuestreosMadurezTableReferences
                              ._recepcionesUvaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MuestreosMadurezTableReferences(
                                db,
                                table,
                                p0,
                              ).recepcionesUvaRefs,
                          currentColumn: 'id',
                          referencedColumn: 'muestreo_madurez_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MuestreosMadurezTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MuestreosMadurezTable,
      MuestreoMadurezRow,
      $$MuestreosMadurezTableFilterComposer,
      $$MuestreosMadurezTableOrderingComposer,
      $$MuestreosMadurezTableAnnotationComposer,
      $$MuestreosMadurezTableCreateCompanionBuilder,
      $$MuestreosMadurezTableUpdateCompanionBuilder,
      (MuestreoMadurezRow, $$MuestreosMadurezTableReferences),
      MuestreoMadurezRow,
      PrefetchHooks Function({
        bool proveedorParcelaId,
        bool usuarioId,
        bool recepcionesUvaRefs,
      })
    >;
typedef $$LotesVinoTableCreateCompanionBuilder = LotesVinoCompanion Function({
  required String id,
  Value<String> syncStatus,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<bool> isDeleted,
  required String parametroFermentacionId,
  Value<String?> recipienteActualId,
  required String codigoLote,
  required int anioCampana,
  required String variedadUva,
  required String etapaActual,
  Value<double> rendimientoMostoLitros,
  Value<double> correccionAzucarGl,
  Value<double> correccionAcidezGl,
  required double volumenActualLitros,
  required DateTime fechaInicio,
  Value<int> rowid,
});
typedef $$LotesVinoTableUpdateCompanionBuilder = LotesVinoCompanion Function({
  Value<String> id,
  Value<String> syncStatus,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<bool> isDeleted,
  Value<String> parametroFermentacionId,
  Value<String?> recipienteActualId,
  Value<String> codigoLote,
  Value<int> anioCampana,
  Value<String> variedadUva,
  Value<String> etapaActual,
  Value<double> rendimientoMostoLitros,
  Value<double> correccionAzucarGl,
  Value<double> correccionAcidezGl,
  Value<double> volumenActualLitros,
  Value<DateTime> fechaInicio,
  Value<int> rowid,
});

final class $$LotesVinoTableReferences
    extends BaseReferences<_$AppDatabase, $LotesVinoTable, LoteVinoRow> {
  $$LotesVinoTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ParametrosFermentacionTable _parametroFermentacionIdTable(
    _$AppDatabase db,
  ) => db.parametrosFermentacion.createAlias(
    'lotes_vino__parametro_fermentacion_id__parametros_fermentacion__id',
  );

  $$ParametrosFermentacionTableProcessedTableManager
  get parametroFermentacionId {
    final $_column = $_itemColumn<String>('parametro_fermentacion_id')!;

    final manager = $$ParametrosFermentacionTableTableManager(
      $_db,
      $_db.parametrosFermentacion,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _parametroFermentacionIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RecipientesTable _recipienteActualIdTable(_$AppDatabase db) => db
      .recipientes
      .createAlias('lotes_vino__recipiente_actual_id__recipientes__id');

  $$RecipientesTableProcessedTableManager? get recipienteActualId {
    final $_column = $_itemColumn<String>('recipiente_actual_id');
    if ($_column == null) return null;
    final manager = $$RecipientesTableTableManager(
      $_db,
      $_db.recipientes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipienteActualIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$RecepcionesUvaTable, List<RecepcionUvaRow>>
  _recepcionesUvaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.recepcionesUva,
    aliasName: 'lotes_vino__id__recepciones_uva__lote_vino_id',
  );

  $$RecepcionesUvaTableProcessedTableManager get recepcionesUvaRefs {
    final manager = $$RecepcionesUvaTableTableManager(
      $_db,
      $_db.recepcionesUva,
    ).filter((f) => f.loteVinoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_recepcionesUvaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MedicionesFermentacionTable,
    List<MedicionFermentacionRow>
  >
  _medicionesFermentacionRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.medicionesFermentacion,
        aliasName: 'lotes_vino__id__mediciones_fermentacion__lote_vino_id',
      );

  $$MedicionesFermentacionTableProcessedTableManager
  get medicionesFermentacionRefs {
    final manager = $$MedicionesFermentacionTableTableManager(
      $_db,
      $_db.medicionesFermentacion,
    ).filter((f) => f.loteVinoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _medicionesFermentacionRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $OrdenesEmbotelladoTable,
    List<OrdenEmbotelladoRow>
  >
  _ordenesEmbotelladoRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.ordenesEmbotellado,
        aliasName: 'lotes_vino__id__ordenes_embotellado__lote_vino_id',
      );

  $$OrdenesEmbotelladoTableProcessedTableManager get ordenesEmbotelladoRefs {
    final manager = $$OrdenesEmbotelladoTableTableManager(
      $_db,
      $_db.ordenesEmbotellado,
    ).filter((f) => f.loteVinoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _ordenesEmbotelladoRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MovimientosInventarioTable,
    List<MovimientoInventarioRow>
  >
  _movimientosInventarioRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.movimientosInventario,
        aliasName: 'lotes_vino__id__movimientos_inventario__lote_vino_id',
      );

  $$MovimientosInventarioTableProcessedTableManager
  get movimientosInventarioRefs {
    final manager = $$MovimientosInventarioTableTableManager(
      $_db,
      $_db.movimientosInventario,
    ).filter((f) => f.loteVinoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _movimientosInventarioRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LotesVinoTableFilterComposer
    extends Composer<_$AppDatabase, $LotesVinoTable> {
  $$LotesVinoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codigoLote => $composableBuilder(
    column: $table.codigoLote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get anioCampana => $composableBuilder(
    column: $table.anioCampana,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get variedadUva => $composableBuilder(
    column: $table.variedadUva,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get etapaActual => $composableBuilder(
    column: $table.etapaActual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rendimientoMostoLitros => $composableBuilder(
    column: $table.rendimientoMostoLitros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get correccionAzucarGl => $composableBuilder(
    column: $table.correccionAzucarGl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get correccionAcidezGl => $composableBuilder(
    column: $table.correccionAcidezGl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volumenActualLitros => $composableBuilder(
    column: $table.volumenActualLitros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => ColumnFilters(column),
  );

  $$ParametrosFermentacionTableFilterComposer get parametroFermentacionId {
    final $$ParametrosFermentacionTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.parametroFermentacionId,
          referencedTable: $db.parametrosFermentacion,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ParametrosFermentacionTableFilterComposer(
                $db: $db,
                $table: $db.parametrosFermentacion,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$RecipientesTableFilterComposer get recipienteActualId {
    final $$RecipientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipienteActualId,
      referencedTable: $db.recipientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipientesTableFilterComposer(
            $db: $db,
            $table: $db.recipientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> recepcionesUvaRefs(
    Expression<bool> Function($$RecepcionesUvaTableFilterComposer f) f,
  ) {
    final $$RecepcionesUvaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recepcionesUva,
      getReferencedColumn: (t) => t.loteVinoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecepcionesUvaTableFilterComposer(
            $db: $db,
            $table: $db.recepcionesUva,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> medicionesFermentacionRefs(
    Expression<bool> Function($$MedicionesFermentacionTableFilterComposer f) f,
  ) {
    final $$MedicionesFermentacionTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicionesFermentacion,
          getReferencedColumn: (t) => t.loteVinoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicionesFermentacionTableFilterComposer(
                $db: $db,
                $table: $db.medicionesFermentacion,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> ordenesEmbotelladoRefs(
    Expression<bool> Function($$OrdenesEmbotelladoTableFilterComposer f) f,
  ) {
    final $$OrdenesEmbotelladoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ordenesEmbotellado,
      getReferencedColumn: (t) => t.loteVinoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesEmbotelladoTableFilterComposer(
            $db: $db,
            $table: $db.ordenesEmbotellado,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> movimientosInventarioRefs(
    Expression<bool> Function($$MovimientosInventarioTableFilterComposer f) f,
  ) {
    final $$MovimientosInventarioTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.movimientosInventario,
          getReferencedColumn: (t) => t.loteVinoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MovimientosInventarioTableFilterComposer(
                $db: $db,
                $table: $db.movimientosInventario,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$LotesVinoTableOrderingComposer
    extends Composer<_$AppDatabase, $LotesVinoTable> {
  $$LotesVinoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigoLote => $composableBuilder(
    column: $table.codigoLote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get anioCampana => $composableBuilder(
    column: $table.anioCampana,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get variedadUva => $composableBuilder(
    column: $table.variedadUva,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get etapaActual => $composableBuilder(
    column: $table.etapaActual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rendimientoMostoLitros => $composableBuilder(
    column: $table.rendimientoMostoLitros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get correccionAzucarGl => $composableBuilder(
    column: $table.correccionAzucarGl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get correccionAcidezGl => $composableBuilder(
    column: $table.correccionAcidezGl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volumenActualLitros => $composableBuilder(
    column: $table.volumenActualLitros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => ColumnOrderings(column),
  );

  $$ParametrosFermentacionTableOrderingComposer get parametroFermentacionId {
    final $$ParametrosFermentacionTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.parametroFermentacionId,
          referencedTable: $db.parametrosFermentacion,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ParametrosFermentacionTableOrderingComposer(
                $db: $db,
                $table: $db.parametrosFermentacion,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$RecipientesTableOrderingComposer get recipienteActualId {
    final $$RecipientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipienteActualId,
      referencedTable: $db.recipientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipientesTableOrderingComposer(
            $db: $db,
            $table: $db.recipientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LotesVinoTableAnnotationComposer
    extends Composer<_$AppDatabase, $LotesVinoTable> {
  $$LotesVinoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get codigoLote => $composableBuilder(
    column: $table.codigoLote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get anioCampana => $composableBuilder(
    column: $table.anioCampana,
    builder: (column) => column,
  );

  GeneratedColumn<String> get variedadUva => $composableBuilder(
    column: $table.variedadUva,
    builder: (column) => column,
  );

  GeneratedColumn<String> get etapaActual => $composableBuilder(
    column: $table.etapaActual,
    builder: (column) => column,
  );

  GeneratedColumn<double> get rendimientoMostoLitros => $composableBuilder(
    column: $table.rendimientoMostoLitros,
    builder: (column) => column,
  );

  GeneratedColumn<double> get correccionAzucarGl => $composableBuilder(
    column: $table.correccionAzucarGl,
    builder: (column) => column,
  );

  GeneratedColumn<double> get correccionAcidezGl => $composableBuilder(
    column: $table.correccionAcidezGl,
    builder: (column) => column,
  );

  GeneratedColumn<double> get volumenActualLitros => $composableBuilder(
    column: $table.volumenActualLitros,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => column,
  );

  $$ParametrosFermentacionTableAnnotationComposer get parametroFermentacionId {
    final $$ParametrosFermentacionTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.parametroFermentacionId,
          referencedTable: $db.parametrosFermentacion,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ParametrosFermentacionTableAnnotationComposer(
                $db: $db,
                $table: $db.parametrosFermentacion,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$RecipientesTableAnnotationComposer get recipienteActualId {
    final $$RecipientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipienteActualId,
      referencedTable: $db.recipientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipientesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> recepcionesUvaRefs<T extends Object>(
    Expression<T> Function($$RecepcionesUvaTableAnnotationComposer a) f,
  ) {
    final $$RecepcionesUvaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recepcionesUva,
      getReferencedColumn: (t) => t.loteVinoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecepcionesUvaTableAnnotationComposer(
            $db: $db,
            $table: $db.recepcionesUva,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> medicionesFermentacionRefs<T extends Object>(
    Expression<T> Function($$MedicionesFermentacionTableAnnotationComposer a) f,
  ) {
    final $$MedicionesFermentacionTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicionesFermentacion,
          getReferencedColumn: (t) => t.loteVinoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicionesFermentacionTableAnnotationComposer(
                $db: $db,
                $table: $db.medicionesFermentacion,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> ordenesEmbotelladoRefs<T extends Object>(
    Expression<T> Function($$OrdenesEmbotelladoTableAnnotationComposer a) f,
  ) {
    final $$OrdenesEmbotelladoTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.ordenesEmbotellado,
          getReferencedColumn: (t) => t.loteVinoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$OrdenesEmbotelladoTableAnnotationComposer(
                $db: $db,
                $table: $db.ordenesEmbotellado,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> movimientosInventarioRefs<T extends Object>(
    Expression<T> Function($$MovimientosInventarioTableAnnotationComposer a) f,
  ) {
    final $$MovimientosInventarioTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.movimientosInventario,
          getReferencedColumn: (t) => t.loteVinoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MovimientosInventarioTableAnnotationComposer(
                $db: $db,
                $table: $db.movimientosInventario,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$LotesVinoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LotesVinoTable,
          LoteVinoRow,
          $$LotesVinoTableFilterComposer,
          $$LotesVinoTableOrderingComposer,
          $$LotesVinoTableAnnotationComposer,
          $$LotesVinoTableCreateCompanionBuilder,
          $$LotesVinoTableUpdateCompanionBuilder,
          (LoteVinoRow, $$LotesVinoTableReferences),
          LoteVinoRow,
          PrefetchHooks Function({
            bool parametroFermentacionId,
            bool recipienteActualId,
            bool recepcionesUvaRefs,
            bool medicionesFermentacionRefs,
            bool ordenesEmbotelladoRefs,
            bool movimientosInventarioRefs,
          })
        > {
  $$LotesVinoTableTableManager(_$AppDatabase db, $LotesVinoTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LotesVinoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LotesVinoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LotesVinoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> parametroFermentacionId = const Value.absent(),
                Value<String?> recipienteActualId = const Value.absent(),
                Value<String> codigoLote = const Value.absent(),
                Value<int> anioCampana = const Value.absent(),
                Value<String> variedadUva = const Value.absent(),
                Value<String> etapaActual = const Value.absent(),
                Value<double> rendimientoMostoLitros = const Value.absent(),
                Value<double> correccionAzucarGl = const Value.absent(),
                Value<double> correccionAcidezGl = const Value.absent(),
                Value<double> volumenActualLitros = const Value.absent(),
                Value<DateTime> fechaInicio = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LotesVinoCompanion(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                parametroFermentacionId: parametroFermentacionId,
                recipienteActualId: recipienteActualId,
                codigoLote: codigoLote,
                anioCampana: anioCampana,
                variedadUva: variedadUva,
                etapaActual: etapaActual,
                rendimientoMostoLitros: rendimientoMostoLitros,
                correccionAzucarGl: correccionAzucarGl,
                correccionAcidezGl: correccionAcidezGl,
                volumenActualLitros: volumenActualLitros,
                fechaInicio: fechaInicio,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> syncStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isDeleted = const Value.absent(),
                required String parametroFermentacionId,
                Value<String?> recipienteActualId = const Value.absent(),
                required String codigoLote,
                required int anioCampana,
                required String variedadUva,
                required String etapaActual,
                Value<double> rendimientoMostoLitros = const Value.absent(),
                Value<double> correccionAzucarGl = const Value.absent(),
                Value<double> correccionAcidezGl = const Value.absent(),
                required double volumenActualLitros,
                required DateTime fechaInicio,
                Value<int> rowid = const Value.absent(),
              }) => LotesVinoCompanion.insert(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                parametroFermentacionId: parametroFermentacionId,
                recipienteActualId: recipienteActualId,
                codigoLote: codigoLote,
                anioCampana: anioCampana,
                variedadUva: variedadUva,
                etapaActual: etapaActual,
                rendimientoMostoLitros: rendimientoMostoLitros,
                correccionAzucarGl: correccionAzucarGl,
                correccionAcidezGl: correccionAcidezGl,
                volumenActualLitros: volumenActualLitros,
                fechaInicio: fechaInicio,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LotesVinoTable, LoteVinoRow>(table),
                  $$LotesVinoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                parametroFermentacionId = false,
                recipienteActualId = false,
                recepcionesUvaRefs = false,
                medicionesFermentacionRefs = false,
                ordenesEmbotelladoRefs = false,
                movimientosInventarioRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (recepcionesUvaRefs) db.recepcionesUva,
                    if (medicionesFermentacionRefs) db.medicionesFermentacion,
                    if (ordenesEmbotelladoRefs) db.ordenesEmbotellado,
                    if (movimientosInventarioRefs) db.movimientosInventario,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (parametroFermentacionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.parametroFermentacionId,
                            referencedTable: $$LotesVinoTableReferences
                                ._parametroFermentacionIdTable(db),
                            referencedColumn: $$LotesVinoTableReferences
                                ._parametroFermentacionIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (recipienteActualId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.recipienteActualId,
                            referencedTable: $$LotesVinoTableReferences
                                ._recipienteActualIdTable(db),
                            referencedColumn: $$LotesVinoTableReferences
                                ._recipienteActualIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (recepcionesUvaRefs)
                        await $_getPrefetchedDataByColumns<
                          LoteVinoRow,
                          $LotesVinoTable,
                          RecepcionUvaRow,
                          $RecepcionesUvaTable
                        >(
                          currentTable: table,
                          referencedTable: $$LotesVinoTableReferences
                              ._recepcionesUvaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LotesVinoTableReferences(
                                db,
                                table,
                                p0,
                              ).recepcionesUvaRefs,
                          currentColumn: 'id',
                          referencedColumn: 'lote_vino_id',
                          typedResults: items,
                        ),
                      if (medicionesFermentacionRefs)
                        await $_getPrefetchedDataByColumns<
                          LoteVinoRow,
                          $LotesVinoTable,
                          MedicionFermentacionRow,
                          $MedicionesFermentacionTable
                        >(
                          currentTable: table,
                          referencedTable: $$LotesVinoTableReferences
                              ._medicionesFermentacionRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LotesVinoTableReferences(
                                db,
                                table,
                                p0,
                              ).medicionesFermentacionRefs,
                          currentColumn: 'id',
                          referencedColumn: 'lote_vino_id',
                          typedResults: items,
                        ),
                      if (ordenesEmbotelladoRefs)
                        await $_getPrefetchedDataByColumns<
                          LoteVinoRow,
                          $LotesVinoTable,
                          OrdenEmbotelladoRow,
                          $OrdenesEmbotelladoTable
                        >(
                          currentTable: table,
                          referencedTable: $$LotesVinoTableReferences
                              ._ordenesEmbotelladoRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LotesVinoTableReferences(
                                db,
                                table,
                                p0,
                              ).ordenesEmbotelladoRefs,
                          currentColumn: 'id',
                          referencedColumn: 'lote_vino_id',
                          typedResults: items,
                        ),
                      if (movimientosInventarioRefs)
                        await $_getPrefetchedDataByColumns<
                          LoteVinoRow,
                          $LotesVinoTable,
                          MovimientoInventarioRow,
                          $MovimientosInventarioTable
                        >(
                          currentTable: table,
                          referencedTable: $$LotesVinoTableReferences
                              ._movimientosInventarioRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LotesVinoTableReferences(
                                db,
                                table,
                                p0,
                              ).movimientosInventarioRefs,
                          currentColumn: 'id',
                          referencedColumn: 'lote_vino_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$LotesVinoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LotesVinoTable,
      LoteVinoRow,
      $$LotesVinoTableFilterComposer,
      $$LotesVinoTableOrderingComposer,
      $$LotesVinoTableAnnotationComposer,
      $$LotesVinoTableCreateCompanionBuilder,
      $$LotesVinoTableUpdateCompanionBuilder,
      (LoteVinoRow, $$LotesVinoTableReferences),
      LoteVinoRow,
      PrefetchHooks Function({
        bool parametroFermentacionId,
        bool recipienteActualId,
        bool recepcionesUvaRefs,
        bool medicionesFermentacionRefs,
        bool ordenesEmbotelladoRefs,
        bool movimientosInventarioRefs,
      })
    >;
typedef $$RecepcionesUvaTableCreateCompanionBuilder =
    RecepcionesUvaCompanion Function({
      required String id,
      Value<String> syncStatus,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isDeleted,
      required String proveedorParcelaId,
      Value<String?> muestreoMadurezId,
      Value<String?> loteVinoId,
      required String usuarioId,
      required DateTime fechaRecepcion,
      required String variedadUva,
      required String modoPesaje,
      required String tipoContenedor,
      Value<double> taraReferenciaContenedorKg,
      Value<int> cantidadUnidadesTotales,
      Value<double> pesoBrutoTotalKg,
      Value<double> taraTotalKg,
      Value<double> pesoNetoTotalKg,
      Value<double?> brixIngreso,
      Value<double?> phIngreso,
      Value<double?> acidezIngresoGl,
      Value<String?> estadoSanitario,
      Value<String> estado,
      Value<int> rowid,
    });
typedef $$RecepcionesUvaTableUpdateCompanionBuilder =
    RecepcionesUvaCompanion Function({
      Value<String> id,
      Value<String> syncStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> proveedorParcelaId,
      Value<String?> muestreoMadurezId,
      Value<String?> loteVinoId,
      Value<String> usuarioId,
      Value<DateTime> fechaRecepcion,
      Value<String> variedadUva,
      Value<String> modoPesaje,
      Value<String> tipoContenedor,
      Value<double> taraReferenciaContenedorKg,
      Value<int> cantidadUnidadesTotales,
      Value<double> pesoBrutoTotalKg,
      Value<double> taraTotalKg,
      Value<double> pesoNetoTotalKg,
      Value<double?> brixIngreso,
      Value<double?> phIngreso,
      Value<double?> acidezIngresoGl,
      Value<String?> estadoSanitario,
      Value<String> estado,
      Value<int> rowid,
    });

final class $$RecepcionesUvaTableReferences
    extends
        BaseReferences<_$AppDatabase, $RecepcionesUvaTable, RecepcionUvaRow> {
  $$RecepcionesUvaTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProveedoresParcelasTable _proveedorParcelaIdTable(_$AppDatabase db) =>
      db.proveedoresParcelas.createAlias(
        'recepciones_uva__proveedor_parcela_id__proveedores_parcelas__id',
      );

  $$ProveedoresParcelasTableProcessedTableManager get proveedorParcelaId {
    final $_column = $_itemColumn<String>('proveedor_parcela_id')!;

    final manager = $$ProveedoresParcelasTableTableManager(
      $_db,
      $_db.proveedoresParcelas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_proveedorParcelaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MuestreosMadurezTable _muestreoMadurezIdTable(_$AppDatabase db) =>
      db.muestreosMadurez.createAlias(
        'recepciones_uva__muestreo_madurez_id__muestreos_madurez__id',
      );

  $$MuestreosMadurezTableProcessedTableManager? get muestreoMadurezId {
    final $_column = $_itemColumn<String>('muestreo_madurez_id');
    if ($_column == null) return null;
    final manager = $$MuestreosMadurezTableTableManager(
      $_db,
      $_db.muestreosMadurez,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_muestreoMadurezIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LotesVinoTable _loteVinoIdTable(_$AppDatabase db) =>
      db.lotesVino.createAlias('recepciones_uva__lote_vino_id__lotes_vino__id');

  $$LotesVinoTableProcessedTableManager? get loteVinoId {
    final $_column = $_itemColumn<String>('lote_vino_id');
    if ($_column == null) return null;
    final manager = $$LotesVinoTableTableManager(
      $_db,
      $_db.lotesVino,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loteVinoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsuariosTable _usuarioIdTable(_$AppDatabase db) =>
      db.usuarios.createAlias('recepciones_uva__usuario_id__usuarios__id');

  $$UsuariosTableProcessedTableManager get usuarioId {
    final $_column = $_itemColumn<String>('usuario_id')!;

    final manager = $$UsuariosTableTableManager(
      $_db,
      $_db.usuarios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_usuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PesadasRecepcionTable, List<PesadaRecepcionRow>>
  _pesadasRecepcionRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pesadasRecepcion,
    aliasName: 'recepciones_uva__id__pesadas_recepcion__recepcion_uva_id',
  );

  $$PesadasRecepcionTableProcessedTableManager get pesadasRecepcionRefs {
    final manager = $$PesadasRecepcionTableTableManager(
      $_db,
      $_db.pesadasRecepcion,
    ).filter((f) => f.recepcionUvaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _pesadasRecepcionRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RecepcionesUvaTableFilterComposer
    extends Composer<_$AppDatabase, $RecepcionesUvaTable> {
  $$RecepcionesUvaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaRecepcion => $composableBuilder(
    column: $table.fechaRecepcion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get variedadUva => $composableBuilder(
    column: $table.variedadUva,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modoPesaje => $composableBuilder(
    column: $table.modoPesaje,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoContenedor => $composableBuilder(
    column: $table.tipoContenedor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get taraReferenciaContenedorKg => $composableBuilder(
    column: $table.taraReferenciaContenedorKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cantidadUnidadesTotales => $composableBuilder(
    column: $table.cantidadUnidadesTotales,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pesoBrutoTotalKg => $composableBuilder(
    column: $table.pesoBrutoTotalKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get taraTotalKg => $composableBuilder(
    column: $table.taraTotalKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pesoNetoTotalKg => $composableBuilder(
    column: $table.pesoNetoTotalKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get brixIngreso => $composableBuilder(
    column: $table.brixIngreso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get phIngreso => $composableBuilder(
    column: $table.phIngreso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get acidezIngresoGl => $composableBuilder(
    column: $table.acidezIngresoGl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estadoSanitario => $composableBuilder(
    column: $table.estadoSanitario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  $$ProveedoresParcelasTableFilterComposer get proveedorParcelaId {
    final $$ProveedoresParcelasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.proveedorParcelaId,
      referencedTable: $db.proveedoresParcelas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProveedoresParcelasTableFilterComposer(
            $db: $db,
            $table: $db.proveedoresParcelas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MuestreosMadurezTableFilterComposer get muestreoMadurezId {
    final $$MuestreosMadurezTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.muestreoMadurezId,
      referencedTable: $db.muestreosMadurez,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MuestreosMadurezTableFilterComposer(
            $db: $db,
            $table: $db.muestreosMadurez,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LotesVinoTableFilterComposer get loteVinoId {
    final $$LotesVinoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableFilterComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableFilterComposer get usuarioId {
    final $$UsuariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableFilterComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> pesadasRecepcionRefs(
    Expression<bool> Function($$PesadasRecepcionTableFilterComposer f) f,
  ) {
    final $$PesadasRecepcionTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pesadasRecepcion,
      getReferencedColumn: (t) => t.recepcionUvaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesadasRecepcionTableFilterComposer(
            $db: $db,
            $table: $db.pesadasRecepcion,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RecepcionesUvaTableOrderingComposer
    extends Composer<_$AppDatabase, $RecepcionesUvaTable> {
  $$RecepcionesUvaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaRecepcion => $composableBuilder(
    column: $table.fechaRecepcion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get variedadUva => $composableBuilder(
    column: $table.variedadUva,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modoPesaje => $composableBuilder(
    column: $table.modoPesaje,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoContenedor => $composableBuilder(
    column: $table.tipoContenedor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get taraReferenciaContenedorKg => $composableBuilder(
    column: $table.taraReferenciaContenedorKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cantidadUnidadesTotales => $composableBuilder(
    column: $table.cantidadUnidadesTotales,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pesoBrutoTotalKg => $composableBuilder(
    column: $table.pesoBrutoTotalKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get taraTotalKg => $composableBuilder(
    column: $table.taraTotalKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pesoNetoTotalKg => $composableBuilder(
    column: $table.pesoNetoTotalKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get brixIngreso => $composableBuilder(
    column: $table.brixIngreso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get phIngreso => $composableBuilder(
    column: $table.phIngreso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get acidezIngresoGl => $composableBuilder(
    column: $table.acidezIngresoGl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estadoSanitario => $composableBuilder(
    column: $table.estadoSanitario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProveedoresParcelasTableOrderingComposer get proveedorParcelaId {
    final $$ProveedoresParcelasTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.proveedorParcelaId,
          referencedTable: $db.proveedoresParcelas,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProveedoresParcelasTableOrderingComposer(
                $db: $db,
                $table: $db.proveedoresParcelas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$MuestreosMadurezTableOrderingComposer get muestreoMadurezId {
    final $$MuestreosMadurezTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.muestreoMadurezId,
      referencedTable: $db.muestreosMadurez,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MuestreosMadurezTableOrderingComposer(
            $db: $db,
            $table: $db.muestreosMadurez,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LotesVinoTableOrderingComposer get loteVinoId {
    final $$LotesVinoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableOrderingComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableOrderingComposer get usuarioId {
    final $$UsuariosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableOrderingComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecepcionesUvaTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecepcionesUvaTable> {
  $$RecepcionesUvaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaRecepcion => $composableBuilder(
    column: $table.fechaRecepcion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get variedadUva => $composableBuilder(
    column: $table.variedadUva,
    builder: (column) => column,
  );

  GeneratedColumn<String> get modoPesaje => $composableBuilder(
    column: $table.modoPesaje,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoContenedor => $composableBuilder(
    column: $table.tipoContenedor,
    builder: (column) => column,
  );

  GeneratedColumn<double> get taraReferenciaContenedorKg => $composableBuilder(
    column: $table.taraReferenciaContenedorKg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cantidadUnidadesTotales => $composableBuilder(
    column: $table.cantidadUnidadesTotales,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pesoBrutoTotalKg => $composableBuilder(
    column: $table.pesoBrutoTotalKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get taraTotalKg => $composableBuilder(
    column: $table.taraTotalKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pesoNetoTotalKg => $composableBuilder(
    column: $table.pesoNetoTotalKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get brixIngreso => $composableBuilder(
    column: $table.brixIngreso,
    builder: (column) => column,
  );

  GeneratedColumn<double> get phIngreso =>
      $composableBuilder(column: $table.phIngreso, builder: (column) => column);

  GeneratedColumn<double> get acidezIngresoGl => $composableBuilder(
    column: $table.acidezIngresoGl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estadoSanitario => $composableBuilder(
    column: $table.estadoSanitario,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  $$ProveedoresParcelasTableAnnotationComposer get proveedorParcelaId {
    final $$ProveedoresParcelasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.proveedorParcelaId,
          referencedTable: $db.proveedoresParcelas,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProveedoresParcelasTableAnnotationComposer(
                $db: $db,
                $table: $db.proveedoresParcelas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$MuestreosMadurezTableAnnotationComposer get muestreoMadurezId {
    final $$MuestreosMadurezTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.muestreoMadurezId,
      referencedTable: $db.muestreosMadurez,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MuestreosMadurezTableAnnotationComposer(
            $db: $db,
            $table: $db.muestreosMadurez,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LotesVinoTableAnnotationComposer get loteVinoId {
    final $$LotesVinoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableAnnotationComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableAnnotationComposer get usuarioId {
    final $$UsuariosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableAnnotationComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> pesadasRecepcionRefs<T extends Object>(
    Expression<T> Function($$PesadasRecepcionTableAnnotationComposer a) f,
  ) {
    final $$PesadasRecepcionTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pesadasRecepcion,
      getReferencedColumn: (t) => t.recepcionUvaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesadasRecepcionTableAnnotationComposer(
            $db: $db,
            $table: $db.pesadasRecepcion,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RecepcionesUvaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecepcionesUvaTable,
          RecepcionUvaRow,
          $$RecepcionesUvaTableFilterComposer,
          $$RecepcionesUvaTableOrderingComposer,
          $$RecepcionesUvaTableAnnotationComposer,
          $$RecepcionesUvaTableCreateCompanionBuilder,
          $$RecepcionesUvaTableUpdateCompanionBuilder,
          (RecepcionUvaRow, $$RecepcionesUvaTableReferences),
          RecepcionUvaRow,
          PrefetchHooks Function({
            bool proveedorParcelaId,
            bool muestreoMadurezId,
            bool loteVinoId,
            bool usuarioId,
            bool pesadasRecepcionRefs,
          })
        > {
  $$RecepcionesUvaTableTableManager(
    _$AppDatabase db,
    $RecepcionesUvaTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecepcionesUvaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecepcionesUvaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecepcionesUvaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> proveedorParcelaId = const Value.absent(),
                Value<String?> muestreoMadurezId = const Value.absent(),
                Value<String?> loteVinoId = const Value.absent(),
                Value<String> usuarioId = const Value.absent(),
                Value<DateTime> fechaRecepcion = const Value.absent(),
                Value<String> variedadUva = const Value.absent(),
                Value<String> modoPesaje = const Value.absent(),
                Value<String> tipoContenedor = const Value.absent(),
                Value<double> taraReferenciaContenedorKg = const Value.absent(),
                Value<int> cantidadUnidadesTotales = const Value.absent(),
                Value<double> pesoBrutoTotalKg = const Value.absent(),
                Value<double> taraTotalKg = const Value.absent(),
                Value<double> pesoNetoTotalKg = const Value.absent(),
                Value<double?> brixIngreso = const Value.absent(),
                Value<double?> phIngreso = const Value.absent(),
                Value<double?> acidezIngresoGl = const Value.absent(),
                Value<String?> estadoSanitario = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecepcionesUvaCompanion(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                proveedorParcelaId: proveedorParcelaId,
                muestreoMadurezId: muestreoMadurezId,
                loteVinoId: loteVinoId,
                usuarioId: usuarioId,
                fechaRecepcion: fechaRecepcion,
                variedadUva: variedadUva,
                modoPesaje: modoPesaje,
                tipoContenedor: tipoContenedor,
                taraReferenciaContenedorKg: taraReferenciaContenedorKg,
                cantidadUnidadesTotales: cantidadUnidadesTotales,
                pesoBrutoTotalKg: pesoBrutoTotalKg,
                taraTotalKg: taraTotalKg,
                pesoNetoTotalKg: pesoNetoTotalKg,
                brixIngreso: brixIngreso,
                phIngreso: phIngreso,
                acidezIngresoGl: acidezIngresoGl,
                estadoSanitario: estadoSanitario,
                estado: estado,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> syncStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isDeleted = const Value.absent(),
                required String proveedorParcelaId,
                Value<String?> muestreoMadurezId = const Value.absent(),
                Value<String?> loteVinoId = const Value.absent(),
                required String usuarioId,
                required DateTime fechaRecepcion,
                required String variedadUva,
                required String modoPesaje,
                required String tipoContenedor,
                Value<double> taraReferenciaContenedorKg = const Value.absent(),
                Value<int> cantidadUnidadesTotales = const Value.absent(),
                Value<double> pesoBrutoTotalKg = const Value.absent(),
                Value<double> taraTotalKg = const Value.absent(),
                Value<double> pesoNetoTotalKg = const Value.absent(),
                Value<double?> brixIngreso = const Value.absent(),
                Value<double?> phIngreso = const Value.absent(),
                Value<double?> acidezIngresoGl = const Value.absent(),
                Value<String?> estadoSanitario = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecepcionesUvaCompanion.insert(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                proveedorParcelaId: proveedorParcelaId,
                muestreoMadurezId: muestreoMadurezId,
                loteVinoId: loteVinoId,
                usuarioId: usuarioId,
                fechaRecepcion: fechaRecepcion,
                variedadUva: variedadUva,
                modoPesaje: modoPesaje,
                tipoContenedor: tipoContenedor,
                taraReferenciaContenedorKg: taraReferenciaContenedorKg,
                cantidadUnidadesTotales: cantidadUnidadesTotales,
                pesoBrutoTotalKg: pesoBrutoTotalKg,
                taraTotalKg: taraTotalKg,
                pesoNetoTotalKg: pesoNetoTotalKg,
                brixIngreso: brixIngreso,
                phIngreso: phIngreso,
                acidezIngresoGl: acidezIngresoGl,
                estadoSanitario: estadoSanitario,
                estado: estado,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecepcionesUvaTable, RecepcionUvaRow>(table),
                  $$RecepcionesUvaTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                proveedorParcelaId = false,
                muestreoMadurezId = false,
                loteVinoId = false,
                usuarioId = false,
                pesadasRecepcionRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (pesadasRecepcionRefs) db.pesadasRecepcion,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (proveedorParcelaId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.proveedorParcelaId,
                            referencedTable: $$RecepcionesUvaTableReferences
                                ._proveedorParcelaIdTable(db),
                            referencedColumn: $$RecepcionesUvaTableReferences
                                ._proveedorParcelaIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (muestreoMadurezId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.muestreoMadurezId,
                            referencedTable: $$RecepcionesUvaTableReferences
                                ._muestreoMadurezIdTable(db),
                            referencedColumn: $$RecepcionesUvaTableReferences
                                ._muestreoMadurezIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (loteVinoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.loteVinoId,
                            referencedTable: $$RecepcionesUvaTableReferences
                                ._loteVinoIdTable(db),
                            referencedColumn: $$RecepcionesUvaTableReferences
                                ._loteVinoIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (usuarioId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.usuarioId,
                            referencedTable: $$RecepcionesUvaTableReferences
                                ._usuarioIdTable(db),
                            referencedColumn: $$RecepcionesUvaTableReferences
                                ._usuarioIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (pesadasRecepcionRefs)
                        await $_getPrefetchedDataByColumns<
                          RecepcionUvaRow,
                          $RecepcionesUvaTable,
                          PesadaRecepcionRow,
                          $PesadasRecepcionTable
                        >(
                          currentTable: table,
                          referencedTable: $$RecepcionesUvaTableReferences
                              ._pesadasRecepcionRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RecepcionesUvaTableReferences(
                                db,
                                table,
                                p0,
                              ).pesadasRecepcionRefs,
                          currentColumn: 'id',
                          referencedColumn: 'recepcion_uva_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RecepcionesUvaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecepcionesUvaTable,
      RecepcionUvaRow,
      $$RecepcionesUvaTableFilterComposer,
      $$RecepcionesUvaTableOrderingComposer,
      $$RecepcionesUvaTableAnnotationComposer,
      $$RecepcionesUvaTableCreateCompanionBuilder,
      $$RecepcionesUvaTableUpdateCompanionBuilder,
      (RecepcionUvaRow, $$RecepcionesUvaTableReferences),
      RecepcionUvaRow,
      PrefetchHooks Function({
        bool proveedorParcelaId,
        bool muestreoMadurezId,
        bool loteVinoId,
        bool usuarioId,
        bool pesadasRecepcionRefs,
      })
    >;
typedef $$PesadasRecepcionTableCreateCompanionBuilder =
    PesadasRecepcionCompanion Function({
      required String id,
      Value<String> syncStatus,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isDeleted,
      required String recepcionUvaId,
      required int numeroPesada,
      required int unidadesEnPesada,
      required double pesoBrutoKg,
      Value<double> taraAplicadaKg,
      required double pesoNetoKg,
      required DateTime fechaPesada,
      Value<int> rowid,
    });
typedef $$PesadasRecepcionTableUpdateCompanionBuilder =
    PesadasRecepcionCompanion Function({
      Value<String> id,
      Value<String> syncStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> recepcionUvaId,
      Value<int> numeroPesada,
      Value<int> unidadesEnPesada,
      Value<double> pesoBrutoKg,
      Value<double> taraAplicadaKg,
      Value<double> pesoNetoKg,
      Value<DateTime> fechaPesada,
      Value<int> rowid,
    });

final class $$PesadasRecepcionTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PesadasRecepcionTable,
          PesadaRecepcionRow
        > {
  $$PesadasRecepcionTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RecepcionesUvaTable _recepcionUvaIdTable(_$AppDatabase db) => db
      .recepcionesUva
      .createAlias('pesadas_recepcion__recepcion_uva_id__recepciones_uva__id');

  $$RecepcionesUvaTableProcessedTableManager get recepcionUvaId {
    final $_column = $_itemColumn<String>('recepcion_uva_id')!;

    final manager = $$RecepcionesUvaTableTableManager(
      $_db,
      $_db.recepcionesUva,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recepcionUvaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PesadasRecepcionTableFilterComposer
    extends Composer<_$AppDatabase, $PesadasRecepcionTable> {
  $$PesadasRecepcionTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numeroPesada => $composableBuilder(
    column: $table.numeroPesada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unidadesEnPesada => $composableBuilder(
    column: $table.unidadesEnPesada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pesoBrutoKg => $composableBuilder(
    column: $table.pesoBrutoKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get taraAplicadaKg => $composableBuilder(
    column: $table.taraAplicadaKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pesoNetoKg => $composableBuilder(
    column: $table.pesoNetoKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaPesada => $composableBuilder(
    column: $table.fechaPesada,
    builder: (column) => ColumnFilters(column),
  );

  $$RecepcionesUvaTableFilterComposer get recepcionUvaId {
    final $$RecepcionesUvaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recepcionUvaId,
      referencedTable: $db.recepcionesUva,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecepcionesUvaTableFilterComposer(
            $db: $db,
            $table: $db.recepcionesUva,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PesadasRecepcionTableOrderingComposer
    extends Composer<_$AppDatabase, $PesadasRecepcionTable> {
  $$PesadasRecepcionTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numeroPesada => $composableBuilder(
    column: $table.numeroPesada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unidadesEnPesada => $composableBuilder(
    column: $table.unidadesEnPesada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pesoBrutoKg => $composableBuilder(
    column: $table.pesoBrutoKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get taraAplicadaKg => $composableBuilder(
    column: $table.taraAplicadaKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pesoNetoKg => $composableBuilder(
    column: $table.pesoNetoKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaPesada => $composableBuilder(
    column: $table.fechaPesada,
    builder: (column) => ColumnOrderings(column),
  );

  $$RecepcionesUvaTableOrderingComposer get recepcionUvaId {
    final $$RecepcionesUvaTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recepcionUvaId,
      referencedTable: $db.recepcionesUva,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecepcionesUvaTableOrderingComposer(
            $db: $db,
            $table: $db.recepcionesUva,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PesadasRecepcionTableAnnotationComposer
    extends Composer<_$AppDatabase, $PesadasRecepcionTable> {
  $$PesadasRecepcionTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get numeroPesada => $composableBuilder(
    column: $table.numeroPesada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unidadesEnPesada => $composableBuilder(
    column: $table.unidadesEnPesada,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pesoBrutoKg => $composableBuilder(
    column: $table.pesoBrutoKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get taraAplicadaKg => $composableBuilder(
    column: $table.taraAplicadaKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pesoNetoKg => $composableBuilder(
    column: $table.pesoNetoKg,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaPesada => $composableBuilder(
    column: $table.fechaPesada,
    builder: (column) => column,
  );

  $$RecepcionesUvaTableAnnotationComposer get recepcionUvaId {
    final $$RecepcionesUvaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recepcionUvaId,
      referencedTable: $db.recepcionesUva,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecepcionesUvaTableAnnotationComposer(
            $db: $db,
            $table: $db.recepcionesUva,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PesadasRecepcionTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PesadasRecepcionTable,
          PesadaRecepcionRow,
          $$PesadasRecepcionTableFilterComposer,
          $$PesadasRecepcionTableOrderingComposer,
          $$PesadasRecepcionTableAnnotationComposer,
          $$PesadasRecepcionTableCreateCompanionBuilder,
          $$PesadasRecepcionTableUpdateCompanionBuilder,
          (PesadaRecepcionRow, $$PesadasRecepcionTableReferences),
          PesadaRecepcionRow,
          PrefetchHooks Function({bool recepcionUvaId})
        > {
  $$PesadasRecepcionTableTableManager(
    _$AppDatabase db,
    $PesadasRecepcionTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PesadasRecepcionTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PesadasRecepcionTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PesadasRecepcionTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> recepcionUvaId = const Value.absent(),
                Value<int> numeroPesada = const Value.absent(),
                Value<int> unidadesEnPesada = const Value.absent(),
                Value<double> pesoBrutoKg = const Value.absent(),
                Value<double> taraAplicadaKg = const Value.absent(),
                Value<double> pesoNetoKg = const Value.absent(),
                Value<DateTime> fechaPesada = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PesadasRecepcionCompanion(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                recepcionUvaId: recepcionUvaId,
                numeroPesada: numeroPesada,
                unidadesEnPesada: unidadesEnPesada,
                pesoBrutoKg: pesoBrutoKg,
                taraAplicadaKg: taraAplicadaKg,
                pesoNetoKg: pesoNetoKg,
                fechaPesada: fechaPesada,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> syncStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isDeleted = const Value.absent(),
                required String recepcionUvaId,
                required int numeroPesada,
                required int unidadesEnPesada,
                required double pesoBrutoKg,
                Value<double> taraAplicadaKg = const Value.absent(),
                required double pesoNetoKg,
                required DateTime fechaPesada,
                Value<int> rowid = const Value.absent(),
              }) => PesadasRecepcionCompanion.insert(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                recepcionUvaId: recepcionUvaId,
                numeroPesada: numeroPesada,
                unidadesEnPesada: unidadesEnPesada,
                pesoBrutoKg: pesoBrutoKg,
                taraAplicadaKg: taraAplicadaKg,
                pesoNetoKg: pesoNetoKg,
                fechaPesada: fechaPesada,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PesadasRecepcionTable, PesadaRecepcionRow>(
                    table,
                  ),
                  $$PesadasRecepcionTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recepcionUvaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (recepcionUvaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.recepcionUvaId,
                        referencedTable: $$PesadasRecepcionTableReferences
                            ._recepcionUvaIdTable(db),
                        referencedColumn: $$PesadasRecepcionTableReferences
                            ._recepcionUvaIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PesadasRecepcionTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PesadasRecepcionTable,
      PesadaRecepcionRow,
      $$PesadasRecepcionTableFilterComposer,
      $$PesadasRecepcionTableOrderingComposer,
      $$PesadasRecepcionTableAnnotationComposer,
      $$PesadasRecepcionTableCreateCompanionBuilder,
      $$PesadasRecepcionTableUpdateCompanionBuilder,
      (PesadaRecepcionRow, $$PesadasRecepcionTableReferences),
      PesadaRecepcionRow,
      PrefetchHooks Function({bool recepcionUvaId})
    >;
typedef $$MedicionesFermentacionTableCreateCompanionBuilder =
    MedicionesFermentacionCompanion Function({
      required String id,
      Value<String> syncStatus,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isDeleted,
      required String loteVinoId,
      required String usuarioId,
      required DateTime fechaMedicion,
      required double temperaturaC,
      required double densidadGl,
      Value<bool> frioActivado,
      Value<double?> phLaboratorio,
      Value<double?> acidezTotalGl,
      Value<double?> acidezVolatilGl,
      Value<double?> azucarResidualGl,
      Value<String?> observaciones,
      Value<int> rowid,
    });
typedef $$MedicionesFermentacionTableUpdateCompanionBuilder =
    MedicionesFermentacionCompanion Function({
      Value<String> id,
      Value<String> syncStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> loteVinoId,
      Value<String> usuarioId,
      Value<DateTime> fechaMedicion,
      Value<double> temperaturaC,
      Value<double> densidadGl,
      Value<bool> frioActivado,
      Value<double?> phLaboratorio,
      Value<double?> acidezTotalGl,
      Value<double?> acidezVolatilGl,
      Value<double?> azucarResidualGl,
      Value<String?> observaciones,
      Value<int> rowid,
    });

final class $$MedicionesFermentacionTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MedicionesFermentacionTable,
          MedicionFermentacionRow
        > {
  $$MedicionesFermentacionTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LotesVinoTable _loteVinoIdTable(_$AppDatabase db) => db.lotesVino
      .createAlias('mediciones_fermentacion__lote_vino_id__lotes_vino__id');

  $$LotesVinoTableProcessedTableManager get loteVinoId {
    final $_column = $_itemColumn<String>('lote_vino_id')!;

    final manager = $$LotesVinoTableTableManager(
      $_db,
      $_db.lotesVino,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loteVinoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsuariosTable _usuarioIdTable(_$AppDatabase db) => db.usuarios
      .createAlias('mediciones_fermentacion__usuario_id__usuarios__id');

  $$UsuariosTableProcessedTableManager get usuarioId {
    final $_column = $_itemColumn<String>('usuario_id')!;

    final manager = $$UsuariosTableTableManager(
      $_db,
      $_db.usuarios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_usuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$AlertasOperativasTable, List<AlertaOperativaRow>>
  _alertasOperativasRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.alertasOperativas,
        aliasName: 'mediciones_fermentacion__id__alertas_operativas__medicion_fermentacion_id',
      );

  $$AlertasOperativasTableProcessedTableManager get alertasOperativasRefs {
    final manager =
        $$AlertasOperativasTableTableManager(
          $_db,
          $_db.alertasOperativas,
        ).filter(
          (f) => f.medicionFermentacionId.id.sqlEquals(
            $_itemColumn<String>('id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _alertasOperativasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MedicionesFermentacionTableFilterComposer
    extends Composer<_$AppDatabase, $MedicionesFermentacionTable> {
  $$MedicionesFermentacionTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaMedicion => $composableBuilder(
    column: $table.fechaMedicion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get temperaturaC => $composableBuilder(
    column: $table.temperaturaC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get densidadGl => $composableBuilder(
    column: $table.densidadGl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get frioActivado => $composableBuilder(
    column: $table.frioActivado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get phLaboratorio => $composableBuilder(
    column: $table.phLaboratorio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get acidezTotalGl => $composableBuilder(
    column: $table.acidezTotalGl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get acidezVolatilGl => $composableBuilder(
    column: $table.acidezVolatilGl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get azucarResidualGl => $composableBuilder(
    column: $table.azucarResidualGl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observaciones => $composableBuilder(
    column: $table.observaciones,
    builder: (column) => ColumnFilters(column),
  );

  $$LotesVinoTableFilterComposer get loteVinoId {
    final $$LotesVinoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableFilterComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableFilterComposer get usuarioId {
    final $$UsuariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableFilterComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> alertasOperativasRefs(
    Expression<bool> Function($$AlertasOperativasTableFilterComposer f) f,
  ) {
    final $$AlertasOperativasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.alertasOperativas,
      getReferencedColumn: (t) => t.medicionFermentacionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlertasOperativasTableFilterComposer(
            $db: $db,
            $table: $db.alertasOperativas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MedicionesFermentacionTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicionesFermentacionTable> {
  $$MedicionesFermentacionTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaMedicion => $composableBuilder(
    column: $table.fechaMedicion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get temperaturaC => $composableBuilder(
    column: $table.temperaturaC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get densidadGl => $composableBuilder(
    column: $table.densidadGl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get frioActivado => $composableBuilder(
    column: $table.frioActivado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get phLaboratorio => $composableBuilder(
    column: $table.phLaboratorio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get acidezTotalGl => $composableBuilder(
    column: $table.acidezTotalGl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get acidezVolatilGl => $composableBuilder(
    column: $table.acidezVolatilGl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get azucarResidualGl => $composableBuilder(
    column: $table.azucarResidualGl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observaciones => $composableBuilder(
    column: $table.observaciones,
    builder: (column) => ColumnOrderings(column),
  );

  $$LotesVinoTableOrderingComposer get loteVinoId {
    final $$LotesVinoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableOrderingComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableOrderingComposer get usuarioId {
    final $$UsuariosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableOrderingComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicionesFermentacionTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicionesFermentacionTable> {
  $$MedicionesFermentacionTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaMedicion => $composableBuilder(
    column: $table.fechaMedicion,
    builder: (column) => column,
  );

  GeneratedColumn<double> get temperaturaC => $composableBuilder(
    column: $table.temperaturaC,
    builder: (column) => column,
  );

  GeneratedColumn<double> get densidadGl => $composableBuilder(
    column: $table.densidadGl,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get frioActivado => $composableBuilder(
    column: $table.frioActivado,
    builder: (column) => column,
  );

  GeneratedColumn<double> get phLaboratorio => $composableBuilder(
    column: $table.phLaboratorio,
    builder: (column) => column,
  );

  GeneratedColumn<double> get acidezTotalGl => $composableBuilder(
    column: $table.acidezTotalGl,
    builder: (column) => column,
  );

  GeneratedColumn<double> get acidezVolatilGl => $composableBuilder(
    column: $table.acidezVolatilGl,
    builder: (column) => column,
  );

  GeneratedColumn<double> get azucarResidualGl => $composableBuilder(
    column: $table.azucarResidualGl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get observaciones => $composableBuilder(
    column: $table.observaciones,
    builder: (column) => column,
  );

  $$LotesVinoTableAnnotationComposer get loteVinoId {
    final $$LotesVinoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableAnnotationComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableAnnotationComposer get usuarioId {
    final $$UsuariosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableAnnotationComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> alertasOperativasRefs<T extends Object>(
    Expression<T> Function($$AlertasOperativasTableAnnotationComposer a) f,
  ) {
    final $$AlertasOperativasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.alertasOperativas,
          getReferencedColumn: (t) => t.medicionFermentacionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AlertasOperativasTableAnnotationComposer(
                $db: $db,
                $table: $db.alertasOperativas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MedicionesFermentacionTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicionesFermentacionTable,
          MedicionFermentacionRow,
          $$MedicionesFermentacionTableFilterComposer,
          $$MedicionesFermentacionTableOrderingComposer,
          $$MedicionesFermentacionTableAnnotationComposer,
          $$MedicionesFermentacionTableCreateCompanionBuilder,
          $$MedicionesFermentacionTableUpdateCompanionBuilder,
          (MedicionFermentacionRow, $$MedicionesFermentacionTableReferences),
          MedicionFermentacionRow,
          PrefetchHooks Function({
            bool loteVinoId,
            bool usuarioId,
            bool alertasOperativasRefs,
          })
        > {
  $$MedicionesFermentacionTableTableManager(
    _$AppDatabase db,
    $MedicionesFermentacionTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicionesFermentacionTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MedicionesFermentacionTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MedicionesFermentacionTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> loteVinoId = const Value.absent(),
                Value<String> usuarioId = const Value.absent(),
                Value<DateTime> fechaMedicion = const Value.absent(),
                Value<double> temperaturaC = const Value.absent(),
                Value<double> densidadGl = const Value.absent(),
                Value<bool> frioActivado = const Value.absent(),
                Value<double?> phLaboratorio = const Value.absent(),
                Value<double?> acidezTotalGl = const Value.absent(),
                Value<double?> acidezVolatilGl = const Value.absent(),
                Value<double?> azucarResidualGl = const Value.absent(),
                Value<String?> observaciones = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicionesFermentacionCompanion(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                loteVinoId: loteVinoId,
                usuarioId: usuarioId,
                fechaMedicion: fechaMedicion,
                temperaturaC: temperaturaC,
                densidadGl: densidadGl,
                frioActivado: frioActivado,
                phLaboratorio: phLaboratorio,
                acidezTotalGl: acidezTotalGl,
                acidezVolatilGl: acidezVolatilGl,
                azucarResidualGl: azucarResidualGl,
                observaciones: observaciones,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> syncStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isDeleted = const Value.absent(),
                required String loteVinoId,
                required String usuarioId,
                required DateTime fechaMedicion,
                required double temperaturaC,
                required double densidadGl,
                Value<bool> frioActivado = const Value.absent(),
                Value<double?> phLaboratorio = const Value.absent(),
                Value<double?> acidezTotalGl = const Value.absent(),
                Value<double?> acidezVolatilGl = const Value.absent(),
                Value<double?> azucarResidualGl = const Value.absent(),
                Value<String?> observaciones = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicionesFermentacionCompanion.insert(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                loteVinoId: loteVinoId,
                usuarioId: usuarioId,
                fechaMedicion: fechaMedicion,
                temperaturaC: temperaturaC,
                densidadGl: densidadGl,
                frioActivado: frioActivado,
                phLaboratorio: phLaboratorio,
                acidezTotalGl: acidezTotalGl,
                acidezVolatilGl: acidezVolatilGl,
                azucarResidualGl: azucarResidualGl,
                observaciones: observaciones,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MedicionesFermentacionTable,
                    MedicionFermentacionRow
                  >(table),
                  $$MedicionesFermentacionTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                loteVinoId = false,
                usuarioId = false,
                alertasOperativasRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (alertasOperativasRefs) db.alertasOperativas,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (loteVinoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.loteVinoId,
                            referencedTable:
                                $$MedicionesFermentacionTableReferences
                                    ._loteVinoIdTable(db),
                            referencedColumn:
                                $$MedicionesFermentacionTableReferences
                                    ._loteVinoIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (usuarioId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.usuarioId,
                            referencedTable:
                                $$MedicionesFermentacionTableReferences
                                    ._usuarioIdTable(db),
                            referencedColumn:
                                $$MedicionesFermentacionTableReferences
                                    ._usuarioIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (alertasOperativasRefs)
                        await $_getPrefetchedDataByColumns<
                          MedicionFermentacionRow,
                          $MedicionesFermentacionTable,
                          AlertaOperativaRow,
                          $AlertasOperativasTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$MedicionesFermentacionTableReferences
                                  ._alertasOperativasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MedicionesFermentacionTableReferences(
                                db,
                                table,
                                p0,
                              ).alertasOperativasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'medicion_fermentacion_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MedicionesFermentacionTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicionesFermentacionTable,
      MedicionFermentacionRow,
      $$MedicionesFermentacionTableFilterComposer,
      $$MedicionesFermentacionTableOrderingComposer,
      $$MedicionesFermentacionTableAnnotationComposer,
      $$MedicionesFermentacionTableCreateCompanionBuilder,
      $$MedicionesFermentacionTableUpdateCompanionBuilder,
      (MedicionFermentacionRow, $$MedicionesFermentacionTableReferences),
      MedicionFermentacionRow,
      PrefetchHooks Function({
        bool loteVinoId,
        bool usuarioId,
        bool alertasOperativasRefs,
      })
    >;
typedef $$TrasiegosMovimientosTableCreateCompanionBuilder =
    TrasiegosMovimientosCompanion Function({
      required String id,
      Value<String> syncStatus,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isDeleted,
      required String loteVinoOrigenId,
      Value<String?> loteVinoDestinoId,
      required String recipienteOrigenId,
      required String recipienteDestinoId,
      required String usuarioId,
      required String tipoOperacion,
      required DateTime fechaMovimiento,
      required double volumenTrasegadoLitros,
      Value<double> mermaLitros,
      Value<double?> porcentajeCorte,
      required String motivoOperacion,
      Value<int> rowid,
    });
typedef $$TrasiegosMovimientosTableUpdateCompanionBuilder =
    TrasiegosMovimientosCompanion Function({
      Value<String> id,
      Value<String> syncStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> loteVinoOrigenId,
      Value<String?> loteVinoDestinoId,
      Value<String> recipienteOrigenId,
      Value<String> recipienteDestinoId,
      Value<String> usuarioId,
      Value<String> tipoOperacion,
      Value<DateTime> fechaMovimiento,
      Value<double> volumenTrasegadoLitros,
      Value<double> mermaLitros,
      Value<double?> porcentajeCorte,
      Value<String> motivoOperacion,
      Value<int> rowid,
    });

final class $$TrasiegosMovimientosTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TrasiegosMovimientosTable,
          TrasiegoMovimientoRow
        > {
  $$TrasiegosMovimientosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LotesVinoTable _loteVinoOrigenIdTable(_$AppDatabase db) =>
      db.lotesVino.createAlias(
        'trasiegos_movimientos__lote_vino_origen_id__lotes_vino__id',
      );

  $$LotesVinoTableProcessedTableManager get loteVinoOrigenId {
    final $_column = $_itemColumn<String>('lote_vino_origen_id')!;

    final manager = $$LotesVinoTableTableManager(
      $_db,
      $_db.lotesVino,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loteVinoOrigenIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LotesVinoTable _loteVinoDestinoIdTable(_$AppDatabase db) =>
      db.lotesVino.createAlias(
        'trasiegos_movimientos__lote_vino_destino_id__lotes_vino__id',
      );

  $$LotesVinoTableProcessedTableManager? get loteVinoDestinoId {
    final $_column = $_itemColumn<String>('lote_vino_destino_id');
    if ($_column == null) return null;
    final manager = $$LotesVinoTableTableManager(
      $_db,
      $_db.lotesVino,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loteVinoDestinoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RecipientesTable _recipienteOrigenIdTable(_$AppDatabase db) =>
      db.recipientes.createAlias(
        'trasiegos_movimientos__recipiente_origen_id__recipientes__id',
      );

  $$RecipientesTableProcessedTableManager get recipienteOrigenId {
    final $_column = $_itemColumn<String>('recipiente_origen_id')!;

    final manager = $$RecipientesTableTableManager(
      $_db,
      $_db.recipientes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipienteOrigenIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RecipientesTable _recipienteDestinoIdTable(_$AppDatabase db) =>
      db.recipientes.createAlias(
        'trasiegos_movimientos__recipiente_destino_id__recipientes__id',
      );

  $$RecipientesTableProcessedTableManager get recipienteDestinoId {
    final $_column = $_itemColumn<String>('recipiente_destino_id')!;

    final manager = $$RecipientesTableTableManager(
      $_db,
      $_db.recipientes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipienteDestinoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsuariosTable _usuarioIdTable(_$AppDatabase db) => db.usuarios
      .createAlias('trasiegos_movimientos__usuario_id__usuarios__id');

  $$UsuariosTableProcessedTableManager get usuarioId {
    final $_column = $_itemColumn<String>('usuario_id')!;

    final manager = $$UsuariosTableTableManager(
      $_db,
      $_db.usuarios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_usuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TrasiegosMovimientosTableFilterComposer
    extends Composer<_$AppDatabase, $TrasiegosMovimientosTable> {
  $$TrasiegosMovimientosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoOperacion => $composableBuilder(
    column: $table.tipoOperacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaMovimiento => $composableBuilder(
    column: $table.fechaMovimiento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volumenTrasegadoLitros => $composableBuilder(
    column: $table.volumenTrasegadoLitros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get mermaLitros => $composableBuilder(
    column: $table.mermaLitros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get porcentajeCorte => $composableBuilder(
    column: $table.porcentajeCorte,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivoOperacion => $composableBuilder(
    column: $table.motivoOperacion,
    builder: (column) => ColumnFilters(column),
  );

  $$LotesVinoTableFilterComposer get loteVinoOrigenId {
    final $$LotesVinoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoOrigenId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableFilterComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LotesVinoTableFilterComposer get loteVinoDestinoId {
    final $$LotesVinoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoDestinoId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableFilterComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipientesTableFilterComposer get recipienteOrigenId {
    final $$RecipientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipienteOrigenId,
      referencedTable: $db.recipientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipientesTableFilterComposer(
            $db: $db,
            $table: $db.recipientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipientesTableFilterComposer get recipienteDestinoId {
    final $$RecipientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipienteDestinoId,
      referencedTable: $db.recipientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipientesTableFilterComposer(
            $db: $db,
            $table: $db.recipientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableFilterComposer get usuarioId {
    final $$UsuariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableFilterComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrasiegosMovimientosTableOrderingComposer
    extends Composer<_$AppDatabase, $TrasiegosMovimientosTable> {
  $$TrasiegosMovimientosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoOperacion => $composableBuilder(
    column: $table.tipoOperacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaMovimiento => $composableBuilder(
    column: $table.fechaMovimiento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volumenTrasegadoLitros => $composableBuilder(
    column: $table.volumenTrasegadoLitros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get mermaLitros => $composableBuilder(
    column: $table.mermaLitros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get porcentajeCorte => $composableBuilder(
    column: $table.porcentajeCorte,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivoOperacion => $composableBuilder(
    column: $table.motivoOperacion,
    builder: (column) => ColumnOrderings(column),
  );

  $$LotesVinoTableOrderingComposer get loteVinoOrigenId {
    final $$LotesVinoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoOrigenId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableOrderingComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LotesVinoTableOrderingComposer get loteVinoDestinoId {
    final $$LotesVinoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoDestinoId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableOrderingComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipientesTableOrderingComposer get recipienteOrigenId {
    final $$RecipientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipienteOrigenId,
      referencedTable: $db.recipientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipientesTableOrderingComposer(
            $db: $db,
            $table: $db.recipientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipientesTableOrderingComposer get recipienteDestinoId {
    final $$RecipientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipienteDestinoId,
      referencedTable: $db.recipientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipientesTableOrderingComposer(
            $db: $db,
            $table: $db.recipientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableOrderingComposer get usuarioId {
    final $$UsuariosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableOrderingComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrasiegosMovimientosTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrasiegosMovimientosTable> {
  $$TrasiegosMovimientosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get tipoOperacion => $composableBuilder(
    column: $table.tipoOperacion,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaMovimiento => $composableBuilder(
    column: $table.fechaMovimiento,
    builder: (column) => column,
  );

  GeneratedColumn<double> get volumenTrasegadoLitros => $composableBuilder(
    column: $table.volumenTrasegadoLitros,
    builder: (column) => column,
  );

  GeneratedColumn<double> get mermaLitros => $composableBuilder(
    column: $table.mermaLitros,
    builder: (column) => column,
  );

  GeneratedColumn<double> get porcentajeCorte => $composableBuilder(
    column: $table.porcentajeCorte,
    builder: (column) => column,
  );

  GeneratedColumn<String> get motivoOperacion => $composableBuilder(
    column: $table.motivoOperacion,
    builder: (column) => column,
  );

  $$LotesVinoTableAnnotationComposer get loteVinoOrigenId {
    final $$LotesVinoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoOrigenId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableAnnotationComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LotesVinoTableAnnotationComposer get loteVinoDestinoId {
    final $$LotesVinoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoDestinoId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableAnnotationComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipientesTableAnnotationComposer get recipienteOrigenId {
    final $$RecipientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipienteOrigenId,
      referencedTable: $db.recipientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipientesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipientesTableAnnotationComposer get recipienteDestinoId {
    final $$RecipientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipienteDestinoId,
      referencedTable: $db.recipientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipientesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableAnnotationComposer get usuarioId {
    final $$UsuariosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableAnnotationComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrasiegosMovimientosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrasiegosMovimientosTable,
          TrasiegoMovimientoRow,
          $$TrasiegosMovimientosTableFilterComposer,
          $$TrasiegosMovimientosTableOrderingComposer,
          $$TrasiegosMovimientosTableAnnotationComposer,
          $$TrasiegosMovimientosTableCreateCompanionBuilder,
          $$TrasiegosMovimientosTableUpdateCompanionBuilder,
          (TrasiegoMovimientoRow, $$TrasiegosMovimientosTableReferences),
          TrasiegoMovimientoRow,
          PrefetchHooks Function({
            bool loteVinoOrigenId,
            bool loteVinoDestinoId,
            bool recipienteOrigenId,
            bool recipienteDestinoId,
            bool usuarioId,
          })
        > {
  $$TrasiegosMovimientosTableTableManager(
    _$AppDatabase db,
    $TrasiegosMovimientosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrasiegosMovimientosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrasiegosMovimientosTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TrasiegosMovimientosTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> loteVinoOrigenId = const Value.absent(),
                Value<String?> loteVinoDestinoId = const Value.absent(),
                Value<String> recipienteOrigenId = const Value.absent(),
                Value<String> recipienteDestinoId = const Value.absent(),
                Value<String> usuarioId = const Value.absent(),
                Value<String> tipoOperacion = const Value.absent(),
                Value<DateTime> fechaMovimiento = const Value.absent(),
                Value<double> volumenTrasegadoLitros = const Value.absent(),
                Value<double> mermaLitros = const Value.absent(),
                Value<double?> porcentajeCorte = const Value.absent(),
                Value<String> motivoOperacion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrasiegosMovimientosCompanion(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                loteVinoOrigenId: loteVinoOrigenId,
                loteVinoDestinoId: loteVinoDestinoId,
                recipienteOrigenId: recipienteOrigenId,
                recipienteDestinoId: recipienteDestinoId,
                usuarioId: usuarioId,
                tipoOperacion: tipoOperacion,
                fechaMovimiento: fechaMovimiento,
                volumenTrasegadoLitros: volumenTrasegadoLitros,
                mermaLitros: mermaLitros,
                porcentajeCorte: porcentajeCorte,
                motivoOperacion: motivoOperacion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> syncStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isDeleted = const Value.absent(),
                required String loteVinoOrigenId,
                Value<String?> loteVinoDestinoId = const Value.absent(),
                required String recipienteOrigenId,
                required String recipienteDestinoId,
                required String usuarioId,
                required String tipoOperacion,
                required DateTime fechaMovimiento,
                required double volumenTrasegadoLitros,
                Value<double> mermaLitros = const Value.absent(),
                Value<double?> porcentajeCorte = const Value.absent(),
                required String motivoOperacion,
                Value<int> rowid = const Value.absent(),
              }) => TrasiegosMovimientosCompanion.insert(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                loteVinoOrigenId: loteVinoOrigenId,
                loteVinoDestinoId: loteVinoDestinoId,
                recipienteOrigenId: recipienteOrigenId,
                recipienteDestinoId: recipienteDestinoId,
                usuarioId: usuarioId,
                tipoOperacion: tipoOperacion,
                fechaMovimiento: fechaMovimiento,
                volumenTrasegadoLitros: volumenTrasegadoLitros,
                mermaLitros: mermaLitros,
                porcentajeCorte: porcentajeCorte,
                motivoOperacion: motivoOperacion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $TrasiegosMovimientosTable,
                    TrasiegoMovimientoRow
                  >(table),
                  $$TrasiegosMovimientosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                loteVinoOrigenId = false,
                loteVinoDestinoId = false,
                recipienteOrigenId = false,
                recipienteDestinoId = false,
                usuarioId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (loteVinoOrigenId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.loteVinoOrigenId,
                            referencedTable:
                                $$TrasiegosMovimientosTableReferences
                                    ._loteVinoOrigenIdTable(db),
                            referencedColumn:
                                $$TrasiegosMovimientosTableReferences
                                    ._loteVinoOrigenIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (loteVinoDestinoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.loteVinoDestinoId,
                            referencedTable:
                                $$TrasiegosMovimientosTableReferences
                                    ._loteVinoDestinoIdTable(db),
                            referencedColumn:
                                $$TrasiegosMovimientosTableReferences
                                    ._loteVinoDestinoIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (recipienteOrigenId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.recipienteOrigenId,
                            referencedTable:
                                $$TrasiegosMovimientosTableReferences
                                    ._recipienteOrigenIdTable(db),
                            referencedColumn:
                                $$TrasiegosMovimientosTableReferences
                                    ._recipienteOrigenIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (recipienteDestinoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.recipienteDestinoId,
                            referencedTable:
                                $$TrasiegosMovimientosTableReferences
                                    ._recipienteDestinoIdTable(db),
                            referencedColumn:
                                $$TrasiegosMovimientosTableReferences
                                    ._recipienteDestinoIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (usuarioId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.usuarioId,
                            referencedTable:
                                $$TrasiegosMovimientosTableReferences
                                    ._usuarioIdTable(db),
                            referencedColumn:
                                $$TrasiegosMovimientosTableReferences
                                    ._usuarioIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$TrasiegosMovimientosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrasiegosMovimientosTable,
      TrasiegoMovimientoRow,
      $$TrasiegosMovimientosTableFilterComposer,
      $$TrasiegosMovimientosTableOrderingComposer,
      $$TrasiegosMovimientosTableAnnotationComposer,
      $$TrasiegosMovimientosTableCreateCompanionBuilder,
      $$TrasiegosMovimientosTableUpdateCompanionBuilder,
      (TrasiegoMovimientoRow, $$TrasiegosMovimientosTableReferences),
      TrasiegoMovimientoRow,
      PrefetchHooks Function({
        bool loteVinoOrigenId,
        bool loteVinoDestinoId,
        bool recipienteOrigenId,
        bool recipienteDestinoId,
        bool usuarioId,
      })
    >;
typedef $$OrdenesEmbotelladoTableCreateCompanionBuilder =
    OrdenesEmbotelladoCompanion Function({
      required String id,
      Value<String> syncStatus,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isDeleted,
      required String loteVinoId,
      required String usuarioId,
      required String codigoLoteEmbotellado,
      required DateTime fechaEmbotellado,
      required double volumenEnvasadoLitros,
      required int botellasProducidas,
      Value<int> mermaBotellas,
      Value<int> mermaCorchos,
      required double gradoAlcoholicoFinal,
      required double phFinal,
      required double acidezTotalFinalGl,
      required double acidezVolatilFinalGl,
      required double azucarResidualFinalGl,
      required double so2LibreFinalMgl,
      required double so2TotalFinalMgl,
      Value<int> rowid,
    });
typedef $$OrdenesEmbotelladoTableUpdateCompanionBuilder =
    OrdenesEmbotelladoCompanion Function({
      Value<String> id,
      Value<String> syncStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> loteVinoId,
      Value<String> usuarioId,
      Value<String> codigoLoteEmbotellado,
      Value<DateTime> fechaEmbotellado,
      Value<double> volumenEnvasadoLitros,
      Value<int> botellasProducidas,
      Value<int> mermaBotellas,
      Value<int> mermaCorchos,
      Value<double> gradoAlcoholicoFinal,
      Value<double> phFinal,
      Value<double> acidezTotalFinalGl,
      Value<double> acidezVolatilFinalGl,
      Value<double> azucarResidualFinalGl,
      Value<double> so2LibreFinalMgl,
      Value<double> so2TotalFinalMgl,
      Value<int> rowid,
    });

final class $$OrdenesEmbotelladoTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $OrdenesEmbotelladoTable,
          OrdenEmbotelladoRow
        > {
  $$OrdenesEmbotelladoTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LotesVinoTable _loteVinoIdTable(_$AppDatabase db) => db.lotesVino
      .createAlias('ordenes_embotellado__lote_vino_id__lotes_vino__id');

  $$LotesVinoTableProcessedTableManager get loteVinoId {
    final $_column = $_itemColumn<String>('lote_vino_id')!;

    final manager = $$LotesVinoTableTableManager(
      $_db,
      $_db.lotesVino,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loteVinoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsuariosTable _usuarioIdTable(_$AppDatabase db) =>
      db.usuarios.createAlias('ordenes_embotellado__usuario_id__usuarios__id');

  $$UsuariosTableProcessedTableManager get usuarioId {
    final $_column = $_itemColumn<String>('usuario_id')!;

    final manager = $$UsuariosTableTableManager(
      $_db,
      $_db.usuarios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_usuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $MovimientosInventarioTable,
    List<MovimientoInventarioRow>
  >
  _movimientosInventarioRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.movimientosInventario,
    aliasName:
        'ordenes_embotellado__id__movimientos_inventario__orden_embotellado_id',
  );

  $$MovimientosInventarioTableProcessedTableManager
  get movimientosInventarioRefs {
    final manager =
        $$MovimientosInventarioTableTableManager(
          $_db,
          $_db.movimientosInventario,
        ).filter(
          (f) => f.ordenEmbotelladoId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _movimientosInventarioRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$OrdenesEmbotelladoTableFilterComposer
    extends Composer<_$AppDatabase, $OrdenesEmbotelladoTable> {
  $$OrdenesEmbotelladoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codigoLoteEmbotellado => $composableBuilder(
    column: $table.codigoLoteEmbotellado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaEmbotellado => $composableBuilder(
    column: $table.fechaEmbotellado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volumenEnvasadoLitros => $composableBuilder(
    column: $table.volumenEnvasadoLitros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get botellasProducidas => $composableBuilder(
    column: $table.botellasProducidas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mermaBotellas => $composableBuilder(
    column: $table.mermaBotellas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mermaCorchos => $composableBuilder(
    column: $table.mermaCorchos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gradoAlcoholicoFinal => $composableBuilder(
    column: $table.gradoAlcoholicoFinal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get phFinal => $composableBuilder(
    column: $table.phFinal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get acidezTotalFinalGl => $composableBuilder(
    column: $table.acidezTotalFinalGl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get acidezVolatilFinalGl => $composableBuilder(
    column: $table.acidezVolatilFinalGl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get azucarResidualFinalGl => $composableBuilder(
    column: $table.azucarResidualFinalGl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get so2LibreFinalMgl => $composableBuilder(
    column: $table.so2LibreFinalMgl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get so2TotalFinalMgl => $composableBuilder(
    column: $table.so2TotalFinalMgl,
    builder: (column) => ColumnFilters(column),
  );

  $$LotesVinoTableFilterComposer get loteVinoId {
    final $$LotesVinoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableFilterComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableFilterComposer get usuarioId {
    final $$UsuariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableFilterComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> movimientosInventarioRefs(
    Expression<bool> Function($$MovimientosInventarioTableFilterComposer f) f,
  ) {
    final $$MovimientosInventarioTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.movimientosInventario,
          getReferencedColumn: (t) => t.ordenEmbotelladoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MovimientosInventarioTableFilterComposer(
                $db: $db,
                $table: $db.movimientosInventario,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$OrdenesEmbotelladoTableOrderingComposer
    extends Composer<_$AppDatabase, $OrdenesEmbotelladoTable> {
  $$OrdenesEmbotelladoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigoLoteEmbotellado => $composableBuilder(
    column: $table.codigoLoteEmbotellado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaEmbotellado => $composableBuilder(
    column: $table.fechaEmbotellado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volumenEnvasadoLitros => $composableBuilder(
    column: $table.volumenEnvasadoLitros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get botellasProducidas => $composableBuilder(
    column: $table.botellasProducidas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mermaBotellas => $composableBuilder(
    column: $table.mermaBotellas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mermaCorchos => $composableBuilder(
    column: $table.mermaCorchos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gradoAlcoholicoFinal => $composableBuilder(
    column: $table.gradoAlcoholicoFinal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get phFinal => $composableBuilder(
    column: $table.phFinal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get acidezTotalFinalGl => $composableBuilder(
    column: $table.acidezTotalFinalGl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get acidezVolatilFinalGl => $composableBuilder(
    column: $table.acidezVolatilFinalGl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get azucarResidualFinalGl => $composableBuilder(
    column: $table.azucarResidualFinalGl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get so2LibreFinalMgl => $composableBuilder(
    column: $table.so2LibreFinalMgl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get so2TotalFinalMgl => $composableBuilder(
    column: $table.so2TotalFinalMgl,
    builder: (column) => ColumnOrderings(column),
  );

  $$LotesVinoTableOrderingComposer get loteVinoId {
    final $$LotesVinoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableOrderingComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableOrderingComposer get usuarioId {
    final $$UsuariosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableOrderingComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrdenesEmbotelladoTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrdenesEmbotelladoTable> {
  $$OrdenesEmbotelladoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get codigoLoteEmbotellado => $composableBuilder(
    column: $table.codigoLoteEmbotellado,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaEmbotellado => $composableBuilder(
    column: $table.fechaEmbotellado,
    builder: (column) => column,
  );

  GeneratedColumn<double> get volumenEnvasadoLitros => $composableBuilder(
    column: $table.volumenEnvasadoLitros,
    builder: (column) => column,
  );

  GeneratedColumn<int> get botellasProducidas => $composableBuilder(
    column: $table.botellasProducidas,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mermaBotellas => $composableBuilder(
    column: $table.mermaBotellas,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mermaCorchos => $composableBuilder(
    column: $table.mermaCorchos,
    builder: (column) => column,
  );

  GeneratedColumn<double> get gradoAlcoholicoFinal => $composableBuilder(
    column: $table.gradoAlcoholicoFinal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get phFinal =>
      $composableBuilder(column: $table.phFinal, builder: (column) => column);

  GeneratedColumn<double> get acidezTotalFinalGl => $composableBuilder(
    column: $table.acidezTotalFinalGl,
    builder: (column) => column,
  );

  GeneratedColumn<double> get acidezVolatilFinalGl => $composableBuilder(
    column: $table.acidezVolatilFinalGl,
    builder: (column) => column,
  );

  GeneratedColumn<double> get azucarResidualFinalGl => $composableBuilder(
    column: $table.azucarResidualFinalGl,
    builder: (column) => column,
  );

  GeneratedColumn<double> get so2LibreFinalMgl => $composableBuilder(
    column: $table.so2LibreFinalMgl,
    builder: (column) => column,
  );

  GeneratedColumn<double> get so2TotalFinalMgl => $composableBuilder(
    column: $table.so2TotalFinalMgl,
    builder: (column) => column,
  );

  $$LotesVinoTableAnnotationComposer get loteVinoId {
    final $$LotesVinoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableAnnotationComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableAnnotationComposer get usuarioId {
    final $$UsuariosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableAnnotationComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> movimientosInventarioRefs<T extends Object>(
    Expression<T> Function($$MovimientosInventarioTableAnnotationComposer a) f,
  ) {
    final $$MovimientosInventarioTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.movimientosInventario,
          getReferencedColumn: (t) => t.ordenEmbotelladoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MovimientosInventarioTableAnnotationComposer(
                $db: $db,
                $table: $db.movimientosInventario,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$OrdenesEmbotelladoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrdenesEmbotelladoTable,
          OrdenEmbotelladoRow,
          $$OrdenesEmbotelladoTableFilterComposer,
          $$OrdenesEmbotelladoTableOrderingComposer,
          $$OrdenesEmbotelladoTableAnnotationComposer,
          $$OrdenesEmbotelladoTableCreateCompanionBuilder,
          $$OrdenesEmbotelladoTableUpdateCompanionBuilder,
          (OrdenEmbotelladoRow, $$OrdenesEmbotelladoTableReferences),
          OrdenEmbotelladoRow,
          PrefetchHooks Function({
            bool loteVinoId,
            bool usuarioId,
            bool movimientosInventarioRefs,
          })
        > {
  $$OrdenesEmbotelladoTableTableManager(
    _$AppDatabase db,
    $OrdenesEmbotelladoTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrdenesEmbotelladoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrdenesEmbotelladoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrdenesEmbotelladoTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> loteVinoId = const Value.absent(),
                Value<String> usuarioId = const Value.absent(),
                Value<String> codigoLoteEmbotellado = const Value.absent(),
                Value<DateTime> fechaEmbotellado = const Value.absent(),
                Value<double> volumenEnvasadoLitros = const Value.absent(),
                Value<int> botellasProducidas = const Value.absent(),
                Value<int> mermaBotellas = const Value.absent(),
                Value<int> mermaCorchos = const Value.absent(),
                Value<double> gradoAlcoholicoFinal = const Value.absent(),
                Value<double> phFinal = const Value.absent(),
                Value<double> acidezTotalFinalGl = const Value.absent(),
                Value<double> acidezVolatilFinalGl = const Value.absent(),
                Value<double> azucarResidualFinalGl = const Value.absent(),
                Value<double> so2LibreFinalMgl = const Value.absent(),
                Value<double> so2TotalFinalMgl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrdenesEmbotelladoCompanion(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                loteVinoId: loteVinoId,
                usuarioId: usuarioId,
                codigoLoteEmbotellado: codigoLoteEmbotellado,
                fechaEmbotellado: fechaEmbotellado,
                volumenEnvasadoLitros: volumenEnvasadoLitros,
                botellasProducidas: botellasProducidas,
                mermaBotellas: mermaBotellas,
                mermaCorchos: mermaCorchos,
                gradoAlcoholicoFinal: gradoAlcoholicoFinal,
                phFinal: phFinal,
                acidezTotalFinalGl: acidezTotalFinalGl,
                acidezVolatilFinalGl: acidezVolatilFinalGl,
                azucarResidualFinalGl: azucarResidualFinalGl,
                so2LibreFinalMgl: so2LibreFinalMgl,
                so2TotalFinalMgl: so2TotalFinalMgl,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> syncStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isDeleted = const Value.absent(),
                required String loteVinoId,
                required String usuarioId,
                required String codigoLoteEmbotellado,
                required DateTime fechaEmbotellado,
                required double volumenEnvasadoLitros,
                required int botellasProducidas,
                Value<int> mermaBotellas = const Value.absent(),
                Value<int> mermaCorchos = const Value.absent(),
                required double gradoAlcoholicoFinal,
                required double phFinal,
                required double acidezTotalFinalGl,
                required double acidezVolatilFinalGl,
                required double azucarResidualFinalGl,
                required double so2LibreFinalMgl,
                required double so2TotalFinalMgl,
                Value<int> rowid = const Value.absent(),
              }) => OrdenesEmbotelladoCompanion.insert(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                loteVinoId: loteVinoId,
                usuarioId: usuarioId,
                codigoLoteEmbotellado: codigoLoteEmbotellado,
                fechaEmbotellado: fechaEmbotellado,
                volumenEnvasadoLitros: volumenEnvasadoLitros,
                botellasProducidas: botellasProducidas,
                mermaBotellas: mermaBotellas,
                mermaCorchos: mermaCorchos,
                gradoAlcoholicoFinal: gradoAlcoholicoFinal,
                phFinal: phFinal,
                acidezTotalFinalGl: acidezTotalFinalGl,
                acidezVolatilFinalGl: acidezVolatilFinalGl,
                azucarResidualFinalGl: azucarResidualFinalGl,
                so2LibreFinalMgl: so2LibreFinalMgl,
                so2TotalFinalMgl: so2TotalFinalMgl,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OrdenesEmbotelladoTable, OrdenEmbotelladoRow>(
                    table,
                  ),
                  $$OrdenesEmbotelladoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                loteVinoId = false,
                usuarioId = false,
                movimientosInventarioRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (movimientosInventarioRefs) db.movimientosInventario,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (loteVinoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.loteVinoId,
                            referencedTable: $$OrdenesEmbotelladoTableReferences
                                ._loteVinoIdTable(db),
                            referencedColumn:
                                $$OrdenesEmbotelladoTableReferences
                                    ._loteVinoIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (usuarioId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.usuarioId,
                            referencedTable: $$OrdenesEmbotelladoTableReferences
                                ._usuarioIdTable(db),
                            referencedColumn:
                                $$OrdenesEmbotelladoTableReferences
                                    ._usuarioIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (movimientosInventarioRefs)
                        await $_getPrefetchedDataByColumns<
                          OrdenEmbotelladoRow,
                          $OrdenesEmbotelladoTable,
                          MovimientoInventarioRow,
                          $MovimientosInventarioTable
                        >(
                          currentTable: table,
                          referencedTable: $$OrdenesEmbotelladoTableReferences
                              ._movimientosInventarioRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrdenesEmbotelladoTableReferences(
                                db,
                                table,
                                p0,
                              ).movimientosInventarioRefs,
                          currentColumn: 'id',
                          referencedColumn: 'orden_embotellado_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$OrdenesEmbotelladoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrdenesEmbotelladoTable,
      OrdenEmbotelladoRow,
      $$OrdenesEmbotelladoTableFilterComposer,
      $$OrdenesEmbotelladoTableOrderingComposer,
      $$OrdenesEmbotelladoTableAnnotationComposer,
      $$OrdenesEmbotelladoTableCreateCompanionBuilder,
      $$OrdenesEmbotelladoTableUpdateCompanionBuilder,
      (OrdenEmbotelladoRow, $$OrdenesEmbotelladoTableReferences),
      OrdenEmbotelladoRow,
      PrefetchHooks Function({
        bool loteVinoId,
        bool usuarioId,
        bool movimientosInventarioRefs,
      })
    >;
typedef $$InsumosCatalogoTableCreateCompanionBuilder =
    InsumosCatalogoCompanion Function({
      required String id,
      Value<String> syncStatus,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isDeleted,
      required String nombreInsumo,
      required String categoria,
      required String unidadBase,
      Value<double> stockMinimoAlerta,
      Value<double> saldoActualCalculado,
      Value<int> rowid,
    });
typedef $$InsumosCatalogoTableUpdateCompanionBuilder =
    InsumosCatalogoCompanion Function({
      Value<String> id,
      Value<String> syncStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> nombreInsumo,
      Value<String> categoria,
      Value<String> unidadBase,
      Value<double> stockMinimoAlerta,
      Value<double> saldoActualCalculado,
      Value<int> rowid,
    });

final class $$InsumosCatalogoTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $InsumosCatalogoTable,
          InsumoCatalogoRow
        > {
  $$InsumosCatalogoTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$LotesInsumoTable, List<LoteInsumoRow>>
  _lotesInsumoRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.lotesInsumo,
    aliasName: 'insumos_catalogo__id__lotes_insumo__insumo_catalogo_id',
  );

  $$LotesInsumoTableProcessedTableManager get lotesInsumoRefs {
    final manager = $$LotesInsumoTableTableManager($_db, $_db.lotesInsumo)
        .filter(
          (f) => f.insumoCatalogoId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_lotesInsumoRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$InsumosCatalogoTableFilterComposer
    extends Composer<_$AppDatabase, $InsumosCatalogoTable> {
  $$InsumosCatalogoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombreInsumo => $composableBuilder(
    column: $table.nombreInsumo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unidadBase => $composableBuilder(
    column: $table.unidadBase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stockMinimoAlerta => $composableBuilder(
    column: $table.stockMinimoAlerta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get saldoActualCalculado => $composableBuilder(
    column: $table.saldoActualCalculado,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> lotesInsumoRefs(
    Expression<bool> Function($$LotesInsumoTableFilterComposer f) f,
  ) {
    final $$LotesInsumoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lotesInsumo,
      getReferencedColumn: (t) => t.insumoCatalogoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesInsumoTableFilterComposer(
            $db: $db,
            $table: $db.lotesInsumo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$InsumosCatalogoTableOrderingComposer
    extends Composer<_$AppDatabase, $InsumosCatalogoTable> {
  $$InsumosCatalogoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombreInsumo => $composableBuilder(
    column: $table.nombreInsumo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unidadBase => $composableBuilder(
    column: $table.unidadBase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stockMinimoAlerta => $composableBuilder(
    column: $table.stockMinimoAlerta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get saldoActualCalculado => $composableBuilder(
    column: $table.saldoActualCalculado,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InsumosCatalogoTableAnnotationComposer
    extends Composer<_$AppDatabase, $InsumosCatalogoTable> {
  $$InsumosCatalogoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get nombreInsumo => $composableBuilder(
    column: $table.nombreInsumo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoria =>
      $composableBuilder(column: $table.categoria, builder: (column) => column);

  GeneratedColumn<String> get unidadBase => $composableBuilder(
    column: $table.unidadBase,
    builder: (column) => column,
  );

  GeneratedColumn<double> get stockMinimoAlerta => $composableBuilder(
    column: $table.stockMinimoAlerta,
    builder: (column) => column,
  );

  GeneratedColumn<double> get saldoActualCalculado => $composableBuilder(
    column: $table.saldoActualCalculado,
    builder: (column) => column,
  );

  Expression<T> lotesInsumoRefs<T extends Object>(
    Expression<T> Function($$LotesInsumoTableAnnotationComposer a) f,
  ) {
    final $$LotesInsumoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lotesInsumo,
      getReferencedColumn: (t) => t.insumoCatalogoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesInsumoTableAnnotationComposer(
            $db: $db,
            $table: $db.lotesInsumo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$InsumosCatalogoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InsumosCatalogoTable,
          InsumoCatalogoRow,
          $$InsumosCatalogoTableFilterComposer,
          $$InsumosCatalogoTableOrderingComposer,
          $$InsumosCatalogoTableAnnotationComposer,
          $$InsumosCatalogoTableCreateCompanionBuilder,
          $$InsumosCatalogoTableUpdateCompanionBuilder,
          (InsumoCatalogoRow, $$InsumosCatalogoTableReferences),
          InsumoCatalogoRow,
          PrefetchHooks Function({bool lotesInsumoRefs})
        > {
  $$InsumosCatalogoTableTableManager(
    _$AppDatabase db,
    $InsumosCatalogoTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InsumosCatalogoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InsumosCatalogoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InsumosCatalogoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> nombreInsumo = const Value.absent(),
                Value<String> categoria = const Value.absent(),
                Value<String> unidadBase = const Value.absent(),
                Value<double> stockMinimoAlerta = const Value.absent(),
                Value<double> saldoActualCalculado = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InsumosCatalogoCompanion(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                nombreInsumo: nombreInsumo,
                categoria: categoria,
                unidadBase: unidadBase,
                stockMinimoAlerta: stockMinimoAlerta,
                saldoActualCalculado: saldoActualCalculado,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> syncStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isDeleted = const Value.absent(),
                required String nombreInsumo,
                required String categoria,
                required String unidadBase,
                Value<double> stockMinimoAlerta = const Value.absent(),
                Value<double> saldoActualCalculado = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InsumosCatalogoCompanion.insert(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                nombreInsumo: nombreInsumo,
                categoria: categoria,
                unidadBase: unidadBase,
                stockMinimoAlerta: stockMinimoAlerta,
                saldoActualCalculado: saldoActualCalculado,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InsumosCatalogoTable, InsumoCatalogoRow>(table),
                  $$InsumosCatalogoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({lotesInsumoRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (lotesInsumoRefs) db.lotesInsumo],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (lotesInsumoRefs)
                    await $_getPrefetchedDataByColumns<
                      InsumoCatalogoRow,
                      $InsumosCatalogoTable,
                      LoteInsumoRow,
                      $LotesInsumoTable
                    >(
                      currentTable: table,
                      referencedTable: $$InsumosCatalogoTableReferences
                          ._lotesInsumoRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$InsumosCatalogoTableReferences(
                            db,
                            table,
                            p0,
                          ).lotesInsumoRefs,
                      currentColumn: 'id',
                      referencedColumn: 'insumo_catalogo_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$InsumosCatalogoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InsumosCatalogoTable,
      InsumoCatalogoRow,
      $$InsumosCatalogoTableFilterComposer,
      $$InsumosCatalogoTableOrderingComposer,
      $$InsumosCatalogoTableAnnotationComposer,
      $$InsumosCatalogoTableCreateCompanionBuilder,
      $$InsumosCatalogoTableUpdateCompanionBuilder,
      (InsumoCatalogoRow, $$InsumosCatalogoTableReferences),
      InsumoCatalogoRow,
      PrefetchHooks Function({bool lotesInsumoRefs})
    >;
typedef $$LotesInsumoTableCreateCompanionBuilder =
    LotesInsumoCompanion Function({
      required String id,
      Value<String> syncStatus,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isDeleted,
      required String insumoCatalogoId,
      required String codigoLoteProveedor,
      required DateTime fechaIngreso,
      Value<DateTime?> fechaVencimiento,
      required double cantidadInicial,
      required double cantidadDisponible,
      Value<int> rowid,
    });
typedef $$LotesInsumoTableUpdateCompanionBuilder =
    LotesInsumoCompanion Function({
      Value<String> id,
      Value<String> syncStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> insumoCatalogoId,
      Value<String> codigoLoteProveedor,
      Value<DateTime> fechaIngreso,
      Value<DateTime?> fechaVencimiento,
      Value<double> cantidadInicial,
      Value<double> cantidadDisponible,
      Value<int> rowid,
    });

final class $$LotesInsumoTableReferences
    extends BaseReferences<_$AppDatabase, $LotesInsumoTable, LoteInsumoRow> {
  $$LotesInsumoTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $InsumosCatalogoTable _insumoCatalogoIdTable(_$AppDatabase db) => db
      .insumosCatalogo
      .createAlias('lotes_insumo__insumo_catalogo_id__insumos_catalogo__id');

  $$InsumosCatalogoTableProcessedTableManager get insumoCatalogoId {
    final $_column = $_itemColumn<String>('insumo_catalogo_id')!;

    final manager = $$InsumosCatalogoTableTableManager(
      $_db,
      $_db.insumosCatalogo,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_insumoCatalogoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $MovimientosInventarioTable,
    List<MovimientoInventarioRow>
  >
  _movimientosInventarioRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.movimientosInventario,
        aliasName: 'lotes_insumo__id__movimientos_inventario__lote_insumo_id',
      );

  $$MovimientosInventarioTableProcessedTableManager
  get movimientosInventarioRefs {
    final manager = $$MovimientosInventarioTableTableManager(
      $_db,
      $_db.movimientosInventario,
    ).filter((f) => f.loteInsumoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _movimientosInventarioRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AlertasOperativasTable, List<AlertaOperativaRow>>
  _alertasOperativasRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.alertasOperativas,
        aliasName: 'lotes_insumo__id__alertas_operativas__lote_insumo_id',
      );

  $$AlertasOperativasTableProcessedTableManager get alertasOperativasRefs {
    final manager = $$AlertasOperativasTableTableManager(
      $_db,
      $_db.alertasOperativas,
    ).filter((f) => f.loteInsumoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _alertasOperativasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LotesInsumoTableFilterComposer
    extends Composer<_$AppDatabase, $LotesInsumoTable> {
  $$LotesInsumoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codigoLoteProveedor => $composableBuilder(
    column: $table.codigoLoteProveedor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaIngreso => $composableBuilder(
    column: $table.fechaIngreso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaVencimiento => $composableBuilder(
    column: $table.fechaVencimiento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cantidadInicial => $composableBuilder(
    column: $table.cantidadInicial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cantidadDisponible => $composableBuilder(
    column: $table.cantidadDisponible,
    builder: (column) => ColumnFilters(column),
  );

  $$InsumosCatalogoTableFilterComposer get insumoCatalogoId {
    final $$InsumosCatalogoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.insumoCatalogoId,
      referencedTable: $db.insumosCatalogo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InsumosCatalogoTableFilterComposer(
            $db: $db,
            $table: $db.insumosCatalogo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> movimientosInventarioRefs(
    Expression<bool> Function($$MovimientosInventarioTableFilterComposer f) f,
  ) {
    final $$MovimientosInventarioTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.movimientosInventario,
          getReferencedColumn: (t) => t.loteInsumoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MovimientosInventarioTableFilterComposer(
                $db: $db,
                $table: $db.movimientosInventario,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> alertasOperativasRefs(
    Expression<bool> Function($$AlertasOperativasTableFilterComposer f) f,
  ) {
    final $$AlertasOperativasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.alertasOperativas,
      getReferencedColumn: (t) => t.loteInsumoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlertasOperativasTableFilterComposer(
            $db: $db,
            $table: $db.alertasOperativas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LotesInsumoTableOrderingComposer
    extends Composer<_$AppDatabase, $LotesInsumoTable> {
  $$LotesInsumoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigoLoteProveedor => $composableBuilder(
    column: $table.codigoLoteProveedor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaIngreso => $composableBuilder(
    column: $table.fechaIngreso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaVencimiento => $composableBuilder(
    column: $table.fechaVencimiento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cantidadInicial => $composableBuilder(
    column: $table.cantidadInicial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cantidadDisponible => $composableBuilder(
    column: $table.cantidadDisponible,
    builder: (column) => ColumnOrderings(column),
  );

  $$InsumosCatalogoTableOrderingComposer get insumoCatalogoId {
    final $$InsumosCatalogoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.insumoCatalogoId,
      referencedTable: $db.insumosCatalogo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InsumosCatalogoTableOrderingComposer(
            $db: $db,
            $table: $db.insumosCatalogo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LotesInsumoTableAnnotationComposer
    extends Composer<_$AppDatabase, $LotesInsumoTable> {
  $$LotesInsumoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get codigoLoteProveedor => $composableBuilder(
    column: $table.codigoLoteProveedor,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaIngreso => $composableBuilder(
    column: $table.fechaIngreso,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaVencimiento => $composableBuilder(
    column: $table.fechaVencimiento,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cantidadInicial => $composableBuilder(
    column: $table.cantidadInicial,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cantidadDisponible => $composableBuilder(
    column: $table.cantidadDisponible,
    builder: (column) => column,
  );

  $$InsumosCatalogoTableAnnotationComposer get insumoCatalogoId {
    final $$InsumosCatalogoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.insumoCatalogoId,
      referencedTable: $db.insumosCatalogo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InsumosCatalogoTableAnnotationComposer(
            $db: $db,
            $table: $db.insumosCatalogo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> movimientosInventarioRefs<T extends Object>(
    Expression<T> Function($$MovimientosInventarioTableAnnotationComposer a) f,
  ) {
    final $$MovimientosInventarioTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.movimientosInventario,
          getReferencedColumn: (t) => t.loteInsumoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MovimientosInventarioTableAnnotationComposer(
                $db: $db,
                $table: $db.movimientosInventario,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> alertasOperativasRefs<T extends Object>(
    Expression<T> Function($$AlertasOperativasTableAnnotationComposer a) f,
  ) {
    final $$AlertasOperativasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.alertasOperativas,
          getReferencedColumn: (t) => t.loteInsumoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AlertasOperativasTableAnnotationComposer(
                $db: $db,
                $table: $db.alertasOperativas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$LotesInsumoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LotesInsumoTable,
          LoteInsumoRow,
          $$LotesInsumoTableFilterComposer,
          $$LotesInsumoTableOrderingComposer,
          $$LotesInsumoTableAnnotationComposer,
          $$LotesInsumoTableCreateCompanionBuilder,
          $$LotesInsumoTableUpdateCompanionBuilder,
          (LoteInsumoRow, $$LotesInsumoTableReferences),
          LoteInsumoRow,
          PrefetchHooks Function({
            bool insumoCatalogoId,
            bool movimientosInventarioRefs,
            bool alertasOperativasRefs,
          })
        > {
  $$LotesInsumoTableTableManager(_$AppDatabase db, $LotesInsumoTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LotesInsumoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LotesInsumoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LotesInsumoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> insumoCatalogoId = const Value.absent(),
                Value<String> codigoLoteProveedor = const Value.absent(),
                Value<DateTime> fechaIngreso = const Value.absent(),
                Value<DateTime?> fechaVencimiento = const Value.absent(),
                Value<double> cantidadInicial = const Value.absent(),
                Value<double> cantidadDisponible = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LotesInsumoCompanion(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                insumoCatalogoId: insumoCatalogoId,
                codigoLoteProveedor: codigoLoteProveedor,
                fechaIngreso: fechaIngreso,
                fechaVencimiento: fechaVencimiento,
                cantidadInicial: cantidadInicial,
                cantidadDisponible: cantidadDisponible,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> syncStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isDeleted = const Value.absent(),
                required String insumoCatalogoId,
                required String codigoLoteProveedor,
                required DateTime fechaIngreso,
                Value<DateTime?> fechaVencimiento = const Value.absent(),
                required double cantidadInicial,
                required double cantidadDisponible,
                Value<int> rowid = const Value.absent(),
              }) => LotesInsumoCompanion.insert(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                insumoCatalogoId: insumoCatalogoId,
                codigoLoteProveedor: codigoLoteProveedor,
                fechaIngreso: fechaIngreso,
                fechaVencimiento: fechaVencimiento,
                cantidadInicial: cantidadInicial,
                cantidadDisponible: cantidadDisponible,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LotesInsumoTable, LoteInsumoRow>(table),
                  $$LotesInsumoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                insumoCatalogoId = false,
                movimientosInventarioRefs = false,
                alertasOperativasRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (movimientosInventarioRefs) db.movimientosInventario,
                    if (alertasOperativasRefs) db.alertasOperativas,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (insumoCatalogoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.insumoCatalogoId,
                            referencedTable: $$LotesInsumoTableReferences
                                ._insumoCatalogoIdTable(db),
                            referencedColumn: $$LotesInsumoTableReferences
                                ._insumoCatalogoIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (movimientosInventarioRefs)
                        await $_getPrefetchedDataByColumns<
                          LoteInsumoRow,
                          $LotesInsumoTable,
                          MovimientoInventarioRow,
                          $MovimientosInventarioTable
                        >(
                          currentTable: table,
                          referencedTable: $$LotesInsumoTableReferences
                              ._movimientosInventarioRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LotesInsumoTableReferences(
                                db,
                                table,
                                p0,
                              ).movimientosInventarioRefs,
                          currentColumn: 'id',
                          referencedColumn: 'lote_insumo_id',
                          typedResults: items,
                        ),
                      if (alertasOperativasRefs)
                        await $_getPrefetchedDataByColumns<
                          LoteInsumoRow,
                          $LotesInsumoTable,
                          AlertaOperativaRow,
                          $AlertasOperativasTable
                        >(
                          currentTable: table,
                          referencedTable: $$LotesInsumoTableReferences
                              ._alertasOperativasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LotesInsumoTableReferences(
                                db,
                                table,
                                p0,
                              ).alertasOperativasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'lote_insumo_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$LotesInsumoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LotesInsumoTable,
      LoteInsumoRow,
      $$LotesInsumoTableFilterComposer,
      $$LotesInsumoTableOrderingComposer,
      $$LotesInsumoTableAnnotationComposer,
      $$LotesInsumoTableCreateCompanionBuilder,
      $$LotesInsumoTableUpdateCompanionBuilder,
      (LoteInsumoRow, $$LotesInsumoTableReferences),
      LoteInsumoRow,
      PrefetchHooks Function({
        bool insumoCatalogoId,
        bool movimientosInventarioRefs,
        bool alertasOperativasRefs,
      })
    >;
typedef $$MovimientosInventarioTableCreateCompanionBuilder =
    MovimientosInventarioCompanion Function({
      required String id,
      Value<String> syncStatus,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isDeleted,
      required String loteInsumoId,
      Value<String?> loteVinoId,
      Value<String?> ordenEmbotelladoId,
      required String usuarioId,
      required DateTime fechaMovimiento,
      required String tipoMovimiento,
      Value<String?> etapaAplicacion,
      required double cantidadDelta,
      Value<bool> pendienteConciliacion,
      Value<String?> motivoObservacion,
      Value<int> rowid,
    });
typedef $$MovimientosInventarioTableUpdateCompanionBuilder =
    MovimientosInventarioCompanion Function({
      Value<String> id,
      Value<String> syncStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> loteInsumoId,
      Value<String?> loteVinoId,
      Value<String?> ordenEmbotelladoId,
      Value<String> usuarioId,
      Value<DateTime> fechaMovimiento,
      Value<String> tipoMovimiento,
      Value<String?> etapaAplicacion,
      Value<double> cantidadDelta,
      Value<bool> pendienteConciliacion,
      Value<String?> motivoObservacion,
      Value<int> rowid,
    });

final class $$MovimientosInventarioTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MovimientosInventarioTable,
          MovimientoInventarioRow
        > {
  $$MovimientosInventarioTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LotesInsumoTable _loteInsumoIdTable(_$AppDatabase db) => db
      .lotesInsumo
      .createAlias('movimientos_inventario__lote_insumo_id__lotes_insumo__id');

  $$LotesInsumoTableProcessedTableManager get loteInsumoId {
    final $_column = $_itemColumn<String>('lote_insumo_id')!;

    final manager = $$LotesInsumoTableTableManager(
      $_db,
      $_db.lotesInsumo,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loteInsumoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LotesVinoTable _loteVinoIdTable(_$AppDatabase db) => db.lotesVino
      .createAlias('movimientos_inventario__lote_vino_id__lotes_vino__id');

  $$LotesVinoTableProcessedTableManager? get loteVinoId {
    final $_column = $_itemColumn<String>('lote_vino_id');
    if ($_column == null) return null;
    final manager = $$LotesVinoTableTableManager(
      $_db,
      $_db.lotesVino,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loteVinoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $OrdenesEmbotelladoTable _ordenEmbotelladoIdTable(_$AppDatabase db) =>
      db.ordenesEmbotellado.createAlias(
        'movimientos_inventario__orden_embotellado_id__ordenes_embotellado__id',
      );

  $$OrdenesEmbotelladoTableProcessedTableManager? get ordenEmbotelladoId {
    final $_column = $_itemColumn<String>('orden_embotellado_id');
    if ($_column == null) return null;
    final manager = $$OrdenesEmbotelladoTableTableManager(
      $_db,
      $_db.ordenesEmbotellado,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ordenEmbotelladoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsuariosTable _usuarioIdTable(_$AppDatabase db) => db.usuarios
      .createAlias('movimientos_inventario__usuario_id__usuarios__id');

  $$UsuariosTableProcessedTableManager get usuarioId {
    final $_column = $_itemColumn<String>('usuario_id')!;

    final manager = $$UsuariosTableTableManager(
      $_db,
      $_db.usuarios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_usuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MovimientosInventarioTableFilterComposer
    extends Composer<_$AppDatabase, $MovimientosInventarioTable> {
  $$MovimientosInventarioTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaMovimiento => $composableBuilder(
    column: $table.fechaMovimiento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoMovimiento => $composableBuilder(
    column: $table.tipoMovimiento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get etapaAplicacion => $composableBuilder(
    column: $table.etapaAplicacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cantidadDelta => $composableBuilder(
    column: $table.cantidadDelta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pendienteConciliacion => $composableBuilder(
    column: $table.pendienteConciliacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivoObservacion => $composableBuilder(
    column: $table.motivoObservacion,
    builder: (column) => ColumnFilters(column),
  );

  $$LotesInsumoTableFilterComposer get loteInsumoId {
    final $$LotesInsumoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteInsumoId,
      referencedTable: $db.lotesInsumo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesInsumoTableFilterComposer(
            $db: $db,
            $table: $db.lotesInsumo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LotesVinoTableFilterComposer get loteVinoId {
    final $$LotesVinoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableFilterComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrdenesEmbotelladoTableFilterComposer get ordenEmbotelladoId {
    final $$OrdenesEmbotelladoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ordenEmbotelladoId,
      referencedTable: $db.ordenesEmbotellado,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesEmbotelladoTableFilterComposer(
            $db: $db,
            $table: $db.ordenesEmbotellado,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableFilterComposer get usuarioId {
    final $$UsuariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableFilterComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MovimientosInventarioTableOrderingComposer
    extends Composer<_$AppDatabase, $MovimientosInventarioTable> {
  $$MovimientosInventarioTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaMovimiento => $composableBuilder(
    column: $table.fechaMovimiento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoMovimiento => $composableBuilder(
    column: $table.tipoMovimiento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get etapaAplicacion => $composableBuilder(
    column: $table.etapaAplicacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cantidadDelta => $composableBuilder(
    column: $table.cantidadDelta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pendienteConciliacion => $composableBuilder(
    column: $table.pendienteConciliacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivoObservacion => $composableBuilder(
    column: $table.motivoObservacion,
    builder: (column) => ColumnOrderings(column),
  );

  $$LotesInsumoTableOrderingComposer get loteInsumoId {
    final $$LotesInsumoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteInsumoId,
      referencedTable: $db.lotesInsumo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesInsumoTableOrderingComposer(
            $db: $db,
            $table: $db.lotesInsumo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LotesVinoTableOrderingComposer get loteVinoId {
    final $$LotesVinoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableOrderingComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrdenesEmbotelladoTableOrderingComposer get ordenEmbotelladoId {
    final $$OrdenesEmbotelladoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ordenEmbotelladoId,
      referencedTable: $db.ordenesEmbotellado,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesEmbotelladoTableOrderingComposer(
            $db: $db,
            $table: $db.ordenesEmbotellado,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableOrderingComposer get usuarioId {
    final $$UsuariosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableOrderingComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MovimientosInventarioTableAnnotationComposer
    extends Composer<_$AppDatabase, $MovimientosInventarioTable> {
  $$MovimientosInventarioTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaMovimiento => $composableBuilder(
    column: $table.fechaMovimiento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoMovimiento => $composableBuilder(
    column: $table.tipoMovimiento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get etapaAplicacion => $composableBuilder(
    column: $table.etapaAplicacion,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cantidadDelta => $composableBuilder(
    column: $table.cantidadDelta,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pendienteConciliacion => $composableBuilder(
    column: $table.pendienteConciliacion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get motivoObservacion => $composableBuilder(
    column: $table.motivoObservacion,
    builder: (column) => column,
  );

  $$LotesInsumoTableAnnotationComposer get loteInsumoId {
    final $$LotesInsumoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteInsumoId,
      referencedTable: $db.lotesInsumo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesInsumoTableAnnotationComposer(
            $db: $db,
            $table: $db.lotesInsumo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LotesVinoTableAnnotationComposer get loteVinoId {
    final $$LotesVinoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteVinoId,
      referencedTable: $db.lotesVino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesVinoTableAnnotationComposer(
            $db: $db,
            $table: $db.lotesVino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrdenesEmbotelladoTableAnnotationComposer get ordenEmbotelladoId {
    final $$OrdenesEmbotelladoTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.ordenEmbotelladoId,
          referencedTable: $db.ordenesEmbotellado,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$OrdenesEmbotelladoTableAnnotationComposer(
                $db: $db,
                $table: $db.ordenesEmbotellado,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$UsuariosTableAnnotationComposer get usuarioId {
    final $$UsuariosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableAnnotationComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MovimientosInventarioTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MovimientosInventarioTable,
          MovimientoInventarioRow,
          $$MovimientosInventarioTableFilterComposer,
          $$MovimientosInventarioTableOrderingComposer,
          $$MovimientosInventarioTableAnnotationComposer,
          $$MovimientosInventarioTableCreateCompanionBuilder,
          $$MovimientosInventarioTableUpdateCompanionBuilder,
          (MovimientoInventarioRow, $$MovimientosInventarioTableReferences),
          MovimientoInventarioRow,
          PrefetchHooks Function({
            bool loteInsumoId,
            bool loteVinoId,
            bool ordenEmbotelladoId,
            bool usuarioId,
          })
        > {
  $$MovimientosInventarioTableTableManager(
    _$AppDatabase db,
    $MovimientosInventarioTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MovimientosInventarioTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MovimientosInventarioTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MovimientosInventarioTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> loteInsumoId = const Value.absent(),
                Value<String?> loteVinoId = const Value.absent(),
                Value<String?> ordenEmbotelladoId = const Value.absent(),
                Value<String> usuarioId = const Value.absent(),
                Value<DateTime> fechaMovimiento = const Value.absent(),
                Value<String> tipoMovimiento = const Value.absent(),
                Value<String?> etapaAplicacion = const Value.absent(),
                Value<double> cantidadDelta = const Value.absent(),
                Value<bool> pendienteConciliacion = const Value.absent(),
                Value<String?> motivoObservacion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MovimientosInventarioCompanion(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                loteInsumoId: loteInsumoId,
                loteVinoId: loteVinoId,
                ordenEmbotelladoId: ordenEmbotelladoId,
                usuarioId: usuarioId,
                fechaMovimiento: fechaMovimiento,
                tipoMovimiento: tipoMovimiento,
                etapaAplicacion: etapaAplicacion,
                cantidadDelta: cantidadDelta,
                pendienteConciliacion: pendienteConciliacion,
                motivoObservacion: motivoObservacion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> syncStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isDeleted = const Value.absent(),
                required String loteInsumoId,
                Value<String?> loteVinoId = const Value.absent(),
                Value<String?> ordenEmbotelladoId = const Value.absent(),
                required String usuarioId,
                required DateTime fechaMovimiento,
                required String tipoMovimiento,
                Value<String?> etapaAplicacion = const Value.absent(),
                required double cantidadDelta,
                Value<bool> pendienteConciliacion = const Value.absent(),
                Value<String?> motivoObservacion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MovimientosInventarioCompanion.insert(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                loteInsumoId: loteInsumoId,
                loteVinoId: loteVinoId,
                ordenEmbotelladoId: ordenEmbotelladoId,
                usuarioId: usuarioId,
                fechaMovimiento: fechaMovimiento,
                tipoMovimiento: tipoMovimiento,
                etapaAplicacion: etapaAplicacion,
                cantidadDelta: cantidadDelta,
                pendienteConciliacion: pendienteConciliacion,
                motivoObservacion: motivoObservacion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MovimientosInventarioTable,
                    MovimientoInventarioRow
                  >(table),
                  $$MovimientosInventarioTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                loteInsumoId = false,
                loteVinoId = false,
                ordenEmbotelladoId = false,
                usuarioId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (loteInsumoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.loteInsumoId,
                            referencedTable:
                                $$MovimientosInventarioTableReferences
                                    ._loteInsumoIdTable(db),
                            referencedColumn:
                                $$MovimientosInventarioTableReferences
                                    ._loteInsumoIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (loteVinoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.loteVinoId,
                            referencedTable:
                                $$MovimientosInventarioTableReferences
                                    ._loteVinoIdTable(db),
                            referencedColumn:
                                $$MovimientosInventarioTableReferences
                                    ._loteVinoIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (ordenEmbotelladoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.ordenEmbotelladoId,
                            referencedTable:
                                $$MovimientosInventarioTableReferences
                                    ._ordenEmbotelladoIdTable(db),
                            referencedColumn:
                                $$MovimientosInventarioTableReferences
                                    ._ordenEmbotelladoIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (usuarioId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.usuarioId,
                            referencedTable:
                                $$MovimientosInventarioTableReferences
                                    ._usuarioIdTable(db),
                            referencedColumn:
                                $$MovimientosInventarioTableReferences
                                    ._usuarioIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$MovimientosInventarioTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MovimientosInventarioTable,
      MovimientoInventarioRow,
      $$MovimientosInventarioTableFilterComposer,
      $$MovimientosInventarioTableOrderingComposer,
      $$MovimientosInventarioTableAnnotationComposer,
      $$MovimientosInventarioTableCreateCompanionBuilder,
      $$MovimientosInventarioTableUpdateCompanionBuilder,
      (MovimientoInventarioRow, $$MovimientosInventarioTableReferences),
      MovimientoInventarioRow,
      PrefetchHooks Function({
        bool loteInsumoId,
        bool loteVinoId,
        bool ordenEmbotelladoId,
        bool usuarioId,
      })
    >;
typedef $$AlertasOperativasTableCreateCompanionBuilder =
    AlertasOperativasCompanion Function({
      required String id,
      Value<String> syncStatus,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isDeleted,
      Value<String?> medicionFermentacionId,
      Value<String?> loteInsumoId,
      required String tipoAlerta,
      required String severidad,
      required String mensaje,
      required String accionSugerida,
      required DateTime fechaGeneracion,
      Value<bool> atendida,
      Value<int> rowid,
    });
typedef $$AlertasOperativasTableUpdateCompanionBuilder =
    AlertasOperativasCompanion Function({
      Value<String> id,
      Value<String> syncStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String?> medicionFermentacionId,
      Value<String?> loteInsumoId,
      Value<String> tipoAlerta,
      Value<String> severidad,
      Value<String> mensaje,
      Value<String> accionSugerida,
      Value<DateTime> fechaGeneracion,
      Value<bool> atendida,
      Value<int> rowid,
    });

final class $$AlertasOperativasTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AlertasOperativasTable,
          AlertaOperativaRow
        > {
  $$AlertasOperativasTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MedicionesFermentacionTable _medicionFermentacionIdTable(
    _$AppDatabase db,
  ) => db.medicionesFermentacion.createAlias(
    'alertas_operativas__medicion_fermentacion_id__mediciones_fermentacion__id',
  );

  $$MedicionesFermentacionTableProcessedTableManager?
  get medicionFermentacionId {
    final $_column = $_itemColumn<String>('medicion_fermentacion_id');
    if ($_column == null) return null;
    final manager = $$MedicionesFermentacionTableTableManager(
      $_db,
      $_db.medicionesFermentacion,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _medicionFermentacionIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LotesInsumoTable _loteInsumoIdTable(_$AppDatabase db) => db
      .lotesInsumo
      .createAlias('alertas_operativas__lote_insumo_id__lotes_insumo__id');

  $$LotesInsumoTableProcessedTableManager? get loteInsumoId {
    final $_column = $_itemColumn<String>('lote_insumo_id');
    if ($_column == null) return null;
    final manager = $$LotesInsumoTableTableManager(
      $_db,
      $_db.lotesInsumo,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loteInsumoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AlertasOperativasTableFilterComposer
    extends Composer<_$AppDatabase, $AlertasOperativasTable> {
  $$AlertasOperativasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoAlerta => $composableBuilder(
    column: $table.tipoAlerta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get severidad => $composableBuilder(
    column: $table.severidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mensaje => $composableBuilder(
    column: $table.mensaje,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accionSugerida => $composableBuilder(
    column: $table.accionSugerida,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaGeneracion => $composableBuilder(
    column: $table.fechaGeneracion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get atendida => $composableBuilder(
    column: $table.atendida,
    builder: (column) => ColumnFilters(column),
  );

  $$MedicionesFermentacionTableFilterComposer get medicionFermentacionId {
    final $$MedicionesFermentacionTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.medicionFermentacionId,
          referencedTable: $db.medicionesFermentacion,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicionesFermentacionTableFilterComposer(
                $db: $db,
                $table: $db.medicionesFermentacion,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$LotesInsumoTableFilterComposer get loteInsumoId {
    final $$LotesInsumoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteInsumoId,
      referencedTable: $db.lotesInsumo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesInsumoTableFilterComposer(
            $db: $db,
            $table: $db.lotesInsumo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlertasOperativasTableOrderingComposer
    extends Composer<_$AppDatabase, $AlertasOperativasTable> {
  $$AlertasOperativasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoAlerta => $composableBuilder(
    column: $table.tipoAlerta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get severidad => $composableBuilder(
    column: $table.severidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mensaje => $composableBuilder(
    column: $table.mensaje,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accionSugerida => $composableBuilder(
    column: $table.accionSugerida,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaGeneracion => $composableBuilder(
    column: $table.fechaGeneracion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get atendida => $composableBuilder(
    column: $table.atendida,
    builder: (column) => ColumnOrderings(column),
  );

  $$MedicionesFermentacionTableOrderingComposer get medicionFermentacionId {
    final $$MedicionesFermentacionTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.medicionFermentacionId,
          referencedTable: $db.medicionesFermentacion,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicionesFermentacionTableOrderingComposer(
                $db: $db,
                $table: $db.medicionesFermentacion,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$LotesInsumoTableOrderingComposer get loteInsumoId {
    final $$LotesInsumoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteInsumoId,
      referencedTable: $db.lotesInsumo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesInsumoTableOrderingComposer(
            $db: $db,
            $table: $db.lotesInsumo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlertasOperativasTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlertasOperativasTable> {
  $$AlertasOperativasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get tipoAlerta => $composableBuilder(
    column: $table.tipoAlerta,
    builder: (column) => column,
  );

  GeneratedColumn<String> get severidad =>
      $composableBuilder(column: $table.severidad, builder: (column) => column);

  GeneratedColumn<String> get mensaje =>
      $composableBuilder(column: $table.mensaje, builder: (column) => column);

  GeneratedColumn<String> get accionSugerida => $composableBuilder(
    column: $table.accionSugerida,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaGeneracion => $composableBuilder(
    column: $table.fechaGeneracion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get atendida =>
      $composableBuilder(column: $table.atendida, builder: (column) => column);

  $$MedicionesFermentacionTableAnnotationComposer get medicionFermentacionId {
    final $$MedicionesFermentacionTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.medicionFermentacionId,
          referencedTable: $db.medicionesFermentacion,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicionesFermentacionTableAnnotationComposer(
                $db: $db,
                $table: $db.medicionesFermentacion,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$LotesInsumoTableAnnotationComposer get loteInsumoId {
    final $$LotesInsumoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loteInsumoId,
      referencedTable: $db.lotesInsumo,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LotesInsumoTableAnnotationComposer(
            $db: $db,
            $table: $db.lotesInsumo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlertasOperativasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlertasOperativasTable,
          AlertaOperativaRow,
          $$AlertasOperativasTableFilterComposer,
          $$AlertasOperativasTableOrderingComposer,
          $$AlertasOperativasTableAnnotationComposer,
          $$AlertasOperativasTableCreateCompanionBuilder,
          $$AlertasOperativasTableUpdateCompanionBuilder,
          (AlertaOperativaRow, $$AlertasOperativasTableReferences),
          AlertaOperativaRow,
          PrefetchHooks Function({
            bool medicionFermentacionId,
            bool loteInsumoId,
          })
        > {
  $$AlertasOperativasTableTableManager(
    _$AppDatabase db,
    $AlertasOperativasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlertasOperativasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlertasOperativasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlertasOperativasTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> medicionFermentacionId = const Value.absent(),
                Value<String?> loteInsumoId = const Value.absent(),
                Value<String> tipoAlerta = const Value.absent(),
                Value<String> severidad = const Value.absent(),
                Value<String> mensaje = const Value.absent(),
                Value<String> accionSugerida = const Value.absent(),
                Value<DateTime> fechaGeneracion = const Value.absent(),
                Value<bool> atendida = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlertasOperativasCompanion(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                medicionFermentacionId: medicionFermentacionId,
                loteInsumoId: loteInsumoId,
                tipoAlerta: tipoAlerta,
                severidad: severidad,
                mensaje: mensaje,
                accionSugerida: accionSugerida,
                fechaGeneracion: fechaGeneracion,
                atendida: atendida,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> syncStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> medicionFermentacionId = const Value.absent(),
                Value<String?> loteInsumoId = const Value.absent(),
                required String tipoAlerta,
                required String severidad,
                required String mensaje,
                required String accionSugerida,
                required DateTime fechaGeneracion,
                Value<bool> atendida = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlertasOperativasCompanion.insert(
                id: id,
                syncStatus: syncStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                medicionFermentacionId: medicionFermentacionId,
                loteInsumoId: loteInsumoId,
                tipoAlerta: tipoAlerta,
                severidad: severidad,
                mensaje: mensaje,
                accionSugerida: accionSugerida,
                fechaGeneracion: fechaGeneracion,
                atendida: atendida,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AlertasOperativasTable, AlertaOperativaRow>(
                    table,
                  ),
                  $$AlertasOperativasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({medicionFermentacionId = false, loteInsumoId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (medicionFermentacionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.medicionFermentacionId,
                            referencedTable: $$AlertasOperativasTableReferences
                                ._medicionFermentacionIdTable(db),
                            referencedColumn: $$AlertasOperativasTableReferences
                                ._medicionFermentacionIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (loteInsumoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.loteInsumoId,
                            referencedTable: $$AlertasOperativasTableReferences
                                ._loteInsumoIdTable(db),
                            referencedColumn: $$AlertasOperativasTableReferences
                                ._loteInsumoIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$AlertasOperativasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlertasOperativasTable,
      AlertaOperativaRow,
      $$AlertasOperativasTableFilterComposer,
      $$AlertasOperativasTableOrderingComposer,
      $$AlertasOperativasTableAnnotationComposer,
      $$AlertasOperativasTableCreateCompanionBuilder,
      $$AlertasOperativasTableUpdateCompanionBuilder,
      (AlertaOperativaRow, $$AlertasOperativasTableReferences),
      AlertaOperativaRow,
      PrefetchHooks Function({bool medicionFermentacionId, bool loteInsumoId})
    >;
typedef $$SyncOutboxTableCreateCompanionBuilder = SyncOutboxCompanion Function({
  required String id,
  required String entidadNombre,
  required String entidadId,
  required String operacion,
  required String payloadJson,
  Value<String> estado,
  Value<int> reintentos,
  Value<String?> ultimoError,
  required DateTime createdAt,
  Value<DateTime?> processedAt,
  Value<int> rowid,
});
typedef $$SyncOutboxTableUpdateCompanionBuilder = SyncOutboxCompanion Function({
  Value<String> id,
  Value<String> entidadNombre,
  Value<String> entidadId,
  Value<String> operacion,
  Value<String> payloadJson,
  Value<String> estado,
  Value<int> reintentos,
  Value<String?> ultimoError,
  Value<DateTime> createdAt,
  Value<DateTime?> processedAt,
  Value<int> rowid,
});

class $$SyncOutboxTableFilterComposer
    extends Composer<_$AppDatabase, $SyncOutboxTable> {
  $$SyncOutboxTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entidadNombre => $composableBuilder(
    column: $table.entidadNombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entidadId => $composableBuilder(
    column: $table.entidadId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operacion => $composableBuilder(
    column: $table.operacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reintentos => $composableBuilder(
    column: $table.reintentos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ultimoError => $composableBuilder(
    column: $table.ultimoError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get processedAt => $composableBuilder(
    column: $table.processedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncOutboxTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncOutboxTable> {
  $$SyncOutboxTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entidadNombre => $composableBuilder(
    column: $table.entidadNombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entidadId => $composableBuilder(
    column: $table.entidadId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operacion => $composableBuilder(
    column: $table.operacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reintentos => $composableBuilder(
    column: $table.reintentos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ultimoError => $composableBuilder(
    column: $table.ultimoError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get processedAt => $composableBuilder(
    column: $table.processedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncOutboxTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncOutboxTable> {
  $$SyncOutboxTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entidadNombre => $composableBuilder(
    column: $table.entidadNombre,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entidadId =>
      $composableBuilder(column: $table.entidadId, builder: (column) => column);

  GeneratedColumn<String> get operacion =>
      $composableBuilder(column: $table.operacion, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<int> get reintentos => $composableBuilder(
    column: $table.reintentos,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ultimoError => $composableBuilder(
    column: $table.ultimoError,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get processedAt => $composableBuilder(
    column: $table.processedAt,
    builder: (column) => column,
  );
}

class $$SyncOutboxTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncOutboxTable,
          SyncOutboxRow,
          $$SyncOutboxTableFilterComposer,
          $$SyncOutboxTableOrderingComposer,
          $$SyncOutboxTableAnnotationComposer,
          $$SyncOutboxTableCreateCompanionBuilder,
          $$SyncOutboxTableUpdateCompanionBuilder,
          (
            SyncOutboxRow,
            BaseReferences<_$AppDatabase, $SyncOutboxTable, SyncOutboxRow>,
          ),
          SyncOutboxRow,
          PrefetchHooks Function()
        > {
  $$SyncOutboxTableTableManager(_$AppDatabase db, $SyncOutboxTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncOutboxTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncOutboxTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncOutboxTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> entidadNombre = const Value.absent(),
                Value<String> entidadId = const Value.absent(),
                Value<String> operacion = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<int> reintentos = const Value.absent(),
                Value<String?> ultimoError = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> processedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncOutboxCompanion(
                id: id,
                entidadNombre: entidadNombre,
                entidadId: entidadId,
                operacion: operacion,
                payloadJson: payloadJson,
                estado: estado,
                reintentos: reintentos,
                ultimoError: ultimoError,
                createdAt: createdAt,
                processedAt: processedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String entidadNombre,
                required String entidadId,
                required String operacion,
                required String payloadJson,
                Value<String> estado = const Value.absent(),
                Value<int> reintentos = const Value.absent(),
                Value<String?> ultimoError = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> processedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncOutboxCompanion.insert(
                id: id,
                entidadNombre: entidadNombre,
                entidadId: entidadId,
                operacion: operacion,
                payloadJson: payloadJson,
                estado: estado,
                reintentos: reintentos,
                ultimoError: ultimoError,
                createdAt: createdAt,
                processedAt: processedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncOutboxTable, SyncOutboxRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncOutboxTable,
                    SyncOutboxRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncOutboxTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncOutboxTable,
      SyncOutboxRow,
      $$SyncOutboxTableFilterComposer,
      $$SyncOutboxTableOrderingComposer,
      $$SyncOutboxTableAnnotationComposer,
      $$SyncOutboxTableCreateCompanionBuilder,
      $$SyncOutboxTableUpdateCompanionBuilder,
      (
        SyncOutboxRow,
        BaseReferences<_$AppDatabase, $SyncOutboxTable, SyncOutboxRow>,
      ),
      SyncOutboxRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsuariosTableTableManager get usuarios =>
      $$UsuariosTableTableManager(_db, _db.usuarios);
  $$ParametrosFermentacionTableTableManager get parametrosFermentacion =>
      $$ParametrosFermentacionTableTableManager(
        _db,
        _db.parametrosFermentacion,
      );
  $$RecipientesTableTableManager get recipientes =>
      $$RecipientesTableTableManager(_db, _db.recipientes);
  $$ProveedoresParcelasTableTableManager get proveedoresParcelas =>
      $$ProveedoresParcelasTableTableManager(_db, _db.proveedoresParcelas);
  $$MuestreosMadurezTableTableManager get muestreosMadurez =>
      $$MuestreosMadurezTableTableManager(_db, _db.muestreosMadurez);
  $$LotesVinoTableTableManager get lotesVino =>
      $$LotesVinoTableTableManager(_db, _db.lotesVino);
  $$RecepcionesUvaTableTableManager get recepcionesUva =>
      $$RecepcionesUvaTableTableManager(_db, _db.recepcionesUva);
  $$PesadasRecepcionTableTableManager get pesadasRecepcion =>
      $$PesadasRecepcionTableTableManager(_db, _db.pesadasRecepcion);
  $$MedicionesFermentacionTableTableManager get medicionesFermentacion =>
      $$MedicionesFermentacionTableTableManager(
        _db,
        _db.medicionesFermentacion,
      );
  $$TrasiegosMovimientosTableTableManager get trasiegosMovimientos =>
      $$TrasiegosMovimientosTableTableManager(_db, _db.trasiegosMovimientos);
  $$OrdenesEmbotelladoTableTableManager get ordenesEmbotellado =>
      $$OrdenesEmbotelladoTableTableManager(_db, _db.ordenesEmbotellado);
  $$InsumosCatalogoTableTableManager get insumosCatalogo =>
      $$InsumosCatalogoTableTableManager(_db, _db.insumosCatalogo);
  $$LotesInsumoTableTableManager get lotesInsumo =>
      $$LotesInsumoTableTableManager(_db, _db.lotesInsumo);
  $$MovimientosInventarioTableTableManager get movimientosInventario =>
      $$MovimientosInventarioTableTableManager(_db, _db.movimientosInventario);
  $$AlertasOperativasTableTableManager get alertasOperativas =>
      $$AlertasOperativasTableTableManager(_db, _db.alertasOperativas);
  $$SyncOutboxTableTableManager get syncOutbox =>
      $$SyncOutboxTableTableManager(_db, _db.syncOutbox);
}
