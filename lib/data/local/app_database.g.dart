// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SupplementsTable extends Supplements
    with TableInfo<$SupplementsTable, Supplement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SupplementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _formMeta = const VerificationMeta('form');
  @override
  late final GeneratedColumn<String> form = GeneratedColumn<String>(
    'form',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, form, notes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'supplements';
  @override
  VerificationContext validateIntegrity(
    Insertable<Supplement> instance, {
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
    if (data.containsKey('form')) {
      context.handle(
        _formMeta,
        form.isAcceptableOrUnknown(data['form']!, _formMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Supplement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Supplement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      form: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}form'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $SupplementsTable createAlias(String alias) {
    return $SupplementsTable(attachedDatabase, alias);
  }
}

class Supplement extends DataClass implements Insertable<Supplement> {
  final int id;
  final String name;
  final String? form;
  final String? notes;
  const Supplement({
    required this.id,
    required this.name,
    this.form,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || form != null) {
      map['form'] = Variable<String>(form);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  SupplementsCompanion toCompanion(bool nullToAbsent) {
    return SupplementsCompanion(
      id: Value(id),
      name: Value(name),
      form: form == null && nullToAbsent ? const Value.absent() : Value(form),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory Supplement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Supplement(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      form: serializer.fromJson<String?>(json['form']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'form': serializer.toJson<String?>(form),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  Supplement copyWith({
    int? id,
    String? name,
    Value<String?> form = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => Supplement(
    id: id ?? this.id,
    name: name ?? this.name,
    form: form.present ? form.value : this.form,
    notes: notes.present ? notes.value : this.notes,
  );
  Supplement copyWithCompanion(SupplementsCompanion data) {
    return Supplement(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      form: data.form.present ? data.form.value : this.form,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Supplement(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('form: $form, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, form, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Supplement &&
          other.id == this.id &&
          other.name == this.name &&
          other.form == this.form &&
          other.notes == this.notes);
}

class SupplementsCompanion extends UpdateCompanion<Supplement> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> form;
  final Value<String?> notes;
  const SupplementsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.form = const Value.absent(),
    this.notes = const Value.absent(),
  });
  SupplementsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.form = const Value.absent(),
    this.notes = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Supplement> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? form,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (form != null) 'form': form,
      if (notes != null) 'notes': notes,
    });
  }

  SupplementsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? form,
    Value<String?>? notes,
  }) {
    return SupplementsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      form: form ?? this.form,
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
    if (form.present) {
      map['form'] = Variable<String>(form.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SupplementsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('form: $form, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $ExperimentsTable extends Experiments
    with TableInfo<$ExperimentsTable, Experiment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExperimentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _parametersMeta = const VerificationMeta(
    'parameters',
  );
  @override
  late final GeneratedColumn<String> parameters = GeneratedColumn<String>(
    'parameters',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _trackedMetricsMeta = const VerificationMeta(
    'trackedMetrics',
  );
  @override
  late final GeneratedColumn<String> trackedMetrics = GeneratedColumn<String>(
    'tracked_metrics',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    category,
    startDate,
    endDate,
    status,
    parameters,
    trackedMetrics,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'experiments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Experiment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('parameters')) {
      context.handle(
        _parametersMeta,
        parameters.isAcceptableOrUnknown(data['parameters']!, _parametersMeta),
      );
    }
    if (data.containsKey('tracked_metrics')) {
      context.handle(
        _trackedMetricsMeta,
        trackedMetrics.isAcceptableOrUnknown(
          data['tracked_metrics']!,
          _trackedMetricsMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Experiment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Experiment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      parameters: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parameters'],
      ),
      trackedMetrics: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tracked_metrics'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ExperimentsTable createAlias(String alias) {
    return $ExperimentsTable(attachedDatabase, alias);
  }
}

class Experiment extends DataClass implements Insertable<Experiment> {
  final int id;

  /// Title of the experiment (e.g., "Vitamin D3 Supplementation")
  final String title;

  /// Detailed description of the experiment
  final String description;

  /// Category: supplement, medication, lifestyle, diet, exercise, sleep
  final String category;

  /// Start date of the experiment
  final DateTime startDate;

  /// End date of the experiment (null if ongoing)
  final DateTime? endDate;

  /// Status: active, completed, paused, cancelled
  final String status;

  /// JSON parameters (dosage, frequency, specific details)
  final String? parameters;

  /// Health metrics to track (JSON array of metric names)
  final String? trackedMetrics;

  /// Notes and observations
  final String? notes;

  /// Created timestamp
  final DateTime createdAt;

  /// Last updated timestamp
  final DateTime updatedAt;
  const Experiment({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.startDate,
    this.endDate,
    required this.status,
    this.parameters,
    this.trackedMetrics,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['category'] = Variable<String>(category);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || parameters != null) {
      map['parameters'] = Variable<String>(parameters);
    }
    if (!nullToAbsent || trackedMetrics != null) {
      map['tracked_metrics'] = Variable<String>(trackedMetrics);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ExperimentsCompanion toCompanion(bool nullToAbsent) {
    return ExperimentsCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      category: Value(category),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      status: Value(status),
      parameters: parameters == null && nullToAbsent
          ? const Value.absent()
          : Value(parameters),
      trackedMetrics: trackedMetrics == null && nullToAbsent
          ? const Value.absent()
          : Value(trackedMetrics),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Experiment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Experiment(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      category: serializer.fromJson<String>(json['category']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      status: serializer.fromJson<String>(json['status']),
      parameters: serializer.fromJson<String?>(json['parameters']),
      trackedMetrics: serializer.fromJson<String?>(json['trackedMetrics']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'category': serializer.toJson<String>(category),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'status': serializer.toJson<String>(status),
      'parameters': serializer.toJson<String?>(parameters),
      'trackedMetrics': serializer.toJson<String?>(trackedMetrics),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Experiment copyWith({
    int? id,
    String? title,
    String? description,
    String? category,
    DateTime? startDate,
    Value<DateTime?> endDate = const Value.absent(),
    String? status,
    Value<String?> parameters = const Value.absent(),
    Value<String?> trackedMetrics = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Experiment(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    category: category ?? this.category,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    status: status ?? this.status,
    parameters: parameters.present ? parameters.value : this.parameters,
    trackedMetrics: trackedMetrics.present
        ? trackedMetrics.value
        : this.trackedMetrics,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Experiment copyWithCompanion(ExperimentsCompanion data) {
    return Experiment(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      category: data.category.present ? data.category.value : this.category,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      status: data.status.present ? data.status.value : this.status,
      parameters: data.parameters.present
          ? data.parameters.value
          : this.parameters,
      trackedMetrics: data.trackedMetrics.present
          ? data.trackedMetrics.value
          : this.trackedMetrics,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Experiment(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('parameters: $parameters, ')
          ..write('trackedMetrics: $trackedMetrics, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    description,
    category,
    startDate,
    endDate,
    status,
    parameters,
    trackedMetrics,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Experiment &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.category == this.category &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.status == this.status &&
          other.parameters == this.parameters &&
          other.trackedMetrics == this.trackedMetrics &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ExperimentsCompanion extends UpdateCompanion<Experiment> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> description;
  final Value<String> category;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<String> status;
  final Value<String?> parameters;
  final Value<String?> trackedMetrics;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ExperimentsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.category = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.parameters = const Value.absent(),
    this.trackedMetrics = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ExperimentsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String description,
    required String category,
    required DateTime startDate,
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.parameters = const Value.absent(),
    this.trackedMetrics = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : title = Value(title),
       description = Value(description),
       category = Value(category),
       startDate = Value(startDate);
  static Insertable<Experiment> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? category,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? status,
    Expression<String>? parameters,
    Expression<String>? trackedMetrics,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (category != null) 'category': category,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (status != null) 'status': status,
      if (parameters != null) 'parameters': parameters,
      if (trackedMetrics != null) 'tracked_metrics': trackedMetrics,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ExperimentsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? description,
    Value<String>? category,
    Value<DateTime>? startDate,
    Value<DateTime?>? endDate,
    Value<String>? status,
    Value<String?>? parameters,
    Value<String?>? trackedMetrics,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ExperimentsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      parameters: parameters ?? this.parameters,
      trackedMetrics: trackedMetrics ?? this.trackedMetrics,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (parameters.present) {
      map['parameters'] = Variable<String>(parameters.value);
    }
    if (trackedMetrics.present) {
      map['tracked_metrics'] = Variable<String>(trackedMetrics.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExperimentsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('parameters: $parameters, ')
          ..write('trackedMetrics: $trackedMetrics, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ExperimentLogsTable extends ExperimentLogs
    with TableInfo<$ExperimentLogsTable, ExperimentLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExperimentLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _experimentIdMeta = const VerificationMeta(
    'experimentId',
  );
  @override
  late final GeneratedColumn<int> experimentId = GeneratedColumn<int>(
    'experiment_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES experiments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ymdMeta = const VerificationMeta('ymd');
  @override
  late final GeneratedColumn<int> ymd = GeneratedColumn<int>(
    'ymd',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  @override
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dosageMeta = const VerificationMeta('dosage');
  @override
  late final GeneratedColumn<String> dosage = GeneratedColumn<String>(
    'dosage',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timeOfDayMeta = const VerificationMeta(
    'timeOfDay',
  );
  @override
  late final GeneratedColumn<String> timeOfDay = GeneratedColumn<String>(
    'time_of_day',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sideEffectsMeta = const VerificationMeta(
    'sideEffects',
  );
  @override
  late final GeneratedColumn<String> sideEffects = GeneratedColumn<String>(
    'side_effects',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
    'rating',
    aliasedName,
    true,
    type: DriftSqlType.int,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    experimentId,
    ymd,
    completed,
    dosage,
    timeOfDay,
    notes,
    sideEffects,
    rating,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'experiment_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExperimentLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('experiment_id')) {
      context.handle(
        _experimentIdMeta,
        experimentId.isAcceptableOrUnknown(
          data['experiment_id']!,
          _experimentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_experimentIdMeta);
    }
    if (data.containsKey('ymd')) {
      context.handle(
        _ymdMeta,
        ymd.isAcceptableOrUnknown(data['ymd']!, _ymdMeta),
      );
    } else if (isInserting) {
      context.missing(_ymdMeta);
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
      );
    }
    if (data.containsKey('dosage')) {
      context.handle(
        _dosageMeta,
        dosage.isAcceptableOrUnknown(data['dosage']!, _dosageMeta),
      );
    }
    if (data.containsKey('time_of_day')) {
      context.handle(
        _timeOfDayMeta,
        timeOfDay.isAcceptableOrUnknown(data['time_of_day']!, _timeOfDayMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('side_effects')) {
      context.handle(
        _sideEffectsMeta,
        sideEffects.isAcceptableOrUnknown(
          data['side_effects']!,
          _sideEffectsMeta,
        ),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {experimentId, ymd};
  @override
  ExperimentLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExperimentLog(
      experimentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}experiment_id'],
      )!,
      ymd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ymd'],
      )!,
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completed'],
      )!,
      dosage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dosage'],
      ),
      timeOfDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}time_of_day'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      sideEffects: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}side_effects'],
      ),
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ExperimentLogsTable createAlias(String alias) {
    return $ExperimentLogsTable(attachedDatabase, alias);
  }
}

class ExperimentLog extends DataClass implements Insertable<ExperimentLog> {
  /// Reference to the experiment
  final int experimentId;

  /// Date of the log entry (YYYYMMDD format)
  final int ymd;

  /// Whether the intervention was taken/performed on this day
  final bool completed;

  /// Dosage or intensity (if applicable)
  final String? dosage;

  /// Time of day taken/performed
  final String? timeOfDay;

  /// Daily notes and observations
  final String? notes;

  /// Side effects or reactions
  final String? sideEffects;

  /// Subjective rating (1-10 scale)
  final int? rating;

  /// Created timestamp
  final DateTime createdAt;
  const ExperimentLog({
    required this.experimentId,
    required this.ymd,
    required this.completed,
    this.dosage,
    this.timeOfDay,
    this.notes,
    this.sideEffects,
    this.rating,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['experiment_id'] = Variable<int>(experimentId);
    map['ymd'] = Variable<int>(ymd);
    map['completed'] = Variable<bool>(completed);
    if (!nullToAbsent || dosage != null) {
      map['dosage'] = Variable<String>(dosage);
    }
    if (!nullToAbsent || timeOfDay != null) {
      map['time_of_day'] = Variable<String>(timeOfDay);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || sideEffects != null) {
      map['side_effects'] = Variable<String>(sideEffects);
    }
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<int>(rating);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ExperimentLogsCompanion toCompanion(bool nullToAbsent) {
    return ExperimentLogsCompanion(
      experimentId: Value(experimentId),
      ymd: Value(ymd),
      completed: Value(completed),
      dosage: dosage == null && nullToAbsent
          ? const Value.absent()
          : Value(dosage),
      timeOfDay: timeOfDay == null && nullToAbsent
          ? const Value.absent()
          : Value(timeOfDay),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      sideEffects: sideEffects == null && nullToAbsent
          ? const Value.absent()
          : Value(sideEffects),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
      createdAt: Value(createdAt),
    );
  }

  factory ExperimentLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExperimentLog(
      experimentId: serializer.fromJson<int>(json['experimentId']),
      ymd: serializer.fromJson<int>(json['ymd']),
      completed: serializer.fromJson<bool>(json['completed']),
      dosage: serializer.fromJson<String?>(json['dosage']),
      timeOfDay: serializer.fromJson<String?>(json['timeOfDay']),
      notes: serializer.fromJson<String?>(json['notes']),
      sideEffects: serializer.fromJson<String?>(json['sideEffects']),
      rating: serializer.fromJson<int?>(json['rating']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'experimentId': serializer.toJson<int>(experimentId),
      'ymd': serializer.toJson<int>(ymd),
      'completed': serializer.toJson<bool>(completed),
      'dosage': serializer.toJson<String?>(dosage),
      'timeOfDay': serializer.toJson<String?>(timeOfDay),
      'notes': serializer.toJson<String?>(notes),
      'sideEffects': serializer.toJson<String?>(sideEffects),
      'rating': serializer.toJson<int?>(rating),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ExperimentLog copyWith({
    int? experimentId,
    int? ymd,
    bool? completed,
    Value<String?> dosage = const Value.absent(),
    Value<String?> timeOfDay = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> sideEffects = const Value.absent(),
    Value<int?> rating = const Value.absent(),
    DateTime? createdAt,
  }) => ExperimentLog(
    experimentId: experimentId ?? this.experimentId,
    ymd: ymd ?? this.ymd,
    completed: completed ?? this.completed,
    dosage: dosage.present ? dosage.value : this.dosage,
    timeOfDay: timeOfDay.present ? timeOfDay.value : this.timeOfDay,
    notes: notes.present ? notes.value : this.notes,
    sideEffects: sideEffects.present ? sideEffects.value : this.sideEffects,
    rating: rating.present ? rating.value : this.rating,
    createdAt: createdAt ?? this.createdAt,
  );
  ExperimentLog copyWithCompanion(ExperimentLogsCompanion data) {
    return ExperimentLog(
      experimentId: data.experimentId.present
          ? data.experimentId.value
          : this.experimentId,
      ymd: data.ymd.present ? data.ymd.value : this.ymd,
      completed: data.completed.present ? data.completed.value : this.completed,
      dosage: data.dosage.present ? data.dosage.value : this.dosage,
      timeOfDay: data.timeOfDay.present ? data.timeOfDay.value : this.timeOfDay,
      notes: data.notes.present ? data.notes.value : this.notes,
      sideEffects: data.sideEffects.present
          ? data.sideEffects.value
          : this.sideEffects,
      rating: data.rating.present ? data.rating.value : this.rating,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExperimentLog(')
          ..write('experimentId: $experimentId, ')
          ..write('ymd: $ymd, ')
          ..write('completed: $completed, ')
          ..write('dosage: $dosage, ')
          ..write('timeOfDay: $timeOfDay, ')
          ..write('notes: $notes, ')
          ..write('sideEffects: $sideEffects, ')
          ..write('rating: $rating, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    experimentId,
    ymd,
    completed,
    dosage,
    timeOfDay,
    notes,
    sideEffects,
    rating,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExperimentLog &&
          other.experimentId == this.experimentId &&
          other.ymd == this.ymd &&
          other.completed == this.completed &&
          other.dosage == this.dosage &&
          other.timeOfDay == this.timeOfDay &&
          other.notes == this.notes &&
          other.sideEffects == this.sideEffects &&
          other.rating == this.rating &&
          other.createdAt == this.createdAt);
}

class ExperimentLogsCompanion extends UpdateCompanion<ExperimentLog> {
  final Value<int> experimentId;
  final Value<int> ymd;
  final Value<bool> completed;
  final Value<String?> dosage;
  final Value<String?> timeOfDay;
  final Value<String?> notes;
  final Value<String?> sideEffects;
  final Value<int?> rating;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ExperimentLogsCompanion({
    this.experimentId = const Value.absent(),
    this.ymd = const Value.absent(),
    this.completed = const Value.absent(),
    this.dosage = const Value.absent(),
    this.timeOfDay = const Value.absent(),
    this.notes = const Value.absent(),
    this.sideEffects = const Value.absent(),
    this.rating = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExperimentLogsCompanion.insert({
    required int experimentId,
    required int ymd,
    this.completed = const Value.absent(),
    this.dosage = const Value.absent(),
    this.timeOfDay = const Value.absent(),
    this.notes = const Value.absent(),
    this.sideEffects = const Value.absent(),
    this.rating = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : experimentId = Value(experimentId),
       ymd = Value(ymd);
  static Insertable<ExperimentLog> custom({
    Expression<int>? experimentId,
    Expression<int>? ymd,
    Expression<bool>? completed,
    Expression<String>? dosage,
    Expression<String>? timeOfDay,
    Expression<String>? notes,
    Expression<String>? sideEffects,
    Expression<int>? rating,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (experimentId != null) 'experiment_id': experimentId,
      if (ymd != null) 'ymd': ymd,
      if (completed != null) 'completed': completed,
      if (dosage != null) 'dosage': dosage,
      if (timeOfDay != null) 'time_of_day': timeOfDay,
      if (notes != null) 'notes': notes,
      if (sideEffects != null) 'side_effects': sideEffects,
      if (rating != null) 'rating': rating,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExperimentLogsCompanion copyWith({
    Value<int>? experimentId,
    Value<int>? ymd,
    Value<bool>? completed,
    Value<String?>? dosage,
    Value<String?>? timeOfDay,
    Value<String?>? notes,
    Value<String?>? sideEffects,
    Value<int?>? rating,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ExperimentLogsCompanion(
      experimentId: experimentId ?? this.experimentId,
      ymd: ymd ?? this.ymd,
      completed: completed ?? this.completed,
      dosage: dosage ?? this.dosage,
      timeOfDay: timeOfDay ?? this.timeOfDay,
      notes: notes ?? this.notes,
      sideEffects: sideEffects ?? this.sideEffects,
      rating: rating ?? this.rating,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (experimentId.present) {
      map['experiment_id'] = Variable<int>(experimentId.value);
    }
    if (ymd.present) {
      map['ymd'] = Variable<int>(ymd.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    if (dosage.present) {
      map['dosage'] = Variable<String>(dosage.value);
    }
    if (timeOfDay.present) {
      map['time_of_day'] = Variable<String>(timeOfDay.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (sideEffects.present) {
      map['side_effects'] = Variable<String>(sideEffects.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExperimentLogsCompanion(')
          ..write('experimentId: $experimentId, ')
          ..write('ymd: $ymd, ')
          ..write('completed: $completed, ')
          ..write('dosage: $dosage, ')
          ..write('timeOfDay: $timeOfDay, ')
          ..write('notes: $notes, ')
          ..write('sideEffects: $sideEffects, ')
          ..write('rating: $rating, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExperimentCorrelationsTable extends ExperimentCorrelations
    with TableInfo<$ExperimentCorrelationsTable, ExperimentCorrelation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExperimentCorrelationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _experimentIdMeta = const VerificationMeta(
    'experimentId',
  );
  @override
  late final GeneratedColumn<int> experimentId = GeneratedColumn<int>(
    'experiment_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES experiments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _metricNameMeta = const VerificationMeta(
    'metricName',
  );
  @override
  late final GeneratedColumn<String> metricName = GeneratedColumn<String>(
    'metric_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baselineValueMeta = const VerificationMeta(
    'baselineValue',
  );
  @override
  late final GeneratedColumn<double> baselineValue = GeneratedColumn<double>(
    'baseline_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentValueMeta = const VerificationMeta(
    'currentValue',
  );
  @override
  late final GeneratedColumn<double> currentValue = GeneratedColumn<double>(
    'current_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _percentChangeMeta = const VerificationMeta(
    'percentChange',
  );
  @override
  late final GeneratedColumn<double> percentChange = GeneratedColumn<double>(
    'percent_change',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pValueMeta = const VerificationMeta('pValue');
  @override
  late final GeneratedColumn<double> pValue = GeneratedColumn<double>(
    'p_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dataPointsMeta = const VerificationMeta(
    'dataPoints',
  );
  @override
  late final GeneratedColumn<int> dataPoints = GeneratedColumn<int>(
    'data_points',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastCalculatedMeta = const VerificationMeta(
    'lastCalculated',
  );
  @override
  late final GeneratedColumn<DateTime> lastCalculated =
      GeneratedColumn<DateTime>(
        'last_calculated',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    experimentId,
    metricName,
    baselineValue,
    currentValue,
    percentChange,
    pValue,
    dataPoints,
    lastCalculated,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'experiment_correlations';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExperimentCorrelation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('experiment_id')) {
      context.handle(
        _experimentIdMeta,
        experimentId.isAcceptableOrUnknown(
          data['experiment_id']!,
          _experimentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_experimentIdMeta);
    }
    if (data.containsKey('metric_name')) {
      context.handle(
        _metricNameMeta,
        metricName.isAcceptableOrUnknown(data['metric_name']!, _metricNameMeta),
      );
    } else if (isInserting) {
      context.missing(_metricNameMeta);
    }
    if (data.containsKey('baseline_value')) {
      context.handle(
        _baselineValueMeta,
        baselineValue.isAcceptableOrUnknown(
          data['baseline_value']!,
          _baselineValueMeta,
        ),
      );
    }
    if (data.containsKey('current_value')) {
      context.handle(
        _currentValueMeta,
        currentValue.isAcceptableOrUnknown(
          data['current_value']!,
          _currentValueMeta,
        ),
      );
    }
    if (data.containsKey('percent_change')) {
      context.handle(
        _percentChangeMeta,
        percentChange.isAcceptableOrUnknown(
          data['percent_change']!,
          _percentChangeMeta,
        ),
      );
    }
    if (data.containsKey('p_value')) {
      context.handle(
        _pValueMeta,
        pValue.isAcceptableOrUnknown(data['p_value']!, _pValueMeta),
      );
    }
    if (data.containsKey('data_points')) {
      context.handle(
        _dataPointsMeta,
        dataPoints.isAcceptableOrUnknown(data['data_points']!, _dataPointsMeta),
      );
    }
    if (data.containsKey('last_calculated')) {
      context.handle(
        _lastCalculatedMeta,
        lastCalculated.isAcceptableOrUnknown(
          data['last_calculated']!,
          _lastCalculatedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExperimentCorrelation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExperimentCorrelation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      experimentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}experiment_id'],
      )!,
      metricName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metric_name'],
      )!,
      baselineValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}baseline_value'],
      ),
      currentValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}current_value'],
      ),
      percentChange: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}percent_change'],
      ),
      pValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}p_value'],
      ),
      dataPoints: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}data_points'],
      )!,
      lastCalculated: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_calculated'],
      )!,
    );
  }

  @override
  $ExperimentCorrelationsTable createAlias(String alias) {
    return $ExperimentCorrelationsTable(attachedDatabase, alias);
  }
}

class ExperimentCorrelation extends DataClass
    implements Insertable<ExperimentCorrelation> {
  final int id;

  /// Reference to the experiment
  final int experimentId;

  /// Health metric name (steps, heart_rate, sleep_duration, etc.)
  final String metricName;

  /// Baseline value before experiment (average of pre-experiment period)
  final double? baselineValue;

  /// Current value during experiment (rolling average)
  final double? currentValue;

  /// Percentage change from baseline
  final double? percentChange;

  /// Statistical significance (p-value if calculated)
  final double? pValue;

  /// Number of data points used in calculation
  final int dataPoints;

  /// Last calculation timestamp
  final DateTime lastCalculated;
  const ExperimentCorrelation({
    required this.id,
    required this.experimentId,
    required this.metricName,
    this.baselineValue,
    this.currentValue,
    this.percentChange,
    this.pValue,
    required this.dataPoints,
    required this.lastCalculated,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['experiment_id'] = Variable<int>(experimentId);
    map['metric_name'] = Variable<String>(metricName);
    if (!nullToAbsent || baselineValue != null) {
      map['baseline_value'] = Variable<double>(baselineValue);
    }
    if (!nullToAbsent || currentValue != null) {
      map['current_value'] = Variable<double>(currentValue);
    }
    if (!nullToAbsent || percentChange != null) {
      map['percent_change'] = Variable<double>(percentChange);
    }
    if (!nullToAbsent || pValue != null) {
      map['p_value'] = Variable<double>(pValue);
    }
    map['data_points'] = Variable<int>(dataPoints);
    map['last_calculated'] = Variable<DateTime>(lastCalculated);
    return map;
  }

  ExperimentCorrelationsCompanion toCompanion(bool nullToAbsent) {
    return ExperimentCorrelationsCompanion(
      id: Value(id),
      experimentId: Value(experimentId),
      metricName: Value(metricName),
      baselineValue: baselineValue == null && nullToAbsent
          ? const Value.absent()
          : Value(baselineValue),
      currentValue: currentValue == null && nullToAbsent
          ? const Value.absent()
          : Value(currentValue),
      percentChange: percentChange == null && nullToAbsent
          ? const Value.absent()
          : Value(percentChange),
      pValue: pValue == null && nullToAbsent
          ? const Value.absent()
          : Value(pValue),
      dataPoints: Value(dataPoints),
      lastCalculated: Value(lastCalculated),
    );
  }

  factory ExperimentCorrelation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExperimentCorrelation(
      id: serializer.fromJson<int>(json['id']),
      experimentId: serializer.fromJson<int>(json['experimentId']),
      metricName: serializer.fromJson<String>(json['metricName']),
      baselineValue: serializer.fromJson<double?>(json['baselineValue']),
      currentValue: serializer.fromJson<double?>(json['currentValue']),
      percentChange: serializer.fromJson<double?>(json['percentChange']),
      pValue: serializer.fromJson<double?>(json['pValue']),
      dataPoints: serializer.fromJson<int>(json['dataPoints']),
      lastCalculated: serializer.fromJson<DateTime>(json['lastCalculated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'experimentId': serializer.toJson<int>(experimentId),
      'metricName': serializer.toJson<String>(metricName),
      'baselineValue': serializer.toJson<double?>(baselineValue),
      'currentValue': serializer.toJson<double?>(currentValue),
      'percentChange': serializer.toJson<double?>(percentChange),
      'pValue': serializer.toJson<double?>(pValue),
      'dataPoints': serializer.toJson<int>(dataPoints),
      'lastCalculated': serializer.toJson<DateTime>(lastCalculated),
    };
  }

  ExperimentCorrelation copyWith({
    int? id,
    int? experimentId,
    String? metricName,
    Value<double?> baselineValue = const Value.absent(),
    Value<double?> currentValue = const Value.absent(),
    Value<double?> percentChange = const Value.absent(),
    Value<double?> pValue = const Value.absent(),
    int? dataPoints,
    DateTime? lastCalculated,
  }) => ExperimentCorrelation(
    id: id ?? this.id,
    experimentId: experimentId ?? this.experimentId,
    metricName: metricName ?? this.metricName,
    baselineValue: baselineValue.present
        ? baselineValue.value
        : this.baselineValue,
    currentValue: currentValue.present ? currentValue.value : this.currentValue,
    percentChange: percentChange.present
        ? percentChange.value
        : this.percentChange,
    pValue: pValue.present ? pValue.value : this.pValue,
    dataPoints: dataPoints ?? this.dataPoints,
    lastCalculated: lastCalculated ?? this.lastCalculated,
  );
  ExperimentCorrelation copyWithCompanion(
    ExperimentCorrelationsCompanion data,
  ) {
    return ExperimentCorrelation(
      id: data.id.present ? data.id.value : this.id,
      experimentId: data.experimentId.present
          ? data.experimentId.value
          : this.experimentId,
      metricName: data.metricName.present
          ? data.metricName.value
          : this.metricName,
      baselineValue: data.baselineValue.present
          ? data.baselineValue.value
          : this.baselineValue,
      currentValue: data.currentValue.present
          ? data.currentValue.value
          : this.currentValue,
      percentChange: data.percentChange.present
          ? data.percentChange.value
          : this.percentChange,
      pValue: data.pValue.present ? data.pValue.value : this.pValue,
      dataPoints: data.dataPoints.present
          ? data.dataPoints.value
          : this.dataPoints,
      lastCalculated: data.lastCalculated.present
          ? data.lastCalculated.value
          : this.lastCalculated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExperimentCorrelation(')
          ..write('id: $id, ')
          ..write('experimentId: $experimentId, ')
          ..write('metricName: $metricName, ')
          ..write('baselineValue: $baselineValue, ')
          ..write('currentValue: $currentValue, ')
          ..write('percentChange: $percentChange, ')
          ..write('pValue: $pValue, ')
          ..write('dataPoints: $dataPoints, ')
          ..write('lastCalculated: $lastCalculated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    experimentId,
    metricName,
    baselineValue,
    currentValue,
    percentChange,
    pValue,
    dataPoints,
    lastCalculated,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExperimentCorrelation &&
          other.id == this.id &&
          other.experimentId == this.experimentId &&
          other.metricName == this.metricName &&
          other.baselineValue == this.baselineValue &&
          other.currentValue == this.currentValue &&
          other.percentChange == this.percentChange &&
          other.pValue == this.pValue &&
          other.dataPoints == this.dataPoints &&
          other.lastCalculated == this.lastCalculated);
}

class ExperimentCorrelationsCompanion
    extends UpdateCompanion<ExperimentCorrelation> {
  final Value<int> id;
  final Value<int> experimentId;
  final Value<String> metricName;
  final Value<double?> baselineValue;
  final Value<double?> currentValue;
  final Value<double?> percentChange;
  final Value<double?> pValue;
  final Value<int> dataPoints;
  final Value<DateTime> lastCalculated;
  const ExperimentCorrelationsCompanion({
    this.id = const Value.absent(),
    this.experimentId = const Value.absent(),
    this.metricName = const Value.absent(),
    this.baselineValue = const Value.absent(),
    this.currentValue = const Value.absent(),
    this.percentChange = const Value.absent(),
    this.pValue = const Value.absent(),
    this.dataPoints = const Value.absent(),
    this.lastCalculated = const Value.absent(),
  });
  ExperimentCorrelationsCompanion.insert({
    this.id = const Value.absent(),
    required int experimentId,
    required String metricName,
    this.baselineValue = const Value.absent(),
    this.currentValue = const Value.absent(),
    this.percentChange = const Value.absent(),
    this.pValue = const Value.absent(),
    this.dataPoints = const Value.absent(),
    this.lastCalculated = const Value.absent(),
  }) : experimentId = Value(experimentId),
       metricName = Value(metricName);
  static Insertable<ExperimentCorrelation> custom({
    Expression<int>? id,
    Expression<int>? experimentId,
    Expression<String>? metricName,
    Expression<double>? baselineValue,
    Expression<double>? currentValue,
    Expression<double>? percentChange,
    Expression<double>? pValue,
    Expression<int>? dataPoints,
    Expression<DateTime>? lastCalculated,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (experimentId != null) 'experiment_id': experimentId,
      if (metricName != null) 'metric_name': metricName,
      if (baselineValue != null) 'baseline_value': baselineValue,
      if (currentValue != null) 'current_value': currentValue,
      if (percentChange != null) 'percent_change': percentChange,
      if (pValue != null) 'p_value': pValue,
      if (dataPoints != null) 'data_points': dataPoints,
      if (lastCalculated != null) 'last_calculated': lastCalculated,
    });
  }

  ExperimentCorrelationsCompanion copyWith({
    Value<int>? id,
    Value<int>? experimentId,
    Value<String>? metricName,
    Value<double?>? baselineValue,
    Value<double?>? currentValue,
    Value<double?>? percentChange,
    Value<double?>? pValue,
    Value<int>? dataPoints,
    Value<DateTime>? lastCalculated,
  }) {
    return ExperimentCorrelationsCompanion(
      id: id ?? this.id,
      experimentId: experimentId ?? this.experimentId,
      metricName: metricName ?? this.metricName,
      baselineValue: baselineValue ?? this.baselineValue,
      currentValue: currentValue ?? this.currentValue,
      percentChange: percentChange ?? this.percentChange,
      pValue: pValue ?? this.pValue,
      dataPoints: dataPoints ?? this.dataPoints,
      lastCalculated: lastCalculated ?? this.lastCalculated,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (experimentId.present) {
      map['experiment_id'] = Variable<int>(experimentId.value);
    }
    if (metricName.present) {
      map['metric_name'] = Variable<String>(metricName.value);
    }
    if (baselineValue.present) {
      map['baseline_value'] = Variable<double>(baselineValue.value);
    }
    if (currentValue.present) {
      map['current_value'] = Variable<double>(currentValue.value);
    }
    if (percentChange.present) {
      map['percent_change'] = Variable<double>(percentChange.value);
    }
    if (pValue.present) {
      map['p_value'] = Variable<double>(pValue.value);
    }
    if (dataPoints.present) {
      map['data_points'] = Variable<int>(dataPoints.value);
    }
    if (lastCalculated.present) {
      map['last_calculated'] = Variable<DateTime>(lastCalculated.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExperimentCorrelationsCompanion(')
          ..write('id: $id, ')
          ..write('experimentId: $experimentId, ')
          ..write('metricName: $metricName, ')
          ..write('baselineValue: $baselineValue, ')
          ..write('currentValue: $currentValue, ')
          ..write('percentChange: $percentChange, ')
          ..write('pValue: $pValue, ')
          ..write('dataPoints: $dataPoints, ')
          ..write('lastCalculated: $lastCalculated')
          ..write(')'))
        .toString();
  }
}

class $UserProfilesTable extends UserProfiles
    with TableInfo<$UserProfilesTable, UserProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _firstNameMeta = const VerificationMeta(
    'firstName',
  );
  @override
  late final GeneratedColumn<String> firstName = GeneratedColumn<String>(
    'first_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastNameMeta = const VerificationMeta(
    'lastName',
  );
  @override
  late final GeneratedColumn<String> lastName = GeneratedColumn<String>(
    'last_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _biologicalSexMeta = const VerificationMeta(
    'biologicalSex',
  );
  @override
  late final GeneratedColumn<String> biologicalSex = GeneratedColumn<String>(
    'biological_sex',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateOfBirthMeta = const VerificationMeta(
    'dateOfBirth',
  );
  @override
  late final GeneratedColumn<DateTime> dateOfBirth = GeneratedColumn<DateTime>(
    'date_of_birth',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    firstName,
    lastName,
    biologicalSex,
    dateOfBirth,
    email,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('first_name')) {
      context.handle(
        _firstNameMeta,
        firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta),
      );
    }
    if (data.containsKey('last_name')) {
      context.handle(
        _lastNameMeta,
        lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta),
      );
    }
    if (data.containsKey('biological_sex')) {
      context.handle(
        _biologicalSexMeta,
        biologicalSex.isAcceptableOrUnknown(
          data['biological_sex']!,
          _biologicalSexMeta,
        ),
      );
    }
    if (data.containsKey('date_of_birth')) {
      context.handle(
        _dateOfBirthMeta,
        dateOfBirth.isAcceptableOrUnknown(
          data['date_of_birth']!,
          _dateOfBirthMeta,
        ),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      firstName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_name'],
      ),
      lastName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_name'],
      ),
      biologicalSex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}biological_sex'],
      ),
      dateOfBirth: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_of_birth'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserProfilesTable createAlias(String alias) {
    return $UserProfilesTable(attachedDatabase, alias);
  }
}

class UserProfile extends DataClass implements Insertable<UserProfile> {
  final int id;
  final String? firstName;
  final String? lastName;
  final String? biologicalSex;
  final DateTime? dateOfBirth;
  final String? email;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const UserProfile({
    required this.id,
    this.firstName,
    this.lastName,
    this.biologicalSex,
    this.dateOfBirth,
    this.email,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || firstName != null) {
      map['first_name'] = Variable<String>(firstName);
    }
    if (!nullToAbsent || lastName != null) {
      map['last_name'] = Variable<String>(lastName);
    }
    if (!nullToAbsent || biologicalSex != null) {
      map['biological_sex'] = Variable<String>(biologicalSex);
    }
    if (!nullToAbsent || dateOfBirth != null) {
      map['date_of_birth'] = Variable<DateTime>(dateOfBirth);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      id: Value(id),
      firstName: firstName == null && nullToAbsent
          ? const Value.absent()
          : Value(firstName),
      lastName: lastName == null && nullToAbsent
          ? const Value.absent()
          : Value(lastName),
      biologicalSex: biologicalSex == null && nullToAbsent
          ? const Value.absent()
          : Value(biologicalSex),
      dateOfBirth: dateOfBirth == null && nullToAbsent
          ? const Value.absent()
          : Value(dateOfBirth),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfile(
      id: serializer.fromJson<int>(json['id']),
      firstName: serializer.fromJson<String?>(json['firstName']),
      lastName: serializer.fromJson<String?>(json['lastName']),
      biologicalSex: serializer.fromJson<String?>(json['biologicalSex']),
      dateOfBirth: serializer.fromJson<DateTime?>(json['dateOfBirth']),
      email: serializer.fromJson<String?>(json['email']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'firstName': serializer.toJson<String?>(firstName),
      'lastName': serializer.toJson<String?>(lastName),
      'biologicalSex': serializer.toJson<String?>(biologicalSex),
      'dateOfBirth': serializer.toJson<DateTime?>(dateOfBirth),
      'email': serializer.toJson<String?>(email),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserProfile copyWith({
    int? id,
    Value<String?> firstName = const Value.absent(),
    Value<String?> lastName = const Value.absent(),
    Value<String?> biologicalSex = const Value.absent(),
    Value<DateTime?> dateOfBirth = const Value.absent(),
    Value<String?> email = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => UserProfile(
    id: id ?? this.id,
    firstName: firstName.present ? firstName.value : this.firstName,
    lastName: lastName.present ? lastName.value : this.lastName,
    biologicalSex: biologicalSex.present
        ? biologicalSex.value
        : this.biologicalSex,
    dateOfBirth: dateOfBirth.present ? dateOfBirth.value : this.dateOfBirth,
    email: email.present ? email.value : this.email,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserProfile copyWithCompanion(UserProfilesCompanion data) {
    return UserProfile(
      id: data.id.present ? data.id.value : this.id,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      biologicalSex: data.biologicalSex.present
          ? data.biologicalSex.value
          : this.biologicalSex,
      dateOfBirth: data.dateOfBirth.present
          ? data.dateOfBirth.value
          : this.dateOfBirth,
      email: data.email.present ? data.email.value : this.email,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfile(')
          ..write('id: $id, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('biologicalSex: $biologicalSex, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('email: $email, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    firstName,
    lastName,
    biologicalSex,
    dateOfBirth,
    email,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfile &&
          other.id == this.id &&
          other.firstName == this.firstName &&
          other.lastName == this.lastName &&
          other.biologicalSex == this.biologicalSex &&
          other.dateOfBirth == this.dateOfBirth &&
          other.email == this.email &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfile> {
  final Value<int> id;
  final Value<String?> firstName;
  final Value<String?> lastName;
  final Value<String?> biologicalSex;
  final Value<DateTime?> dateOfBirth;
  final Value<String?> email;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const UserProfilesCompanion({
    this.id = const Value.absent(),
    this.firstName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.biologicalSex = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.email = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    this.id = const Value.absent(),
    this.firstName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.biologicalSex = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.email = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<UserProfile> custom({
    Expression<int>? id,
    Expression<String>? firstName,
    Expression<String>? lastName,
    Expression<String>? biologicalSex,
    Expression<DateTime>? dateOfBirth,
    Expression<String>? email,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (firstName != null) 'first_name': firstName,
      if (lastName != null) 'last_name': lastName,
      if (biologicalSex != null) 'biological_sex': biologicalSex,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (email != null) 'email': email,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UserProfilesCompanion copyWith({
    Value<int>? id,
    Value<String?>? firstName,
    Value<String?>? lastName,
    Value<String?>? biologicalSex,
    Value<DateTime?>? dateOfBirth,
    Value<String?>? email,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return UserProfilesCompanion(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      biologicalSex: biologicalSex ?? this.biologicalSex,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      email: email ?? this.email,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (biologicalSex.present) {
      map['biological_sex'] = Variable<String>(biologicalSex.value);
    }
    if (dateOfBirth.present) {
      map['date_of_birth'] = Variable<DateTime>(dateOfBirth.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('id: $id, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('biologicalSex: $biologicalSex, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('email: $email, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $HealthSyncsTable extends HealthSyncs
    with TableInfo<$HealthSyncsTable, HealthSync> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthSyncsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _okMeta = const VerificationMeta('ok');
  @override
  late final GeneratedColumn<bool> ok = GeneratedColumn<bool>(
    'ok',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ok" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, startedAt, endedAt, ok, message];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_syncs';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthSync> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('ok')) {
      context.handle(_okMeta, ok.isAcceptableOrUnknown(data['ok']!, _okMeta));
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthSync map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthSync(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      ok: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ok'],
      )!,
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      ),
    );
  }

  @override
  $HealthSyncsTable createAlias(String alias) {
    return $HealthSyncsTable(attachedDatabase, alias);
  }
}

class HealthSync extends DataClass implements Insertable<HealthSync> {
  final int id;
  final DateTime startedAt;
  final DateTime? endedAt;
  final bool ok;
  final String? message;
  const HealthSync({
    required this.id,
    required this.startedAt,
    this.endedAt,
    required this.ok,
    this.message,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    map['ok'] = Variable<bool>(ok);
    if (!nullToAbsent || message != null) {
      map['message'] = Variable<String>(message);
    }
    return map;
  }

  HealthSyncsCompanion toCompanion(bool nullToAbsent) {
    return HealthSyncsCompanion(
      id: Value(id),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      ok: Value(ok),
      message: message == null && nullToAbsent
          ? const Value.absent()
          : Value(message),
    );
  }

  factory HealthSync.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthSync(
      id: serializer.fromJson<int>(json['id']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      ok: serializer.fromJson<bool>(json['ok']),
      message: serializer.fromJson<String?>(json['message']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'ok': serializer.toJson<bool>(ok),
      'message': serializer.toJson<String?>(message),
    };
  }

  HealthSync copyWith({
    int? id,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    bool? ok,
    Value<String?> message = const Value.absent(),
  }) => HealthSync(
    id: id ?? this.id,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    ok: ok ?? this.ok,
    message: message.present ? message.value : this.message,
  );
  HealthSync copyWithCompanion(HealthSyncsCompanion data) {
    return HealthSync(
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      ok: data.ok.present ? data.ok.value : this.ok,
      message: data.message.present ? data.message.value : this.message,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthSync(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('ok: $ok, ')
          ..write('message: $message')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, startedAt, endedAt, ok, message);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthSync &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.ok == this.ok &&
          other.message == this.message);
}

class HealthSyncsCompanion extends UpdateCompanion<HealthSync> {
  final Value<int> id;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<bool> ok;
  final Value<String?> message;
  const HealthSyncsCompanion({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.ok = const Value.absent(),
    this.message = const Value.absent(),
  });
  HealthSyncsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.ok = const Value.absent(),
    this.message = const Value.absent(),
  }) : startedAt = Value(startedAt);
  static Insertable<HealthSync> custom({
    Expression<int>? id,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<bool>? ok,
    Expression<String>? message,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (ok != null) 'ok': ok,
      if (message != null) 'message': message,
    });
  }

  HealthSyncsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<bool>? ok,
    Value<String?>? message,
  }) {
    return HealthSyncsCompanion(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      ok: ok ?? this.ok,
      message: message ?? this.message,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (ok.present) {
      map['ok'] = Variable<bool>(ok.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthSyncsCompanion(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('ok: $ok, ')
          ..write('message: $message')
          ..write(')'))
        .toString();
  }
}

class $DailyStepsTable extends DailySteps
    with TableInfo<$DailyStepsTable, DailyStep> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyStepsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ymdMeta = const VerificationMeta('ymd');
  @override
  late final GeneratedColumn<int> ymd = GeneratedColumn<int>(
    'ymd',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<int> steps = GeneratedColumn<int>(
    'steps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [ymd, steps, source];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_steps';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyStep> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ymd')) {
      context.handle(
        _ymdMeta,
        ymd.isAcceptableOrUnknown(data['ymd']!, _ymdMeta),
      );
    }
    if (data.containsKey('steps')) {
      context.handle(
        _stepsMeta,
        steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ymd};
  @override
  DailyStep map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyStep(
      ymd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ymd'],
      )!,
      steps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}steps'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $DailyStepsTable createAlias(String alias) {
    return $DailyStepsTable(attachedDatabase, alias);
  }
}

class DailyStep extends DataClass implements Insertable<DailyStep> {
  final int ymd;
  final int steps;
  final String? source;
  const DailyStep({required this.ymd, required this.steps, this.source});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ymd'] = Variable<int>(ymd);
    map['steps'] = Variable<int>(steps);
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  DailyStepsCompanion toCompanion(bool nullToAbsent) {
    return DailyStepsCompanion(
      ymd: Value(ymd),
      steps: Value(steps),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory DailyStep.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyStep(
      ymd: serializer.fromJson<int>(json['ymd']),
      steps: serializer.fromJson<int>(json['steps']),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ymd': serializer.toJson<int>(ymd),
      'steps': serializer.toJson<int>(steps),
      'source': serializer.toJson<String?>(source),
    };
  }

  DailyStep copyWith({
    int? ymd,
    int? steps,
    Value<String?> source = const Value.absent(),
  }) => DailyStep(
    ymd: ymd ?? this.ymd,
    steps: steps ?? this.steps,
    source: source.present ? source.value : this.source,
  );
  DailyStep copyWithCompanion(DailyStepsCompanion data) {
    return DailyStep(
      ymd: data.ymd.present ? data.ymd.value : this.ymd,
      steps: data.steps.present ? data.steps.value : this.steps,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyStep(')
          ..write('ymd: $ymd, ')
          ..write('steps: $steps, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ymd, steps, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyStep &&
          other.ymd == this.ymd &&
          other.steps == this.steps &&
          other.source == this.source);
}

class DailyStepsCompanion extends UpdateCompanion<DailyStep> {
  final Value<int> ymd;
  final Value<int> steps;
  final Value<String?> source;
  const DailyStepsCompanion({
    this.ymd = const Value.absent(),
    this.steps = const Value.absent(),
    this.source = const Value.absent(),
  });
  DailyStepsCompanion.insert({
    this.ymd = const Value.absent(),
    this.steps = const Value.absent(),
    this.source = const Value.absent(),
  });
  static Insertable<DailyStep> custom({
    Expression<int>? ymd,
    Expression<int>? steps,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (ymd != null) 'ymd': ymd,
      if (steps != null) 'steps': steps,
      if (source != null) 'source': source,
    });
  }

  DailyStepsCompanion copyWith({
    Value<int>? ymd,
    Value<int>? steps,
    Value<String?>? source,
  }) {
    return DailyStepsCompanion(
      ymd: ymd ?? this.ymd,
      steps: steps ?? this.steps,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ymd.present) {
      map['ymd'] = Variable<int>(ymd.value);
    }
    if (steps.present) {
      map['steps'] = Variable<int>(steps.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyStepsCompanion(')
          ..write('ymd: $ymd, ')
          ..write('steps: $steps, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $ActiveEnergyDailyTable extends ActiveEnergyDaily
    with TableInfo<$ActiveEnergyDailyTable, ActiveEnergyDailyData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActiveEnergyDailyTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ymdMeta = const VerificationMeta('ymd');
  @override
  late final GeneratedColumn<int> ymd = GeneratedColumn<int>(
    'ymd',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<double> kcal = GeneratedColumn<double>(
    'kcal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [ymd, kcal, source];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'active_energy_daily';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActiveEnergyDailyData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ymd')) {
      context.handle(
        _ymdMeta,
        ymd.isAcceptableOrUnknown(data['ymd']!, _ymdMeta),
      );
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ymd};
  @override
  ActiveEnergyDailyData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActiveEnergyDailyData(
      ymd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ymd'],
      )!,
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $ActiveEnergyDailyTable createAlias(String alias) {
    return $ActiveEnergyDailyTable(attachedDatabase, alias);
  }
}

class ActiveEnergyDailyData extends DataClass
    implements Insertable<ActiveEnergyDailyData> {
  final int ymd;
  final double kcal;
  final String? source;
  const ActiveEnergyDailyData({
    required this.ymd,
    required this.kcal,
    this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ymd'] = Variable<int>(ymd);
    map['kcal'] = Variable<double>(kcal);
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  ActiveEnergyDailyCompanion toCompanion(bool nullToAbsent) {
    return ActiveEnergyDailyCompanion(
      ymd: Value(ymd),
      kcal: Value(kcal),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory ActiveEnergyDailyData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActiveEnergyDailyData(
      ymd: serializer.fromJson<int>(json['ymd']),
      kcal: serializer.fromJson<double>(json['kcal']),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ymd': serializer.toJson<int>(ymd),
      'kcal': serializer.toJson<double>(kcal),
      'source': serializer.toJson<String?>(source),
    };
  }

  ActiveEnergyDailyData copyWith({
    int? ymd,
    double? kcal,
    Value<String?> source = const Value.absent(),
  }) => ActiveEnergyDailyData(
    ymd: ymd ?? this.ymd,
    kcal: kcal ?? this.kcal,
    source: source.present ? source.value : this.source,
  );
  ActiveEnergyDailyData copyWithCompanion(ActiveEnergyDailyCompanion data) {
    return ActiveEnergyDailyData(
      ymd: data.ymd.present ? data.ymd.value : this.ymd,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActiveEnergyDailyData(')
          ..write('ymd: $ymd, ')
          ..write('kcal: $kcal, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ymd, kcal, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActiveEnergyDailyData &&
          other.ymd == this.ymd &&
          other.kcal == this.kcal &&
          other.source == this.source);
}

class ActiveEnergyDailyCompanion
    extends UpdateCompanion<ActiveEnergyDailyData> {
  final Value<int> ymd;
  final Value<double> kcal;
  final Value<String?> source;
  const ActiveEnergyDailyCompanion({
    this.ymd = const Value.absent(),
    this.kcal = const Value.absent(),
    this.source = const Value.absent(),
  });
  ActiveEnergyDailyCompanion.insert({
    this.ymd = const Value.absent(),
    this.kcal = const Value.absent(),
    this.source = const Value.absent(),
  });
  static Insertable<ActiveEnergyDailyData> custom({
    Expression<int>? ymd,
    Expression<double>? kcal,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (ymd != null) 'ymd': ymd,
      if (kcal != null) 'kcal': kcal,
      if (source != null) 'source': source,
    });
  }

  ActiveEnergyDailyCompanion copyWith({
    Value<int>? ymd,
    Value<double>? kcal,
    Value<String?>? source,
  }) {
    return ActiveEnergyDailyCompanion(
      ymd: ymd ?? this.ymd,
      kcal: kcal ?? this.kcal,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ymd.present) {
      map['ymd'] = Variable<int>(ymd.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<double>(kcal.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActiveEnergyDailyCompanion(')
          ..write('ymd: $ymd, ')
          ..write('kcal: $kcal, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $DistanceDailyTable extends DistanceDaily
    with TableInfo<$DistanceDailyTable, DistanceDailyData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DistanceDailyTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ymdMeta = const VerificationMeta('ymd');
  @override
  late final GeneratedColumn<int> ymd = GeneratedColumn<int>(
    'ymd',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _metersMeta = const VerificationMeta('meters');
  @override
  late final GeneratedColumn<double> meters = GeneratedColumn<double>(
    'meters',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [ymd, meters, source];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'distance_daily';
  @override
  VerificationContext validateIntegrity(
    Insertable<DistanceDailyData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ymd')) {
      context.handle(
        _ymdMeta,
        ymd.isAcceptableOrUnknown(data['ymd']!, _ymdMeta),
      );
    }
    if (data.containsKey('meters')) {
      context.handle(
        _metersMeta,
        meters.isAcceptableOrUnknown(data['meters']!, _metersMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ymd};
  @override
  DistanceDailyData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DistanceDailyData(
      ymd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ymd'],
      )!,
      meters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}meters'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $DistanceDailyTable createAlias(String alias) {
    return $DistanceDailyTable(attachedDatabase, alias);
  }
}

class DistanceDailyData extends DataClass
    implements Insertable<DistanceDailyData> {
  final int ymd;
  final double meters;
  final String? source;
  const DistanceDailyData({
    required this.ymd,
    required this.meters,
    this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ymd'] = Variable<int>(ymd);
    map['meters'] = Variable<double>(meters);
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  DistanceDailyCompanion toCompanion(bool nullToAbsent) {
    return DistanceDailyCompanion(
      ymd: Value(ymd),
      meters: Value(meters),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory DistanceDailyData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DistanceDailyData(
      ymd: serializer.fromJson<int>(json['ymd']),
      meters: serializer.fromJson<double>(json['meters']),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ymd': serializer.toJson<int>(ymd),
      'meters': serializer.toJson<double>(meters),
      'source': serializer.toJson<String?>(source),
    };
  }

  DistanceDailyData copyWith({
    int? ymd,
    double? meters,
    Value<String?> source = const Value.absent(),
  }) => DistanceDailyData(
    ymd: ymd ?? this.ymd,
    meters: meters ?? this.meters,
    source: source.present ? source.value : this.source,
  );
  DistanceDailyData copyWithCompanion(DistanceDailyCompanion data) {
    return DistanceDailyData(
      ymd: data.ymd.present ? data.ymd.value : this.ymd,
      meters: data.meters.present ? data.meters.value : this.meters,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DistanceDailyData(')
          ..write('ymd: $ymd, ')
          ..write('meters: $meters, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ymd, meters, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DistanceDailyData &&
          other.ymd == this.ymd &&
          other.meters == this.meters &&
          other.source == this.source);
}

class DistanceDailyCompanion extends UpdateCompanion<DistanceDailyData> {
  final Value<int> ymd;
  final Value<double> meters;
  final Value<String?> source;
  const DistanceDailyCompanion({
    this.ymd = const Value.absent(),
    this.meters = const Value.absent(),
    this.source = const Value.absent(),
  });
  DistanceDailyCompanion.insert({
    this.ymd = const Value.absent(),
    this.meters = const Value.absent(),
    this.source = const Value.absent(),
  });
  static Insertable<DistanceDailyData> custom({
    Expression<int>? ymd,
    Expression<double>? meters,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (ymd != null) 'ymd': ymd,
      if (meters != null) 'meters': meters,
      if (source != null) 'source': source,
    });
  }

  DistanceDailyCompanion copyWith({
    Value<int>? ymd,
    Value<double>? meters,
    Value<String?>? source,
  }) {
    return DistanceDailyCompanion(
      ymd: ymd ?? this.ymd,
      meters: meters ?? this.meters,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ymd.present) {
      map['ymd'] = Variable<int>(ymd.value);
    }
    if (meters.present) {
      map['meters'] = Variable<double>(meters.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DistanceDailyCompanion(')
          ..write('ymd: $ymd, ')
          ..write('meters: $meters, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $HrSamplesTable extends HrSamples
    with TableInfo<$HrSamplesTable, HrSample> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HrSamplesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _tsMeta = const VerificationMeta('ts');
  @override
  late final GeneratedColumn<DateTime> ts = GeneratedColumn<DateTime>(
    'ts',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bpmMeta = const VerificationMeta('bpm');
  @override
  late final GeneratedColumn<double> bpm = GeneratedColumn<double>(
    'bpm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, ts, bpm, source];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hr_samples';
  @override
  VerificationContext validateIntegrity(
    Insertable<HrSample> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ts')) {
      context.handle(_tsMeta, ts.isAcceptableOrUnknown(data['ts']!, _tsMeta));
    } else if (isInserting) {
      context.missing(_tsMeta);
    }
    if (data.containsKey('bpm')) {
      context.handle(
        _bpmMeta,
        bpm.isAcceptableOrUnknown(data['bpm']!, _bpmMeta),
      );
    } else if (isInserting) {
      context.missing(_bpmMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HrSample map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HrSample(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ts: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ts'],
      )!,
      bpm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bpm'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $HrSamplesTable createAlias(String alias) {
    return $HrSamplesTable(attachedDatabase, alias);
  }
}

class HrSample extends DataClass implements Insertable<HrSample> {
  final int id;
  final DateTime ts;
  final double bpm;
  final String? source;
  const HrSample({
    required this.id,
    required this.ts,
    required this.bpm,
    this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['ts'] = Variable<DateTime>(ts);
    map['bpm'] = Variable<double>(bpm);
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  HrSamplesCompanion toCompanion(bool nullToAbsent) {
    return HrSamplesCompanion(
      id: Value(id),
      ts: Value(ts),
      bpm: Value(bpm),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory HrSample.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HrSample(
      id: serializer.fromJson<int>(json['id']),
      ts: serializer.fromJson<DateTime>(json['ts']),
      bpm: serializer.fromJson<double>(json['bpm']),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ts': serializer.toJson<DateTime>(ts),
      'bpm': serializer.toJson<double>(bpm),
      'source': serializer.toJson<String?>(source),
    };
  }

  HrSample copyWith({
    int? id,
    DateTime? ts,
    double? bpm,
    Value<String?> source = const Value.absent(),
  }) => HrSample(
    id: id ?? this.id,
    ts: ts ?? this.ts,
    bpm: bpm ?? this.bpm,
    source: source.present ? source.value : this.source,
  );
  HrSample copyWithCompanion(HrSamplesCompanion data) {
    return HrSample(
      id: data.id.present ? data.id.value : this.id,
      ts: data.ts.present ? data.ts.value : this.ts,
      bpm: data.bpm.present ? data.bpm.value : this.bpm,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HrSample(')
          ..write('id: $id, ')
          ..write('ts: $ts, ')
          ..write('bpm: $bpm, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, ts, bpm, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HrSample &&
          other.id == this.id &&
          other.ts == this.ts &&
          other.bpm == this.bpm &&
          other.source == this.source);
}

class HrSamplesCompanion extends UpdateCompanion<HrSample> {
  final Value<int> id;
  final Value<DateTime> ts;
  final Value<double> bpm;
  final Value<String?> source;
  const HrSamplesCompanion({
    this.id = const Value.absent(),
    this.ts = const Value.absent(),
    this.bpm = const Value.absent(),
    this.source = const Value.absent(),
  });
  HrSamplesCompanion.insert({
    this.id = const Value.absent(),
    required DateTime ts,
    required double bpm,
    this.source = const Value.absent(),
  }) : ts = Value(ts),
       bpm = Value(bpm);
  static Insertable<HrSample> custom({
    Expression<int>? id,
    Expression<DateTime>? ts,
    Expression<double>? bpm,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ts != null) 'ts': ts,
      if (bpm != null) 'bpm': bpm,
      if (source != null) 'source': source,
    });
  }

  HrSamplesCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? ts,
    Value<double>? bpm,
    Value<String?>? source,
  }) {
    return HrSamplesCompanion(
      id: id ?? this.id,
      ts: ts ?? this.ts,
      bpm: bpm ?? this.bpm,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ts.present) {
      map['ts'] = Variable<DateTime>(ts.value);
    }
    if (bpm.present) {
      map['bpm'] = Variable<double>(bpm.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HrSamplesCompanion(')
          ..write('id: $id, ')
          ..write('ts: $ts, ')
          ..write('bpm: $bpm, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $SleepSessionsTable extends SleepSessions
    with TableInfo<$SleepSessionsTable, SleepSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _startMeta = const VerificationMeta('start');
  @override
  late final GeneratedColumn<DateTime> start = GeneratedColumn<DateTime>(
    'start',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endMeta = const VerificationMeta('end');
  @override
  late final GeneratedColumn<DateTime> end = GeneratedColumn<DateTime>(
    'end',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _asleepSecondsMeta = const VerificationMeta(
    'asleepSeconds',
  );
  @override
  late final GeneratedColumn<int> asleepSeconds = GeneratedColumn<int>(
    'asleep_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stageMeta = const VerificationMeta('stage');
  @override
  late final GeneratedColumn<String> stage = GeneratedColumn<String>(
    'stage',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, start, end, asleepSeconds, stage];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('start')) {
      context.handle(
        _startMeta,
        start.isAcceptableOrUnknown(data['start']!, _startMeta),
      );
    } else if (isInserting) {
      context.missing(_startMeta);
    }
    if (data.containsKey('end')) {
      context.handle(
        _endMeta,
        end.isAcceptableOrUnknown(data['end']!, _endMeta),
      );
    } else if (isInserting) {
      context.missing(_endMeta);
    }
    if (data.containsKey('asleep_seconds')) {
      context.handle(
        _asleepSecondsMeta,
        asleepSeconds.isAcceptableOrUnknown(
          data['asleep_seconds']!,
          _asleepSecondsMeta,
        ),
      );
    }
    if (data.containsKey('stage')) {
      context.handle(
        _stageMeta,
        stage.isAcceptableOrUnknown(data['stage']!, _stageMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SleepSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      start: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start'],
      )!,
      end: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end'],
      )!,
      asleepSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}asleep_seconds'],
      ),
      stage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stage'],
      ),
    );
  }

  @override
  $SleepSessionsTable createAlias(String alias) {
    return $SleepSessionsTable(attachedDatabase, alias);
  }
}

class SleepSession extends DataClass implements Insertable<SleepSession> {
  final int id;
  final DateTime start;
  final DateTime end;
  final int? asleepSeconds;
  final String? stage;
  const SleepSession({
    required this.id,
    required this.start,
    required this.end,
    this.asleepSeconds,
    this.stage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['start'] = Variable<DateTime>(start);
    map['end'] = Variable<DateTime>(end);
    if (!nullToAbsent || asleepSeconds != null) {
      map['asleep_seconds'] = Variable<int>(asleepSeconds);
    }
    if (!nullToAbsent || stage != null) {
      map['stage'] = Variable<String>(stage);
    }
    return map;
  }

  SleepSessionsCompanion toCompanion(bool nullToAbsent) {
    return SleepSessionsCompanion(
      id: Value(id),
      start: Value(start),
      end: Value(end),
      asleepSeconds: asleepSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(asleepSeconds),
      stage: stage == null && nullToAbsent
          ? const Value.absent()
          : Value(stage),
    );
  }

  factory SleepSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepSession(
      id: serializer.fromJson<int>(json['id']),
      start: serializer.fromJson<DateTime>(json['start']),
      end: serializer.fromJson<DateTime>(json['end']),
      asleepSeconds: serializer.fromJson<int?>(json['asleepSeconds']),
      stage: serializer.fromJson<String?>(json['stage']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'start': serializer.toJson<DateTime>(start),
      'end': serializer.toJson<DateTime>(end),
      'asleepSeconds': serializer.toJson<int?>(asleepSeconds),
      'stage': serializer.toJson<String?>(stage),
    };
  }

  SleepSession copyWith({
    int? id,
    DateTime? start,
    DateTime? end,
    Value<int?> asleepSeconds = const Value.absent(),
    Value<String?> stage = const Value.absent(),
  }) => SleepSession(
    id: id ?? this.id,
    start: start ?? this.start,
    end: end ?? this.end,
    asleepSeconds: asleepSeconds.present
        ? asleepSeconds.value
        : this.asleepSeconds,
    stage: stage.present ? stage.value : this.stage,
  );
  SleepSession copyWithCompanion(SleepSessionsCompanion data) {
    return SleepSession(
      id: data.id.present ? data.id.value : this.id,
      start: data.start.present ? data.start.value : this.start,
      end: data.end.present ? data.end.value : this.end,
      asleepSeconds: data.asleepSeconds.present
          ? data.asleepSeconds.value
          : this.asleepSeconds,
      stage: data.stage.present ? data.stage.value : this.stage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepSession(')
          ..write('id: $id, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('asleepSeconds: $asleepSeconds, ')
          ..write('stage: $stage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, start, end, asleepSeconds, stage);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepSession &&
          other.id == this.id &&
          other.start == this.start &&
          other.end == this.end &&
          other.asleepSeconds == this.asleepSeconds &&
          other.stage == this.stage);
}

class SleepSessionsCompanion extends UpdateCompanion<SleepSession> {
  final Value<int> id;
  final Value<DateTime> start;
  final Value<DateTime> end;
  final Value<int?> asleepSeconds;
  final Value<String?> stage;
  const SleepSessionsCompanion({
    this.id = const Value.absent(),
    this.start = const Value.absent(),
    this.end = const Value.absent(),
    this.asleepSeconds = const Value.absent(),
    this.stage = const Value.absent(),
  });
  SleepSessionsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime start,
    required DateTime end,
    this.asleepSeconds = const Value.absent(),
    this.stage = const Value.absent(),
  }) : start = Value(start),
       end = Value(end);
  static Insertable<SleepSession> custom({
    Expression<int>? id,
    Expression<DateTime>? start,
    Expression<DateTime>? end,
    Expression<int>? asleepSeconds,
    Expression<String>? stage,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (start != null) 'start': start,
      if (end != null) 'end': end,
      if (asleepSeconds != null) 'asleep_seconds': asleepSeconds,
      if (stage != null) 'stage': stage,
    });
  }

  SleepSessionsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? start,
    Value<DateTime>? end,
    Value<int?>? asleepSeconds,
    Value<String?>? stage,
  }) {
    return SleepSessionsCompanion(
      id: id ?? this.id,
      start: start ?? this.start,
      end: end ?? this.end,
      asleepSeconds: asleepSeconds ?? this.asleepSeconds,
      stage: stage ?? this.stage,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (start.present) {
      map['start'] = Variable<DateTime>(start.value);
    }
    if (end.present) {
      map['end'] = Variable<DateTime>(end.value);
    }
    if (asleepSeconds.present) {
      map['asleep_seconds'] = Variable<int>(asleepSeconds.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(stage.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepSessionsCompanion(')
          ..write('id: $id, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('asleepSeconds: $asleepSeconds, ')
          ..write('stage: $stage')
          ..write(')'))
        .toString();
  }
}

class $BodyMetricsTable extends BodyMetrics
    with TableInfo<$BodyMetricsTable, BodyMetric> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BodyMetricsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ymdMeta = const VerificationMeta('ymd');
  @override
  late final GeneratedColumn<int> ymd = GeneratedColumn<int>(
    'ymd',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<double> weight = GeneratedColumn<double>(
    'weight',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<double> height = GeneratedColumn<double>(
    'height',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bodyFatPercentageMeta = const VerificationMeta(
    'bodyFatPercentage',
  );
  @override
  late final GeneratedColumn<double> bodyFatPercentage =
      GeneratedColumn<double>(
        'body_fat_percentage',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _bodyMassIndexMeta = const VerificationMeta(
    'bodyMassIndex',
  );
  @override
  late final GeneratedColumn<double> bodyMassIndex = GeneratedColumn<double>(
    'body_mass_index',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _leanBodyMassMeta = const VerificationMeta(
    'leanBodyMass',
  );
  @override
  late final GeneratedColumn<double> leanBodyMass = GeneratedColumn<double>(
    'lean_body_mass',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bodyWaterMassMeta = const VerificationMeta(
    'bodyWaterMass',
  );
  @override
  late final GeneratedColumn<double> bodyWaterMass = GeneratedColumn<double>(
    'body_water_mass',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _waistCircumferenceMeta =
      const VerificationMeta('waistCircumference');
  @override
  late final GeneratedColumn<double> waistCircumference =
      GeneratedColumn<double>(
        'waist_circumference',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    ymd,
    weight,
    height,
    bodyFatPercentage,
    bodyMassIndex,
    leanBodyMass,
    bodyWaterMass,
    waistCircumference,
    source,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'body_metrics';
  @override
  VerificationContext validateIntegrity(
    Insertable<BodyMetric> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ymd')) {
      context.handle(
        _ymdMeta,
        ymd.isAcceptableOrUnknown(data['ymd']!, _ymdMeta),
      );
    }
    if (data.containsKey('weight')) {
      context.handle(
        _weightMeta,
        weight.isAcceptableOrUnknown(data['weight']!, _weightMeta),
      );
    }
    if (data.containsKey('height')) {
      context.handle(
        _heightMeta,
        height.isAcceptableOrUnknown(data['height']!, _heightMeta),
      );
    }
    if (data.containsKey('body_fat_percentage')) {
      context.handle(
        _bodyFatPercentageMeta,
        bodyFatPercentage.isAcceptableOrUnknown(
          data['body_fat_percentage']!,
          _bodyFatPercentageMeta,
        ),
      );
    }
    if (data.containsKey('body_mass_index')) {
      context.handle(
        _bodyMassIndexMeta,
        bodyMassIndex.isAcceptableOrUnknown(
          data['body_mass_index']!,
          _bodyMassIndexMeta,
        ),
      );
    }
    if (data.containsKey('lean_body_mass')) {
      context.handle(
        _leanBodyMassMeta,
        leanBodyMass.isAcceptableOrUnknown(
          data['lean_body_mass']!,
          _leanBodyMassMeta,
        ),
      );
    }
    if (data.containsKey('body_water_mass')) {
      context.handle(
        _bodyWaterMassMeta,
        bodyWaterMass.isAcceptableOrUnknown(
          data['body_water_mass']!,
          _bodyWaterMassMeta,
        ),
      );
    }
    if (data.containsKey('waist_circumference')) {
      context.handle(
        _waistCircumferenceMeta,
        waistCircumference.isAcceptableOrUnknown(
          data['waist_circumference']!,
          _waistCircumferenceMeta,
        ),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ymd};
  @override
  BodyMetric map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BodyMetric(
      ymd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ymd'],
      )!,
      weight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight'],
      ),
      height: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height'],
      ),
      bodyFatPercentage: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}body_fat_percentage'],
      ),
      bodyMassIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}body_mass_index'],
      ),
      leanBodyMass: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lean_body_mass'],
      ),
      bodyWaterMass: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}body_water_mass'],
      ),
      waistCircumference: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}waist_circumference'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $BodyMetricsTable createAlias(String alias) {
    return $BodyMetricsTable(attachedDatabase, alias);
  }
}

class BodyMetric extends DataClass implements Insertable<BodyMetric> {
  final int ymd;
  final double? weight;
  final double? height;
  final double? bodyFatPercentage;
  final double? bodyMassIndex;
  final double? leanBodyMass;
  final double? bodyWaterMass;
  final double? waistCircumference;
  final String? source;
  const BodyMetric({
    required this.ymd,
    this.weight,
    this.height,
    this.bodyFatPercentage,
    this.bodyMassIndex,
    this.leanBodyMass,
    this.bodyWaterMass,
    this.waistCircumference,
    this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ymd'] = Variable<int>(ymd);
    if (!nullToAbsent || weight != null) {
      map['weight'] = Variable<double>(weight);
    }
    if (!nullToAbsent || height != null) {
      map['height'] = Variable<double>(height);
    }
    if (!nullToAbsent || bodyFatPercentage != null) {
      map['body_fat_percentage'] = Variable<double>(bodyFatPercentage);
    }
    if (!nullToAbsent || bodyMassIndex != null) {
      map['body_mass_index'] = Variable<double>(bodyMassIndex);
    }
    if (!nullToAbsent || leanBodyMass != null) {
      map['lean_body_mass'] = Variable<double>(leanBodyMass);
    }
    if (!nullToAbsent || bodyWaterMass != null) {
      map['body_water_mass'] = Variable<double>(bodyWaterMass);
    }
    if (!nullToAbsent || waistCircumference != null) {
      map['waist_circumference'] = Variable<double>(waistCircumference);
    }
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  BodyMetricsCompanion toCompanion(bool nullToAbsent) {
    return BodyMetricsCompanion(
      ymd: Value(ymd),
      weight: weight == null && nullToAbsent
          ? const Value.absent()
          : Value(weight),
      height: height == null && nullToAbsent
          ? const Value.absent()
          : Value(height),
      bodyFatPercentage: bodyFatPercentage == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyFatPercentage),
      bodyMassIndex: bodyMassIndex == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyMassIndex),
      leanBodyMass: leanBodyMass == null && nullToAbsent
          ? const Value.absent()
          : Value(leanBodyMass),
      bodyWaterMass: bodyWaterMass == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyWaterMass),
      waistCircumference: waistCircumference == null && nullToAbsent
          ? const Value.absent()
          : Value(waistCircumference),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory BodyMetric.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BodyMetric(
      ymd: serializer.fromJson<int>(json['ymd']),
      weight: serializer.fromJson<double?>(json['weight']),
      height: serializer.fromJson<double?>(json['height']),
      bodyFatPercentage: serializer.fromJson<double?>(
        json['bodyFatPercentage'],
      ),
      bodyMassIndex: serializer.fromJson<double?>(json['bodyMassIndex']),
      leanBodyMass: serializer.fromJson<double?>(json['leanBodyMass']),
      bodyWaterMass: serializer.fromJson<double?>(json['bodyWaterMass']),
      waistCircumference: serializer.fromJson<double?>(
        json['waistCircumference'],
      ),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ymd': serializer.toJson<int>(ymd),
      'weight': serializer.toJson<double?>(weight),
      'height': serializer.toJson<double?>(height),
      'bodyFatPercentage': serializer.toJson<double?>(bodyFatPercentage),
      'bodyMassIndex': serializer.toJson<double?>(bodyMassIndex),
      'leanBodyMass': serializer.toJson<double?>(leanBodyMass),
      'bodyWaterMass': serializer.toJson<double?>(bodyWaterMass),
      'waistCircumference': serializer.toJson<double?>(waistCircumference),
      'source': serializer.toJson<String?>(source),
    };
  }

  BodyMetric copyWith({
    int? ymd,
    Value<double?> weight = const Value.absent(),
    Value<double?> height = const Value.absent(),
    Value<double?> bodyFatPercentage = const Value.absent(),
    Value<double?> bodyMassIndex = const Value.absent(),
    Value<double?> leanBodyMass = const Value.absent(),
    Value<double?> bodyWaterMass = const Value.absent(),
    Value<double?> waistCircumference = const Value.absent(),
    Value<String?> source = const Value.absent(),
  }) => BodyMetric(
    ymd: ymd ?? this.ymd,
    weight: weight.present ? weight.value : this.weight,
    height: height.present ? height.value : this.height,
    bodyFatPercentage: bodyFatPercentage.present
        ? bodyFatPercentage.value
        : this.bodyFatPercentage,
    bodyMassIndex: bodyMassIndex.present
        ? bodyMassIndex.value
        : this.bodyMassIndex,
    leanBodyMass: leanBodyMass.present ? leanBodyMass.value : this.leanBodyMass,
    bodyWaterMass: bodyWaterMass.present
        ? bodyWaterMass.value
        : this.bodyWaterMass,
    waistCircumference: waistCircumference.present
        ? waistCircumference.value
        : this.waistCircumference,
    source: source.present ? source.value : this.source,
  );
  BodyMetric copyWithCompanion(BodyMetricsCompanion data) {
    return BodyMetric(
      ymd: data.ymd.present ? data.ymd.value : this.ymd,
      weight: data.weight.present ? data.weight.value : this.weight,
      height: data.height.present ? data.height.value : this.height,
      bodyFatPercentage: data.bodyFatPercentage.present
          ? data.bodyFatPercentage.value
          : this.bodyFatPercentage,
      bodyMassIndex: data.bodyMassIndex.present
          ? data.bodyMassIndex.value
          : this.bodyMassIndex,
      leanBodyMass: data.leanBodyMass.present
          ? data.leanBodyMass.value
          : this.leanBodyMass,
      bodyWaterMass: data.bodyWaterMass.present
          ? data.bodyWaterMass.value
          : this.bodyWaterMass,
      waistCircumference: data.waistCircumference.present
          ? data.waistCircumference.value
          : this.waistCircumference,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BodyMetric(')
          ..write('ymd: $ymd, ')
          ..write('weight: $weight, ')
          ..write('height: $height, ')
          ..write('bodyFatPercentage: $bodyFatPercentage, ')
          ..write('bodyMassIndex: $bodyMassIndex, ')
          ..write('leanBodyMass: $leanBodyMass, ')
          ..write('bodyWaterMass: $bodyWaterMass, ')
          ..write('waistCircumference: $waistCircumference, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    ymd,
    weight,
    height,
    bodyFatPercentage,
    bodyMassIndex,
    leanBodyMass,
    bodyWaterMass,
    waistCircumference,
    source,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BodyMetric &&
          other.ymd == this.ymd &&
          other.weight == this.weight &&
          other.height == this.height &&
          other.bodyFatPercentage == this.bodyFatPercentage &&
          other.bodyMassIndex == this.bodyMassIndex &&
          other.leanBodyMass == this.leanBodyMass &&
          other.bodyWaterMass == this.bodyWaterMass &&
          other.waistCircumference == this.waistCircumference &&
          other.source == this.source);
}

class BodyMetricsCompanion extends UpdateCompanion<BodyMetric> {
  final Value<int> ymd;
  final Value<double?> weight;
  final Value<double?> height;
  final Value<double?> bodyFatPercentage;
  final Value<double?> bodyMassIndex;
  final Value<double?> leanBodyMass;
  final Value<double?> bodyWaterMass;
  final Value<double?> waistCircumference;
  final Value<String?> source;
  const BodyMetricsCompanion({
    this.ymd = const Value.absent(),
    this.weight = const Value.absent(),
    this.height = const Value.absent(),
    this.bodyFatPercentage = const Value.absent(),
    this.bodyMassIndex = const Value.absent(),
    this.leanBodyMass = const Value.absent(),
    this.bodyWaterMass = const Value.absent(),
    this.waistCircumference = const Value.absent(),
    this.source = const Value.absent(),
  });
  BodyMetricsCompanion.insert({
    this.ymd = const Value.absent(),
    this.weight = const Value.absent(),
    this.height = const Value.absent(),
    this.bodyFatPercentage = const Value.absent(),
    this.bodyMassIndex = const Value.absent(),
    this.leanBodyMass = const Value.absent(),
    this.bodyWaterMass = const Value.absent(),
    this.waistCircumference = const Value.absent(),
    this.source = const Value.absent(),
  });
  static Insertable<BodyMetric> custom({
    Expression<int>? ymd,
    Expression<double>? weight,
    Expression<double>? height,
    Expression<double>? bodyFatPercentage,
    Expression<double>? bodyMassIndex,
    Expression<double>? leanBodyMass,
    Expression<double>? bodyWaterMass,
    Expression<double>? waistCircumference,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (ymd != null) 'ymd': ymd,
      if (weight != null) 'weight': weight,
      if (height != null) 'height': height,
      if (bodyFatPercentage != null) 'body_fat_percentage': bodyFatPercentage,
      if (bodyMassIndex != null) 'body_mass_index': bodyMassIndex,
      if (leanBodyMass != null) 'lean_body_mass': leanBodyMass,
      if (bodyWaterMass != null) 'body_water_mass': bodyWaterMass,
      if (waistCircumference != null) 'waist_circumference': waistCircumference,
      if (source != null) 'source': source,
    });
  }

  BodyMetricsCompanion copyWith({
    Value<int>? ymd,
    Value<double?>? weight,
    Value<double?>? height,
    Value<double?>? bodyFatPercentage,
    Value<double?>? bodyMassIndex,
    Value<double?>? leanBodyMass,
    Value<double?>? bodyWaterMass,
    Value<double?>? waistCircumference,
    Value<String?>? source,
  }) {
    return BodyMetricsCompanion(
      ymd: ymd ?? this.ymd,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      bodyFatPercentage: bodyFatPercentage ?? this.bodyFatPercentage,
      bodyMassIndex: bodyMassIndex ?? this.bodyMassIndex,
      leanBodyMass: leanBodyMass ?? this.leanBodyMass,
      bodyWaterMass: bodyWaterMass ?? this.bodyWaterMass,
      waistCircumference: waistCircumference ?? this.waistCircumference,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ymd.present) {
      map['ymd'] = Variable<int>(ymd.value);
    }
    if (weight.present) {
      map['weight'] = Variable<double>(weight.value);
    }
    if (height.present) {
      map['height'] = Variable<double>(height.value);
    }
    if (bodyFatPercentage.present) {
      map['body_fat_percentage'] = Variable<double>(bodyFatPercentage.value);
    }
    if (bodyMassIndex.present) {
      map['body_mass_index'] = Variable<double>(bodyMassIndex.value);
    }
    if (leanBodyMass.present) {
      map['lean_body_mass'] = Variable<double>(leanBodyMass.value);
    }
    if (bodyWaterMass.present) {
      map['body_water_mass'] = Variable<double>(bodyWaterMass.value);
    }
    if (waistCircumference.present) {
      map['waist_circumference'] = Variable<double>(waistCircumference.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BodyMetricsCompanion(')
          ..write('ymd: $ymd, ')
          ..write('weight: $weight, ')
          ..write('height: $height, ')
          ..write('bodyFatPercentage: $bodyFatPercentage, ')
          ..write('bodyMassIndex: $bodyMassIndex, ')
          ..write('leanBodyMass: $leanBodyMass, ')
          ..write('bodyWaterMass: $bodyWaterMass, ')
          ..write('waistCircumference: $waistCircumference, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $BloodPressureTable extends BloodPressure
    with TableInfo<$BloodPressureTable, BloodPressureData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BloodPressureTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _tsMeta = const VerificationMeta('ts');
  @override
  late final GeneratedColumn<DateTime> ts = GeneratedColumn<DateTime>(
    'ts',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _systolicMeta = const VerificationMeta(
    'systolic',
  );
  @override
  late final GeneratedColumn<double> systolic = GeneratedColumn<double>(
    'systolic',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diastolicMeta = const VerificationMeta(
    'diastolic',
  );
  @override
  late final GeneratedColumn<double> diastolic = GeneratedColumn<double>(
    'diastolic',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, ts, systolic, diastolic, source];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'blood_pressure';
  @override
  VerificationContext validateIntegrity(
    Insertable<BloodPressureData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ts')) {
      context.handle(_tsMeta, ts.isAcceptableOrUnknown(data['ts']!, _tsMeta));
    } else if (isInserting) {
      context.missing(_tsMeta);
    }
    if (data.containsKey('systolic')) {
      context.handle(
        _systolicMeta,
        systolic.isAcceptableOrUnknown(data['systolic']!, _systolicMeta),
      );
    } else if (isInserting) {
      context.missing(_systolicMeta);
    }
    if (data.containsKey('diastolic')) {
      context.handle(
        _diastolicMeta,
        diastolic.isAcceptableOrUnknown(data['diastolic']!, _diastolicMeta),
      );
    } else if (isInserting) {
      context.missing(_diastolicMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BloodPressureData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BloodPressureData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ts: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ts'],
      )!,
      systolic: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}systolic'],
      )!,
      diastolic: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}diastolic'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $BloodPressureTable createAlias(String alias) {
    return $BloodPressureTable(attachedDatabase, alias);
  }
}

class BloodPressureData extends DataClass
    implements Insertable<BloodPressureData> {
  final int id;
  final DateTime ts;
  final double systolic;
  final double diastolic;
  final String? source;
  const BloodPressureData({
    required this.id,
    required this.ts,
    required this.systolic,
    required this.diastolic,
    this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['ts'] = Variable<DateTime>(ts);
    map['systolic'] = Variable<double>(systolic);
    map['diastolic'] = Variable<double>(diastolic);
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  BloodPressureCompanion toCompanion(bool nullToAbsent) {
    return BloodPressureCompanion(
      id: Value(id),
      ts: Value(ts),
      systolic: Value(systolic),
      diastolic: Value(diastolic),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory BloodPressureData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BloodPressureData(
      id: serializer.fromJson<int>(json['id']),
      ts: serializer.fromJson<DateTime>(json['ts']),
      systolic: serializer.fromJson<double>(json['systolic']),
      diastolic: serializer.fromJson<double>(json['diastolic']),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ts': serializer.toJson<DateTime>(ts),
      'systolic': serializer.toJson<double>(systolic),
      'diastolic': serializer.toJson<double>(diastolic),
      'source': serializer.toJson<String?>(source),
    };
  }

  BloodPressureData copyWith({
    int? id,
    DateTime? ts,
    double? systolic,
    double? diastolic,
    Value<String?> source = const Value.absent(),
  }) => BloodPressureData(
    id: id ?? this.id,
    ts: ts ?? this.ts,
    systolic: systolic ?? this.systolic,
    diastolic: diastolic ?? this.diastolic,
    source: source.present ? source.value : this.source,
  );
  BloodPressureData copyWithCompanion(BloodPressureCompanion data) {
    return BloodPressureData(
      id: data.id.present ? data.id.value : this.id,
      ts: data.ts.present ? data.ts.value : this.ts,
      systolic: data.systolic.present ? data.systolic.value : this.systolic,
      diastolic: data.diastolic.present ? data.diastolic.value : this.diastolic,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BloodPressureData(')
          ..write('id: $id, ')
          ..write('ts: $ts, ')
          ..write('systolic: $systolic, ')
          ..write('diastolic: $diastolic, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, ts, systolic, diastolic, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BloodPressureData &&
          other.id == this.id &&
          other.ts == this.ts &&
          other.systolic == this.systolic &&
          other.diastolic == this.diastolic &&
          other.source == this.source);
}

class BloodPressureCompanion extends UpdateCompanion<BloodPressureData> {
  final Value<int> id;
  final Value<DateTime> ts;
  final Value<double> systolic;
  final Value<double> diastolic;
  final Value<String?> source;
  const BloodPressureCompanion({
    this.id = const Value.absent(),
    this.ts = const Value.absent(),
    this.systolic = const Value.absent(),
    this.diastolic = const Value.absent(),
    this.source = const Value.absent(),
  });
  BloodPressureCompanion.insert({
    this.id = const Value.absent(),
    required DateTime ts,
    required double systolic,
    required double diastolic,
    this.source = const Value.absent(),
  }) : ts = Value(ts),
       systolic = Value(systolic),
       diastolic = Value(diastolic);
  static Insertable<BloodPressureData> custom({
    Expression<int>? id,
    Expression<DateTime>? ts,
    Expression<double>? systolic,
    Expression<double>? diastolic,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ts != null) 'ts': ts,
      if (systolic != null) 'systolic': systolic,
      if (diastolic != null) 'diastolic': diastolic,
      if (source != null) 'source': source,
    });
  }

  BloodPressureCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? ts,
    Value<double>? systolic,
    Value<double>? diastolic,
    Value<String?>? source,
  }) {
    return BloodPressureCompanion(
      id: id ?? this.id,
      ts: ts ?? this.ts,
      systolic: systolic ?? this.systolic,
      diastolic: diastolic ?? this.diastolic,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ts.present) {
      map['ts'] = Variable<DateTime>(ts.value);
    }
    if (systolic.present) {
      map['systolic'] = Variable<double>(systolic.value);
    }
    if (diastolic.present) {
      map['diastolic'] = Variable<double>(diastolic.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BloodPressureCompanion(')
          ..write('id: $id, ')
          ..write('ts: $ts, ')
          ..write('systolic: $systolic, ')
          ..write('diastolic: $diastolic, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $BloodGlucoseTable extends BloodGlucose
    with TableInfo<$BloodGlucoseTable, BloodGlucoseData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BloodGlucoseTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _tsMeta = const VerificationMeta('ts');
  @override
  late final GeneratedColumn<DateTime> ts = GeneratedColumn<DateTime>(
    'ts',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _glucoseMeta = const VerificationMeta(
    'glucose',
  );
  @override
  late final GeneratedColumn<double> glucose = GeneratedColumn<double>(
    'glucose',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, ts, glucose, source];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'blood_glucose';
  @override
  VerificationContext validateIntegrity(
    Insertable<BloodGlucoseData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ts')) {
      context.handle(_tsMeta, ts.isAcceptableOrUnknown(data['ts']!, _tsMeta));
    } else if (isInserting) {
      context.missing(_tsMeta);
    }
    if (data.containsKey('glucose')) {
      context.handle(
        _glucoseMeta,
        glucose.isAcceptableOrUnknown(data['glucose']!, _glucoseMeta),
      );
    } else if (isInserting) {
      context.missing(_glucoseMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BloodGlucoseData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BloodGlucoseData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ts: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ts'],
      )!,
      glucose: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}glucose'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $BloodGlucoseTable createAlias(String alias) {
    return $BloodGlucoseTable(attachedDatabase, alias);
  }
}

class BloodGlucoseData extends DataClass
    implements Insertable<BloodGlucoseData> {
  final int id;
  final DateTime ts;
  final double glucose;
  final String? source;
  const BloodGlucoseData({
    required this.id,
    required this.ts,
    required this.glucose,
    this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['ts'] = Variable<DateTime>(ts);
    map['glucose'] = Variable<double>(glucose);
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  BloodGlucoseCompanion toCompanion(bool nullToAbsent) {
    return BloodGlucoseCompanion(
      id: Value(id),
      ts: Value(ts),
      glucose: Value(glucose),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory BloodGlucoseData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BloodGlucoseData(
      id: serializer.fromJson<int>(json['id']),
      ts: serializer.fromJson<DateTime>(json['ts']),
      glucose: serializer.fromJson<double>(json['glucose']),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ts': serializer.toJson<DateTime>(ts),
      'glucose': serializer.toJson<double>(glucose),
      'source': serializer.toJson<String?>(source),
    };
  }

  BloodGlucoseData copyWith({
    int? id,
    DateTime? ts,
    double? glucose,
    Value<String?> source = const Value.absent(),
  }) => BloodGlucoseData(
    id: id ?? this.id,
    ts: ts ?? this.ts,
    glucose: glucose ?? this.glucose,
    source: source.present ? source.value : this.source,
  );
  BloodGlucoseData copyWithCompanion(BloodGlucoseCompanion data) {
    return BloodGlucoseData(
      id: data.id.present ? data.id.value : this.id,
      ts: data.ts.present ? data.ts.value : this.ts,
      glucose: data.glucose.present ? data.glucose.value : this.glucose,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BloodGlucoseData(')
          ..write('id: $id, ')
          ..write('ts: $ts, ')
          ..write('glucose: $glucose, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, ts, glucose, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BloodGlucoseData &&
          other.id == this.id &&
          other.ts == this.ts &&
          other.glucose == this.glucose &&
          other.source == this.source);
}

class BloodGlucoseCompanion extends UpdateCompanion<BloodGlucoseData> {
  final Value<int> id;
  final Value<DateTime> ts;
  final Value<double> glucose;
  final Value<String?> source;
  const BloodGlucoseCompanion({
    this.id = const Value.absent(),
    this.ts = const Value.absent(),
    this.glucose = const Value.absent(),
    this.source = const Value.absent(),
  });
  BloodGlucoseCompanion.insert({
    this.id = const Value.absent(),
    required DateTime ts,
    required double glucose,
    this.source = const Value.absent(),
  }) : ts = Value(ts),
       glucose = Value(glucose);
  static Insertable<BloodGlucoseData> custom({
    Expression<int>? id,
    Expression<DateTime>? ts,
    Expression<double>? glucose,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ts != null) 'ts': ts,
      if (glucose != null) 'glucose': glucose,
      if (source != null) 'source': source,
    });
  }

  BloodGlucoseCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? ts,
    Value<double>? glucose,
    Value<String?>? source,
  }) {
    return BloodGlucoseCompanion(
      id: id ?? this.id,
      ts: ts ?? this.ts,
      glucose: glucose ?? this.glucose,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ts.present) {
      map['ts'] = Variable<DateTime>(ts.value);
    }
    if (glucose.present) {
      map['glucose'] = Variable<double>(glucose.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BloodGlucoseCompanion(')
          ..write('id: $id, ')
          ..write('ts: $ts, ')
          ..write('glucose: $glucose, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $RespiratoryMetricsTable extends RespiratoryMetrics
    with TableInfo<$RespiratoryMetricsTable, RespiratoryMetric> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RespiratoryMetricsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _tsMeta = const VerificationMeta('ts');
  @override
  late final GeneratedColumn<DateTime> ts = GeneratedColumn<DateTime>(
    'ts',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bloodOxygenMeta = const VerificationMeta(
    'bloodOxygen',
  );
  @override
  late final GeneratedColumn<double> bloodOxygen = GeneratedColumn<double>(
    'blood_oxygen',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _respiratoryRateMeta = const VerificationMeta(
    'respiratoryRate',
  );
  @override
  late final GeneratedColumn<double> respiratoryRate = GeneratedColumn<double>(
    'respiratory_rate',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ts,
    bloodOxygen,
    respiratoryRate,
    source,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'respiratory_metrics';
  @override
  VerificationContext validateIntegrity(
    Insertable<RespiratoryMetric> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ts')) {
      context.handle(_tsMeta, ts.isAcceptableOrUnknown(data['ts']!, _tsMeta));
    } else if (isInserting) {
      context.missing(_tsMeta);
    }
    if (data.containsKey('blood_oxygen')) {
      context.handle(
        _bloodOxygenMeta,
        bloodOxygen.isAcceptableOrUnknown(
          data['blood_oxygen']!,
          _bloodOxygenMeta,
        ),
      );
    }
    if (data.containsKey('respiratory_rate')) {
      context.handle(
        _respiratoryRateMeta,
        respiratoryRate.isAcceptableOrUnknown(
          data['respiratory_rate']!,
          _respiratoryRateMeta,
        ),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RespiratoryMetric map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RespiratoryMetric(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ts: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ts'],
      )!,
      bloodOxygen: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}blood_oxygen'],
      ),
      respiratoryRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}respiratory_rate'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $RespiratoryMetricsTable createAlias(String alias) {
    return $RespiratoryMetricsTable(attachedDatabase, alias);
  }
}

class RespiratoryMetric extends DataClass
    implements Insertable<RespiratoryMetric> {
  final int id;
  final DateTime ts;
  final double? bloodOxygen;
  final double? respiratoryRate;
  final String? source;
  const RespiratoryMetric({
    required this.id,
    required this.ts,
    this.bloodOxygen,
    this.respiratoryRate,
    this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['ts'] = Variable<DateTime>(ts);
    if (!nullToAbsent || bloodOxygen != null) {
      map['blood_oxygen'] = Variable<double>(bloodOxygen);
    }
    if (!nullToAbsent || respiratoryRate != null) {
      map['respiratory_rate'] = Variable<double>(respiratoryRate);
    }
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  RespiratoryMetricsCompanion toCompanion(bool nullToAbsent) {
    return RespiratoryMetricsCompanion(
      id: Value(id),
      ts: Value(ts),
      bloodOxygen: bloodOxygen == null && nullToAbsent
          ? const Value.absent()
          : Value(bloodOxygen),
      respiratoryRate: respiratoryRate == null && nullToAbsent
          ? const Value.absent()
          : Value(respiratoryRate),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory RespiratoryMetric.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RespiratoryMetric(
      id: serializer.fromJson<int>(json['id']),
      ts: serializer.fromJson<DateTime>(json['ts']),
      bloodOxygen: serializer.fromJson<double?>(json['bloodOxygen']),
      respiratoryRate: serializer.fromJson<double?>(json['respiratoryRate']),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ts': serializer.toJson<DateTime>(ts),
      'bloodOxygen': serializer.toJson<double?>(bloodOxygen),
      'respiratoryRate': serializer.toJson<double?>(respiratoryRate),
      'source': serializer.toJson<String?>(source),
    };
  }

  RespiratoryMetric copyWith({
    int? id,
    DateTime? ts,
    Value<double?> bloodOxygen = const Value.absent(),
    Value<double?> respiratoryRate = const Value.absent(),
    Value<String?> source = const Value.absent(),
  }) => RespiratoryMetric(
    id: id ?? this.id,
    ts: ts ?? this.ts,
    bloodOxygen: bloodOxygen.present ? bloodOxygen.value : this.bloodOxygen,
    respiratoryRate: respiratoryRate.present
        ? respiratoryRate.value
        : this.respiratoryRate,
    source: source.present ? source.value : this.source,
  );
  RespiratoryMetric copyWithCompanion(RespiratoryMetricsCompanion data) {
    return RespiratoryMetric(
      id: data.id.present ? data.id.value : this.id,
      ts: data.ts.present ? data.ts.value : this.ts,
      bloodOxygen: data.bloodOxygen.present
          ? data.bloodOxygen.value
          : this.bloodOxygen,
      respiratoryRate: data.respiratoryRate.present
          ? data.respiratoryRate.value
          : this.respiratoryRate,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RespiratoryMetric(')
          ..write('id: $id, ')
          ..write('ts: $ts, ')
          ..write('bloodOxygen: $bloodOxygen, ')
          ..write('respiratoryRate: $respiratoryRate, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, ts, bloodOxygen, respiratoryRate, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RespiratoryMetric &&
          other.id == this.id &&
          other.ts == this.ts &&
          other.bloodOxygen == this.bloodOxygen &&
          other.respiratoryRate == this.respiratoryRate &&
          other.source == this.source);
}

class RespiratoryMetricsCompanion extends UpdateCompanion<RespiratoryMetric> {
  final Value<int> id;
  final Value<DateTime> ts;
  final Value<double?> bloodOxygen;
  final Value<double?> respiratoryRate;
  final Value<String?> source;
  const RespiratoryMetricsCompanion({
    this.id = const Value.absent(),
    this.ts = const Value.absent(),
    this.bloodOxygen = const Value.absent(),
    this.respiratoryRate = const Value.absent(),
    this.source = const Value.absent(),
  });
  RespiratoryMetricsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime ts,
    this.bloodOxygen = const Value.absent(),
    this.respiratoryRate = const Value.absent(),
    this.source = const Value.absent(),
  }) : ts = Value(ts);
  static Insertable<RespiratoryMetric> custom({
    Expression<int>? id,
    Expression<DateTime>? ts,
    Expression<double>? bloodOxygen,
    Expression<double>? respiratoryRate,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ts != null) 'ts': ts,
      if (bloodOxygen != null) 'blood_oxygen': bloodOxygen,
      if (respiratoryRate != null) 'respiratory_rate': respiratoryRate,
      if (source != null) 'source': source,
    });
  }

  RespiratoryMetricsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? ts,
    Value<double?>? bloodOxygen,
    Value<double?>? respiratoryRate,
    Value<String?>? source,
  }) {
    return RespiratoryMetricsCompanion(
      id: id ?? this.id,
      ts: ts ?? this.ts,
      bloodOxygen: bloodOxygen ?? this.bloodOxygen,
      respiratoryRate: respiratoryRate ?? this.respiratoryRate,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ts.present) {
      map['ts'] = Variable<DateTime>(ts.value);
    }
    if (bloodOxygen.present) {
      map['blood_oxygen'] = Variable<double>(bloodOxygen.value);
    }
    if (respiratoryRate.present) {
      map['respiratory_rate'] = Variable<double>(respiratoryRate.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RespiratoryMetricsCompanion(')
          ..write('id: $id, ')
          ..write('ts: $ts, ')
          ..write('bloodOxygen: $bloodOxygen, ')
          ..write('respiratoryRate: $respiratoryRate, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $BodyTemperatureTable extends BodyTemperature
    with TableInfo<$BodyTemperatureTable, BodyTemperatureData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BodyTemperatureTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _tsMeta = const VerificationMeta('ts');
  @override
  late final GeneratedColumn<DateTime> ts = GeneratedColumn<DateTime>(
    'ts',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _temperatureMeta = const VerificationMeta(
    'temperature',
  );
  @override
  late final GeneratedColumn<double> temperature = GeneratedColumn<double>(
    'temperature',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, ts, temperature, source];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'body_temperature';
  @override
  VerificationContext validateIntegrity(
    Insertable<BodyTemperatureData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ts')) {
      context.handle(_tsMeta, ts.isAcceptableOrUnknown(data['ts']!, _tsMeta));
    } else if (isInserting) {
      context.missing(_tsMeta);
    }
    if (data.containsKey('temperature')) {
      context.handle(
        _temperatureMeta,
        temperature.isAcceptableOrUnknown(
          data['temperature']!,
          _temperatureMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_temperatureMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BodyTemperatureData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BodyTemperatureData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ts: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ts'],
      )!,
      temperature: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temperature'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $BodyTemperatureTable createAlias(String alias) {
    return $BodyTemperatureTable(attachedDatabase, alias);
  }
}

class BodyTemperatureData extends DataClass
    implements Insertable<BodyTemperatureData> {
  final int id;
  final DateTime ts;
  final double temperature;
  final String? source;
  const BodyTemperatureData({
    required this.id,
    required this.ts,
    required this.temperature,
    this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['ts'] = Variable<DateTime>(ts);
    map['temperature'] = Variable<double>(temperature);
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  BodyTemperatureCompanion toCompanion(bool nullToAbsent) {
    return BodyTemperatureCompanion(
      id: Value(id),
      ts: Value(ts),
      temperature: Value(temperature),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory BodyTemperatureData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BodyTemperatureData(
      id: serializer.fromJson<int>(json['id']),
      ts: serializer.fromJson<DateTime>(json['ts']),
      temperature: serializer.fromJson<double>(json['temperature']),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ts': serializer.toJson<DateTime>(ts),
      'temperature': serializer.toJson<double>(temperature),
      'source': serializer.toJson<String?>(source),
    };
  }

  BodyTemperatureData copyWith({
    int? id,
    DateTime? ts,
    double? temperature,
    Value<String?> source = const Value.absent(),
  }) => BodyTemperatureData(
    id: id ?? this.id,
    ts: ts ?? this.ts,
    temperature: temperature ?? this.temperature,
    source: source.present ? source.value : this.source,
  );
  BodyTemperatureData copyWithCompanion(BodyTemperatureCompanion data) {
    return BodyTemperatureData(
      id: data.id.present ? data.id.value : this.id,
      ts: data.ts.present ? data.ts.value : this.ts,
      temperature: data.temperature.present
          ? data.temperature.value
          : this.temperature,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BodyTemperatureData(')
          ..write('id: $id, ')
          ..write('ts: $ts, ')
          ..write('temperature: $temperature, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, ts, temperature, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BodyTemperatureData &&
          other.id == this.id &&
          other.ts == this.ts &&
          other.temperature == this.temperature &&
          other.source == this.source);
}

class BodyTemperatureCompanion extends UpdateCompanion<BodyTemperatureData> {
  final Value<int> id;
  final Value<DateTime> ts;
  final Value<double> temperature;
  final Value<String?> source;
  const BodyTemperatureCompanion({
    this.id = const Value.absent(),
    this.ts = const Value.absent(),
    this.temperature = const Value.absent(),
    this.source = const Value.absent(),
  });
  BodyTemperatureCompanion.insert({
    this.id = const Value.absent(),
    required DateTime ts,
    required double temperature,
    this.source = const Value.absent(),
  }) : ts = Value(ts),
       temperature = Value(temperature);
  static Insertable<BodyTemperatureData> custom({
    Expression<int>? id,
    Expression<DateTime>? ts,
    Expression<double>? temperature,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ts != null) 'ts': ts,
      if (temperature != null) 'temperature': temperature,
      if (source != null) 'source': source,
    });
  }

  BodyTemperatureCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? ts,
    Value<double>? temperature,
    Value<String?>? source,
  }) {
    return BodyTemperatureCompanion(
      id: id ?? this.id,
      ts: ts ?? this.ts,
      temperature: temperature ?? this.temperature,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ts.present) {
      map['ts'] = Variable<DateTime>(ts.value);
    }
    if (temperature.present) {
      map['temperature'] = Variable<double>(temperature.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BodyTemperatureCompanion(')
          ..write('id: $id, ')
          ..write('ts: $ts, ')
          ..write('temperature: $temperature, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $HrvMetricsTable extends HrvMetrics
    with TableInfo<$HrvMetricsTable, HrvMetric> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HrvMetricsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _tsMeta = const VerificationMeta('ts');
  @override
  late final GeneratedColumn<DateTime> ts = GeneratedColumn<DateTime>(
    'ts',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rmssdMeta = const VerificationMeta('rmssd');
  @override
  late final GeneratedColumn<double> rmssd = GeneratedColumn<double>(
    'rmssd',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sdnnMeta = const VerificationMeta('sdnn');
  @override
  late final GeneratedColumn<double> sdnn = GeneratedColumn<double>(
    'sdnn',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, ts, rmssd, sdnn, source];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hrv_metrics';
  @override
  VerificationContext validateIntegrity(
    Insertable<HrvMetric> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ts')) {
      context.handle(_tsMeta, ts.isAcceptableOrUnknown(data['ts']!, _tsMeta));
    } else if (isInserting) {
      context.missing(_tsMeta);
    }
    if (data.containsKey('rmssd')) {
      context.handle(
        _rmssdMeta,
        rmssd.isAcceptableOrUnknown(data['rmssd']!, _rmssdMeta),
      );
    }
    if (data.containsKey('sdnn')) {
      context.handle(
        _sdnnMeta,
        sdnn.isAcceptableOrUnknown(data['sdnn']!, _sdnnMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HrvMetric map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HrvMetric(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ts: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ts'],
      )!,
      rmssd: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rmssd'],
      ),
      sdnn: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sdnn'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $HrvMetricsTable createAlias(String alias) {
    return $HrvMetricsTable(attachedDatabase, alias);
  }
}

class HrvMetric extends DataClass implements Insertable<HrvMetric> {
  final int id;
  final DateTime ts;
  final double? rmssd;
  final double? sdnn;
  final String? source;
  const HrvMetric({
    required this.id,
    required this.ts,
    this.rmssd,
    this.sdnn,
    this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['ts'] = Variable<DateTime>(ts);
    if (!nullToAbsent || rmssd != null) {
      map['rmssd'] = Variable<double>(rmssd);
    }
    if (!nullToAbsent || sdnn != null) {
      map['sdnn'] = Variable<double>(sdnn);
    }
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  HrvMetricsCompanion toCompanion(bool nullToAbsent) {
    return HrvMetricsCompanion(
      id: Value(id),
      ts: Value(ts),
      rmssd: rmssd == null && nullToAbsent
          ? const Value.absent()
          : Value(rmssd),
      sdnn: sdnn == null && nullToAbsent ? const Value.absent() : Value(sdnn),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory HrvMetric.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HrvMetric(
      id: serializer.fromJson<int>(json['id']),
      ts: serializer.fromJson<DateTime>(json['ts']),
      rmssd: serializer.fromJson<double?>(json['rmssd']),
      sdnn: serializer.fromJson<double?>(json['sdnn']),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ts': serializer.toJson<DateTime>(ts),
      'rmssd': serializer.toJson<double?>(rmssd),
      'sdnn': serializer.toJson<double?>(sdnn),
      'source': serializer.toJson<String?>(source),
    };
  }

  HrvMetric copyWith({
    int? id,
    DateTime? ts,
    Value<double?> rmssd = const Value.absent(),
    Value<double?> sdnn = const Value.absent(),
    Value<String?> source = const Value.absent(),
  }) => HrvMetric(
    id: id ?? this.id,
    ts: ts ?? this.ts,
    rmssd: rmssd.present ? rmssd.value : this.rmssd,
    sdnn: sdnn.present ? sdnn.value : this.sdnn,
    source: source.present ? source.value : this.source,
  );
  HrvMetric copyWithCompanion(HrvMetricsCompanion data) {
    return HrvMetric(
      id: data.id.present ? data.id.value : this.id,
      ts: data.ts.present ? data.ts.value : this.ts,
      rmssd: data.rmssd.present ? data.rmssd.value : this.rmssd,
      sdnn: data.sdnn.present ? data.sdnn.value : this.sdnn,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HrvMetric(')
          ..write('id: $id, ')
          ..write('ts: $ts, ')
          ..write('rmssd: $rmssd, ')
          ..write('sdnn: $sdnn, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, ts, rmssd, sdnn, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HrvMetric &&
          other.id == this.id &&
          other.ts == this.ts &&
          other.rmssd == this.rmssd &&
          other.sdnn == this.sdnn &&
          other.source == this.source);
}

class HrvMetricsCompanion extends UpdateCompanion<HrvMetric> {
  final Value<int> id;
  final Value<DateTime> ts;
  final Value<double?> rmssd;
  final Value<double?> sdnn;
  final Value<String?> source;
  const HrvMetricsCompanion({
    this.id = const Value.absent(),
    this.ts = const Value.absent(),
    this.rmssd = const Value.absent(),
    this.sdnn = const Value.absent(),
    this.source = const Value.absent(),
  });
  HrvMetricsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime ts,
    this.rmssd = const Value.absent(),
    this.sdnn = const Value.absent(),
    this.source = const Value.absent(),
  }) : ts = Value(ts);
  static Insertable<HrvMetric> custom({
    Expression<int>? id,
    Expression<DateTime>? ts,
    Expression<double>? rmssd,
    Expression<double>? sdnn,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ts != null) 'ts': ts,
      if (rmssd != null) 'rmssd': rmssd,
      if (sdnn != null) 'sdnn': sdnn,
      if (source != null) 'source': source,
    });
  }

  HrvMetricsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? ts,
    Value<double?>? rmssd,
    Value<double?>? sdnn,
    Value<String?>? source,
  }) {
    return HrvMetricsCompanion(
      id: id ?? this.id,
      ts: ts ?? this.ts,
      rmssd: rmssd ?? this.rmssd,
      sdnn: sdnn ?? this.sdnn,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ts.present) {
      map['ts'] = Variable<DateTime>(ts.value);
    }
    if (rmssd.present) {
      map['rmssd'] = Variable<double>(rmssd.value);
    }
    if (sdnn.present) {
      map['sdnn'] = Variable<double>(sdnn.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HrvMetricsCompanion(')
          ..write('id: $id, ')
          ..write('ts: $ts, ')
          ..write('rmssd: $rmssd, ')
          ..write('sdnn: $sdnn, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $FitnessMetricsTable extends FitnessMetrics
    with TableInfo<$FitnessMetricsTable, FitnessMetric> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FitnessMetricsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ymdMeta = const VerificationMeta('ymd');
  @override
  late final GeneratedColumn<int> ymd = GeneratedColumn<int>(
    'ymd',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vo2MaxMeta = const VerificationMeta('vo2Max');
  @override
  late final GeneratedColumn<double> vo2Max = GeneratedColumn<double>(
    'vo2_max',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _restingHeartRateMeta = const VerificationMeta(
    'restingHeartRate',
  );
  @override
  late final GeneratedColumn<int> restingHeartRate = GeneratedColumn<int>(
    'resting_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _walkingHeartRateMeta = const VerificationMeta(
    'walkingHeartRate',
  );
  @override
  late final GeneratedColumn<int> walkingHeartRate = GeneratedColumn<int>(
    'walking_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _walkingSpeedMeta = const VerificationMeta(
    'walkingSpeed',
  );
  @override
  late final GeneratedColumn<double> walkingSpeed = GeneratedColumn<double>(
    'walking_speed',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _flightsClimbedMeta = const VerificationMeta(
    'flightsClimbed',
  );
  @override
  late final GeneratedColumn<int> flightsClimbed = GeneratedColumn<int>(
    'flights_climbed',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _exerciseMinutesMeta = const VerificationMeta(
    'exerciseMinutes',
  );
  @override
  late final GeneratedColumn<int> exerciseMinutes = GeneratedColumn<int>(
    'exercise_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    ymd,
    vo2Max,
    restingHeartRate,
    walkingHeartRate,
    walkingSpeed,
    flightsClimbed,
    exerciseMinutes,
    source,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fitness_metrics';
  @override
  VerificationContext validateIntegrity(
    Insertable<FitnessMetric> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ymd')) {
      context.handle(
        _ymdMeta,
        ymd.isAcceptableOrUnknown(data['ymd']!, _ymdMeta),
      );
    }
    if (data.containsKey('vo2_max')) {
      context.handle(
        _vo2MaxMeta,
        vo2Max.isAcceptableOrUnknown(data['vo2_max']!, _vo2MaxMeta),
      );
    }
    if (data.containsKey('resting_heart_rate')) {
      context.handle(
        _restingHeartRateMeta,
        restingHeartRate.isAcceptableOrUnknown(
          data['resting_heart_rate']!,
          _restingHeartRateMeta,
        ),
      );
    }
    if (data.containsKey('walking_heart_rate')) {
      context.handle(
        _walkingHeartRateMeta,
        walkingHeartRate.isAcceptableOrUnknown(
          data['walking_heart_rate']!,
          _walkingHeartRateMeta,
        ),
      );
    }
    if (data.containsKey('walking_speed')) {
      context.handle(
        _walkingSpeedMeta,
        walkingSpeed.isAcceptableOrUnknown(
          data['walking_speed']!,
          _walkingSpeedMeta,
        ),
      );
    }
    if (data.containsKey('flights_climbed')) {
      context.handle(
        _flightsClimbedMeta,
        flightsClimbed.isAcceptableOrUnknown(
          data['flights_climbed']!,
          _flightsClimbedMeta,
        ),
      );
    }
    if (data.containsKey('exercise_minutes')) {
      context.handle(
        _exerciseMinutesMeta,
        exerciseMinutes.isAcceptableOrUnknown(
          data['exercise_minutes']!,
          _exerciseMinutesMeta,
        ),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ymd};
  @override
  FitnessMetric map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FitnessMetric(
      ymd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ymd'],
      )!,
      vo2Max: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vo2_max'],
      ),
      restingHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}resting_heart_rate'],
      ),
      walkingHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}walking_heart_rate'],
      ),
      walkingSpeed: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}walking_speed'],
      ),
      flightsClimbed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}flights_climbed'],
      ),
      exerciseMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}exercise_minutes'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $FitnessMetricsTable createAlias(String alias) {
    return $FitnessMetricsTable(attachedDatabase, alias);
  }
}

class FitnessMetric extends DataClass implements Insertable<FitnessMetric> {
  final int ymd;
  final double? vo2Max;
  final int? restingHeartRate;
  final int? walkingHeartRate;
  final double? walkingSpeed;
  final int? flightsClimbed;
  final int? exerciseMinutes;
  final String? source;
  const FitnessMetric({
    required this.ymd,
    this.vo2Max,
    this.restingHeartRate,
    this.walkingHeartRate,
    this.walkingSpeed,
    this.flightsClimbed,
    this.exerciseMinutes,
    this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ymd'] = Variable<int>(ymd);
    if (!nullToAbsent || vo2Max != null) {
      map['vo2_max'] = Variable<double>(vo2Max);
    }
    if (!nullToAbsent || restingHeartRate != null) {
      map['resting_heart_rate'] = Variable<int>(restingHeartRate);
    }
    if (!nullToAbsent || walkingHeartRate != null) {
      map['walking_heart_rate'] = Variable<int>(walkingHeartRate);
    }
    if (!nullToAbsent || walkingSpeed != null) {
      map['walking_speed'] = Variable<double>(walkingSpeed);
    }
    if (!nullToAbsent || flightsClimbed != null) {
      map['flights_climbed'] = Variable<int>(flightsClimbed);
    }
    if (!nullToAbsent || exerciseMinutes != null) {
      map['exercise_minutes'] = Variable<int>(exerciseMinutes);
    }
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  FitnessMetricsCompanion toCompanion(bool nullToAbsent) {
    return FitnessMetricsCompanion(
      ymd: Value(ymd),
      vo2Max: vo2Max == null && nullToAbsent
          ? const Value.absent()
          : Value(vo2Max),
      restingHeartRate: restingHeartRate == null && nullToAbsent
          ? const Value.absent()
          : Value(restingHeartRate),
      walkingHeartRate: walkingHeartRate == null && nullToAbsent
          ? const Value.absent()
          : Value(walkingHeartRate),
      walkingSpeed: walkingSpeed == null && nullToAbsent
          ? const Value.absent()
          : Value(walkingSpeed),
      flightsClimbed: flightsClimbed == null && nullToAbsent
          ? const Value.absent()
          : Value(flightsClimbed),
      exerciseMinutes: exerciseMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(exerciseMinutes),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory FitnessMetric.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FitnessMetric(
      ymd: serializer.fromJson<int>(json['ymd']),
      vo2Max: serializer.fromJson<double?>(json['vo2Max']),
      restingHeartRate: serializer.fromJson<int?>(json['restingHeartRate']),
      walkingHeartRate: serializer.fromJson<int?>(json['walkingHeartRate']),
      walkingSpeed: serializer.fromJson<double?>(json['walkingSpeed']),
      flightsClimbed: serializer.fromJson<int?>(json['flightsClimbed']),
      exerciseMinutes: serializer.fromJson<int?>(json['exerciseMinutes']),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ymd': serializer.toJson<int>(ymd),
      'vo2Max': serializer.toJson<double?>(vo2Max),
      'restingHeartRate': serializer.toJson<int?>(restingHeartRate),
      'walkingHeartRate': serializer.toJson<int?>(walkingHeartRate),
      'walkingSpeed': serializer.toJson<double?>(walkingSpeed),
      'flightsClimbed': serializer.toJson<int?>(flightsClimbed),
      'exerciseMinutes': serializer.toJson<int?>(exerciseMinutes),
      'source': serializer.toJson<String?>(source),
    };
  }

  FitnessMetric copyWith({
    int? ymd,
    Value<double?> vo2Max = const Value.absent(),
    Value<int?> restingHeartRate = const Value.absent(),
    Value<int?> walkingHeartRate = const Value.absent(),
    Value<double?> walkingSpeed = const Value.absent(),
    Value<int?> flightsClimbed = const Value.absent(),
    Value<int?> exerciseMinutes = const Value.absent(),
    Value<String?> source = const Value.absent(),
  }) => FitnessMetric(
    ymd: ymd ?? this.ymd,
    vo2Max: vo2Max.present ? vo2Max.value : this.vo2Max,
    restingHeartRate: restingHeartRate.present
        ? restingHeartRate.value
        : this.restingHeartRate,
    walkingHeartRate: walkingHeartRate.present
        ? walkingHeartRate.value
        : this.walkingHeartRate,
    walkingSpeed: walkingSpeed.present ? walkingSpeed.value : this.walkingSpeed,
    flightsClimbed: flightsClimbed.present
        ? flightsClimbed.value
        : this.flightsClimbed,
    exerciseMinutes: exerciseMinutes.present
        ? exerciseMinutes.value
        : this.exerciseMinutes,
    source: source.present ? source.value : this.source,
  );
  FitnessMetric copyWithCompanion(FitnessMetricsCompanion data) {
    return FitnessMetric(
      ymd: data.ymd.present ? data.ymd.value : this.ymd,
      vo2Max: data.vo2Max.present ? data.vo2Max.value : this.vo2Max,
      restingHeartRate: data.restingHeartRate.present
          ? data.restingHeartRate.value
          : this.restingHeartRate,
      walkingHeartRate: data.walkingHeartRate.present
          ? data.walkingHeartRate.value
          : this.walkingHeartRate,
      walkingSpeed: data.walkingSpeed.present
          ? data.walkingSpeed.value
          : this.walkingSpeed,
      flightsClimbed: data.flightsClimbed.present
          ? data.flightsClimbed.value
          : this.flightsClimbed,
      exerciseMinutes: data.exerciseMinutes.present
          ? data.exerciseMinutes.value
          : this.exerciseMinutes,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FitnessMetric(')
          ..write('ymd: $ymd, ')
          ..write('vo2Max: $vo2Max, ')
          ..write('restingHeartRate: $restingHeartRate, ')
          ..write('walkingHeartRate: $walkingHeartRate, ')
          ..write('walkingSpeed: $walkingSpeed, ')
          ..write('flightsClimbed: $flightsClimbed, ')
          ..write('exerciseMinutes: $exerciseMinutes, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    ymd,
    vo2Max,
    restingHeartRate,
    walkingHeartRate,
    walkingSpeed,
    flightsClimbed,
    exerciseMinutes,
    source,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FitnessMetric &&
          other.ymd == this.ymd &&
          other.vo2Max == this.vo2Max &&
          other.restingHeartRate == this.restingHeartRate &&
          other.walkingHeartRate == this.walkingHeartRate &&
          other.walkingSpeed == this.walkingSpeed &&
          other.flightsClimbed == this.flightsClimbed &&
          other.exerciseMinutes == this.exerciseMinutes &&
          other.source == this.source);
}

class FitnessMetricsCompanion extends UpdateCompanion<FitnessMetric> {
  final Value<int> ymd;
  final Value<double?> vo2Max;
  final Value<int?> restingHeartRate;
  final Value<int?> walkingHeartRate;
  final Value<double?> walkingSpeed;
  final Value<int?> flightsClimbed;
  final Value<int?> exerciseMinutes;
  final Value<String?> source;
  const FitnessMetricsCompanion({
    this.ymd = const Value.absent(),
    this.vo2Max = const Value.absent(),
    this.restingHeartRate = const Value.absent(),
    this.walkingHeartRate = const Value.absent(),
    this.walkingSpeed = const Value.absent(),
    this.flightsClimbed = const Value.absent(),
    this.exerciseMinutes = const Value.absent(),
    this.source = const Value.absent(),
  });
  FitnessMetricsCompanion.insert({
    this.ymd = const Value.absent(),
    this.vo2Max = const Value.absent(),
    this.restingHeartRate = const Value.absent(),
    this.walkingHeartRate = const Value.absent(),
    this.walkingSpeed = const Value.absent(),
    this.flightsClimbed = const Value.absent(),
    this.exerciseMinutes = const Value.absent(),
    this.source = const Value.absent(),
  });
  static Insertable<FitnessMetric> custom({
    Expression<int>? ymd,
    Expression<double>? vo2Max,
    Expression<int>? restingHeartRate,
    Expression<int>? walkingHeartRate,
    Expression<double>? walkingSpeed,
    Expression<int>? flightsClimbed,
    Expression<int>? exerciseMinutes,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (ymd != null) 'ymd': ymd,
      if (vo2Max != null) 'vo2_max': vo2Max,
      if (restingHeartRate != null) 'resting_heart_rate': restingHeartRate,
      if (walkingHeartRate != null) 'walking_heart_rate': walkingHeartRate,
      if (walkingSpeed != null) 'walking_speed': walkingSpeed,
      if (flightsClimbed != null) 'flights_climbed': flightsClimbed,
      if (exerciseMinutes != null) 'exercise_minutes': exerciseMinutes,
      if (source != null) 'source': source,
    });
  }

  FitnessMetricsCompanion copyWith({
    Value<int>? ymd,
    Value<double?>? vo2Max,
    Value<int?>? restingHeartRate,
    Value<int?>? walkingHeartRate,
    Value<double?>? walkingSpeed,
    Value<int?>? flightsClimbed,
    Value<int?>? exerciseMinutes,
    Value<String?>? source,
  }) {
    return FitnessMetricsCompanion(
      ymd: ymd ?? this.ymd,
      vo2Max: vo2Max ?? this.vo2Max,
      restingHeartRate: restingHeartRate ?? this.restingHeartRate,
      walkingHeartRate: walkingHeartRate ?? this.walkingHeartRate,
      walkingSpeed: walkingSpeed ?? this.walkingSpeed,
      flightsClimbed: flightsClimbed ?? this.flightsClimbed,
      exerciseMinutes: exerciseMinutes ?? this.exerciseMinutes,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ymd.present) {
      map['ymd'] = Variable<int>(ymd.value);
    }
    if (vo2Max.present) {
      map['vo2_max'] = Variable<double>(vo2Max.value);
    }
    if (restingHeartRate.present) {
      map['resting_heart_rate'] = Variable<int>(restingHeartRate.value);
    }
    if (walkingHeartRate.present) {
      map['walking_heart_rate'] = Variable<int>(walkingHeartRate.value);
    }
    if (walkingSpeed.present) {
      map['walking_speed'] = Variable<double>(walkingSpeed.value);
    }
    if (flightsClimbed.present) {
      map['flights_climbed'] = Variable<int>(flightsClimbed.value);
    }
    if (exerciseMinutes.present) {
      map['exercise_minutes'] = Variable<int>(exerciseMinutes.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FitnessMetricsCompanion(')
          ..write('ymd: $ymd, ')
          ..write('vo2Max: $vo2Max, ')
          ..write('restingHeartRate: $restingHeartRate, ')
          ..write('walkingHeartRate: $walkingHeartRate, ')
          ..write('walkingSpeed: $walkingSpeed, ')
          ..write('flightsClimbed: $flightsClimbed, ')
          ..write('exerciseMinutes: $exerciseMinutes, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $NutritionMetricsTable extends NutritionMetrics
    with TableInfo<$NutritionMetricsTable, NutritionMetric> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NutritionMetricsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ymdMeta = const VerificationMeta('ymd');
  @override
  late final GeneratedColumn<int> ymd = GeneratedColumn<int>(
    'ymd',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _waterIntakeMeta = const VerificationMeta(
    'waterIntake',
  );
  @override
  late final GeneratedColumn<double> waterIntake = GeneratedColumn<double>(
    'water_intake',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _caffeineMeta = const VerificationMeta(
    'caffeine',
  );
  @override
  late final GeneratedColumn<double> caffeine = GeneratedColumn<double>(
    'caffeine',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proteinMeta = const VerificationMeta(
    'protein',
  );
  @override
  late final GeneratedColumn<double> protein = GeneratedColumn<double>(
    'protein',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _carbsMeta = const VerificationMeta('carbs');
  @override
  late final GeneratedColumn<double> carbs = GeneratedColumn<double>(
    'carbs',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fatMeta = const VerificationMeta('fat');
  @override
  late final GeneratedColumn<double> fat = GeneratedColumn<double>(
    'fat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fiberMeta = const VerificationMeta('fiber');
  @override
  late final GeneratedColumn<double> fiber = GeneratedColumn<double>(
    'fiber',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sugarMeta = const VerificationMeta('sugar');
  @override
  late final GeneratedColumn<double> sugar = GeneratedColumn<double>(
    'sugar',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sodiumMeta = const VerificationMeta('sodium');
  @override
  late final GeneratedColumn<double> sodium = GeneratedColumn<double>(
    'sodium',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _caloriesMeta = const VerificationMeta(
    'calories',
  );
  @override
  late final GeneratedColumn<int> calories = GeneratedColumn<int>(
    'calories',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    ymd,
    waterIntake,
    caffeine,
    protein,
    carbs,
    fat,
    fiber,
    sugar,
    sodium,
    calories,
    source,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nutrition_metrics';
  @override
  VerificationContext validateIntegrity(
    Insertable<NutritionMetric> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ymd')) {
      context.handle(
        _ymdMeta,
        ymd.isAcceptableOrUnknown(data['ymd']!, _ymdMeta),
      );
    }
    if (data.containsKey('water_intake')) {
      context.handle(
        _waterIntakeMeta,
        waterIntake.isAcceptableOrUnknown(
          data['water_intake']!,
          _waterIntakeMeta,
        ),
      );
    }
    if (data.containsKey('caffeine')) {
      context.handle(
        _caffeineMeta,
        caffeine.isAcceptableOrUnknown(data['caffeine']!, _caffeineMeta),
      );
    }
    if (data.containsKey('protein')) {
      context.handle(
        _proteinMeta,
        protein.isAcceptableOrUnknown(data['protein']!, _proteinMeta),
      );
    }
    if (data.containsKey('carbs')) {
      context.handle(
        _carbsMeta,
        carbs.isAcceptableOrUnknown(data['carbs']!, _carbsMeta),
      );
    }
    if (data.containsKey('fat')) {
      context.handle(
        _fatMeta,
        fat.isAcceptableOrUnknown(data['fat']!, _fatMeta),
      );
    }
    if (data.containsKey('fiber')) {
      context.handle(
        _fiberMeta,
        fiber.isAcceptableOrUnknown(data['fiber']!, _fiberMeta),
      );
    }
    if (data.containsKey('sugar')) {
      context.handle(
        _sugarMeta,
        sugar.isAcceptableOrUnknown(data['sugar']!, _sugarMeta),
      );
    }
    if (data.containsKey('sodium')) {
      context.handle(
        _sodiumMeta,
        sodium.isAcceptableOrUnknown(data['sodium']!, _sodiumMeta),
      );
    }
    if (data.containsKey('calories')) {
      context.handle(
        _caloriesMeta,
        calories.isAcceptableOrUnknown(data['calories']!, _caloriesMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ymd};
  @override
  NutritionMetric map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NutritionMetric(
      ymd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ymd'],
      )!,
      waterIntake: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}water_intake'],
      ),
      caffeine: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}caffeine'],
      ),
      protein: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein'],
      ),
      carbs: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs'],
      ),
      fat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat'],
      ),
      fiber: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fiber'],
      ),
      sugar: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sugar'],
      ),
      sodium: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sodium'],
      ),
      calories: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}calories'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $NutritionMetricsTable createAlias(String alias) {
    return $NutritionMetricsTable(attachedDatabase, alias);
  }
}

class NutritionMetric extends DataClass implements Insertable<NutritionMetric> {
  final int ymd;
  final double? waterIntake;
  final double? caffeine;
  final double? protein;
  final double? carbs;
  final double? fat;
  final double? fiber;
  final double? sugar;
  final double? sodium;
  final int? calories;
  final String? source;
  const NutritionMetric({
    required this.ymd,
    this.waterIntake,
    this.caffeine,
    this.protein,
    this.carbs,
    this.fat,
    this.fiber,
    this.sugar,
    this.sodium,
    this.calories,
    this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ymd'] = Variable<int>(ymd);
    if (!nullToAbsent || waterIntake != null) {
      map['water_intake'] = Variable<double>(waterIntake);
    }
    if (!nullToAbsent || caffeine != null) {
      map['caffeine'] = Variable<double>(caffeine);
    }
    if (!nullToAbsent || protein != null) {
      map['protein'] = Variable<double>(protein);
    }
    if (!nullToAbsent || carbs != null) {
      map['carbs'] = Variable<double>(carbs);
    }
    if (!nullToAbsent || fat != null) {
      map['fat'] = Variable<double>(fat);
    }
    if (!nullToAbsent || fiber != null) {
      map['fiber'] = Variable<double>(fiber);
    }
    if (!nullToAbsent || sugar != null) {
      map['sugar'] = Variable<double>(sugar);
    }
    if (!nullToAbsent || sodium != null) {
      map['sodium'] = Variable<double>(sodium);
    }
    if (!nullToAbsent || calories != null) {
      map['calories'] = Variable<int>(calories);
    }
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  NutritionMetricsCompanion toCompanion(bool nullToAbsent) {
    return NutritionMetricsCompanion(
      ymd: Value(ymd),
      waterIntake: waterIntake == null && nullToAbsent
          ? const Value.absent()
          : Value(waterIntake),
      caffeine: caffeine == null && nullToAbsent
          ? const Value.absent()
          : Value(caffeine),
      protein: protein == null && nullToAbsent
          ? const Value.absent()
          : Value(protein),
      carbs: carbs == null && nullToAbsent
          ? const Value.absent()
          : Value(carbs),
      fat: fat == null && nullToAbsent ? const Value.absent() : Value(fat),
      fiber: fiber == null && nullToAbsent
          ? const Value.absent()
          : Value(fiber),
      sugar: sugar == null && nullToAbsent
          ? const Value.absent()
          : Value(sugar),
      sodium: sodium == null && nullToAbsent
          ? const Value.absent()
          : Value(sodium),
      calories: calories == null && nullToAbsent
          ? const Value.absent()
          : Value(calories),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory NutritionMetric.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NutritionMetric(
      ymd: serializer.fromJson<int>(json['ymd']),
      waterIntake: serializer.fromJson<double?>(json['waterIntake']),
      caffeine: serializer.fromJson<double?>(json['caffeine']),
      protein: serializer.fromJson<double?>(json['protein']),
      carbs: serializer.fromJson<double?>(json['carbs']),
      fat: serializer.fromJson<double?>(json['fat']),
      fiber: serializer.fromJson<double?>(json['fiber']),
      sugar: serializer.fromJson<double?>(json['sugar']),
      sodium: serializer.fromJson<double?>(json['sodium']),
      calories: serializer.fromJson<int?>(json['calories']),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ymd': serializer.toJson<int>(ymd),
      'waterIntake': serializer.toJson<double?>(waterIntake),
      'caffeine': serializer.toJson<double?>(caffeine),
      'protein': serializer.toJson<double?>(protein),
      'carbs': serializer.toJson<double?>(carbs),
      'fat': serializer.toJson<double?>(fat),
      'fiber': serializer.toJson<double?>(fiber),
      'sugar': serializer.toJson<double?>(sugar),
      'sodium': serializer.toJson<double?>(sodium),
      'calories': serializer.toJson<int?>(calories),
      'source': serializer.toJson<String?>(source),
    };
  }

  NutritionMetric copyWith({
    int? ymd,
    Value<double?> waterIntake = const Value.absent(),
    Value<double?> caffeine = const Value.absent(),
    Value<double?> protein = const Value.absent(),
    Value<double?> carbs = const Value.absent(),
    Value<double?> fat = const Value.absent(),
    Value<double?> fiber = const Value.absent(),
    Value<double?> sugar = const Value.absent(),
    Value<double?> sodium = const Value.absent(),
    Value<int?> calories = const Value.absent(),
    Value<String?> source = const Value.absent(),
  }) => NutritionMetric(
    ymd: ymd ?? this.ymd,
    waterIntake: waterIntake.present ? waterIntake.value : this.waterIntake,
    caffeine: caffeine.present ? caffeine.value : this.caffeine,
    protein: protein.present ? protein.value : this.protein,
    carbs: carbs.present ? carbs.value : this.carbs,
    fat: fat.present ? fat.value : this.fat,
    fiber: fiber.present ? fiber.value : this.fiber,
    sugar: sugar.present ? sugar.value : this.sugar,
    sodium: sodium.present ? sodium.value : this.sodium,
    calories: calories.present ? calories.value : this.calories,
    source: source.present ? source.value : this.source,
  );
  NutritionMetric copyWithCompanion(NutritionMetricsCompanion data) {
    return NutritionMetric(
      ymd: data.ymd.present ? data.ymd.value : this.ymd,
      waterIntake: data.waterIntake.present
          ? data.waterIntake.value
          : this.waterIntake,
      caffeine: data.caffeine.present ? data.caffeine.value : this.caffeine,
      protein: data.protein.present ? data.protein.value : this.protein,
      carbs: data.carbs.present ? data.carbs.value : this.carbs,
      fat: data.fat.present ? data.fat.value : this.fat,
      fiber: data.fiber.present ? data.fiber.value : this.fiber,
      sugar: data.sugar.present ? data.sugar.value : this.sugar,
      sodium: data.sodium.present ? data.sodium.value : this.sodium,
      calories: data.calories.present ? data.calories.value : this.calories,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NutritionMetric(')
          ..write('ymd: $ymd, ')
          ..write('waterIntake: $waterIntake, ')
          ..write('caffeine: $caffeine, ')
          ..write('protein: $protein, ')
          ..write('carbs: $carbs, ')
          ..write('fat: $fat, ')
          ..write('fiber: $fiber, ')
          ..write('sugar: $sugar, ')
          ..write('sodium: $sodium, ')
          ..write('calories: $calories, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    ymd,
    waterIntake,
    caffeine,
    protein,
    carbs,
    fat,
    fiber,
    sugar,
    sodium,
    calories,
    source,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NutritionMetric &&
          other.ymd == this.ymd &&
          other.waterIntake == this.waterIntake &&
          other.caffeine == this.caffeine &&
          other.protein == this.protein &&
          other.carbs == this.carbs &&
          other.fat == this.fat &&
          other.fiber == this.fiber &&
          other.sugar == this.sugar &&
          other.sodium == this.sodium &&
          other.calories == this.calories &&
          other.source == this.source);
}

class NutritionMetricsCompanion extends UpdateCompanion<NutritionMetric> {
  final Value<int> ymd;
  final Value<double?> waterIntake;
  final Value<double?> caffeine;
  final Value<double?> protein;
  final Value<double?> carbs;
  final Value<double?> fat;
  final Value<double?> fiber;
  final Value<double?> sugar;
  final Value<double?> sodium;
  final Value<int?> calories;
  final Value<String?> source;
  const NutritionMetricsCompanion({
    this.ymd = const Value.absent(),
    this.waterIntake = const Value.absent(),
    this.caffeine = const Value.absent(),
    this.protein = const Value.absent(),
    this.carbs = const Value.absent(),
    this.fat = const Value.absent(),
    this.fiber = const Value.absent(),
    this.sugar = const Value.absent(),
    this.sodium = const Value.absent(),
    this.calories = const Value.absent(),
    this.source = const Value.absent(),
  });
  NutritionMetricsCompanion.insert({
    this.ymd = const Value.absent(),
    this.waterIntake = const Value.absent(),
    this.caffeine = const Value.absent(),
    this.protein = const Value.absent(),
    this.carbs = const Value.absent(),
    this.fat = const Value.absent(),
    this.fiber = const Value.absent(),
    this.sugar = const Value.absent(),
    this.sodium = const Value.absent(),
    this.calories = const Value.absent(),
    this.source = const Value.absent(),
  });
  static Insertable<NutritionMetric> custom({
    Expression<int>? ymd,
    Expression<double>? waterIntake,
    Expression<double>? caffeine,
    Expression<double>? protein,
    Expression<double>? carbs,
    Expression<double>? fat,
    Expression<double>? fiber,
    Expression<double>? sugar,
    Expression<double>? sodium,
    Expression<int>? calories,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (ymd != null) 'ymd': ymd,
      if (waterIntake != null) 'water_intake': waterIntake,
      if (caffeine != null) 'caffeine': caffeine,
      if (protein != null) 'protein': protein,
      if (carbs != null) 'carbs': carbs,
      if (fat != null) 'fat': fat,
      if (fiber != null) 'fiber': fiber,
      if (sugar != null) 'sugar': sugar,
      if (sodium != null) 'sodium': sodium,
      if (calories != null) 'calories': calories,
      if (source != null) 'source': source,
    });
  }

  NutritionMetricsCompanion copyWith({
    Value<int>? ymd,
    Value<double?>? waterIntake,
    Value<double?>? caffeine,
    Value<double?>? protein,
    Value<double?>? carbs,
    Value<double?>? fat,
    Value<double?>? fiber,
    Value<double?>? sugar,
    Value<double?>? sodium,
    Value<int?>? calories,
    Value<String?>? source,
  }) {
    return NutritionMetricsCompanion(
      ymd: ymd ?? this.ymd,
      waterIntake: waterIntake ?? this.waterIntake,
      caffeine: caffeine ?? this.caffeine,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      fat: fat ?? this.fat,
      fiber: fiber ?? this.fiber,
      sugar: sugar ?? this.sugar,
      sodium: sodium ?? this.sodium,
      calories: calories ?? this.calories,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ymd.present) {
      map['ymd'] = Variable<int>(ymd.value);
    }
    if (waterIntake.present) {
      map['water_intake'] = Variable<double>(waterIntake.value);
    }
    if (caffeine.present) {
      map['caffeine'] = Variable<double>(caffeine.value);
    }
    if (protein.present) {
      map['protein'] = Variable<double>(protein.value);
    }
    if (carbs.present) {
      map['carbs'] = Variable<double>(carbs.value);
    }
    if (fat.present) {
      map['fat'] = Variable<double>(fat.value);
    }
    if (fiber.present) {
      map['fiber'] = Variable<double>(fiber.value);
    }
    if (sugar.present) {
      map['sugar'] = Variable<double>(sugar.value);
    }
    if (sodium.present) {
      map['sodium'] = Variable<double>(sodium.value);
    }
    if (calories.present) {
      map['calories'] = Variable<int>(calories.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NutritionMetricsCompanion(')
          ..write('ymd: $ymd, ')
          ..write('waterIntake: $waterIntake, ')
          ..write('caffeine: $caffeine, ')
          ..write('protein: $protein, ')
          ..write('carbs: $carbs, ')
          ..write('fat: $fat, ')
          ..write('fiber: $fiber, ')
          ..write('sugar: $sugar, ')
          ..write('sodium: $sodium, ')
          ..write('calories: $calories, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $MindfulnessMetricsTable extends MindfulnessMetrics
    with TableInfo<$MindfulnessMetricsTable, MindfulnessMetric> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MindfulnessMetricsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ymdMeta = const VerificationMeta('ymd');
  @override
  late final GeneratedColumn<int> ymd = GeneratedColumn<int>(
    'ymd',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mindfulnessMinutesMeta =
      const VerificationMeta('mindfulnessMinutes');
  @override
  late final GeneratedColumn<int> mindfulnessMinutes = GeneratedColumn<int>(
    'mindfulness_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _headacheMinutesMeta = const VerificationMeta(
    'headacheMinutes',
  );
  @override
  late final GeneratedColumn<int> headacheMinutes = GeneratedColumn<int>(
    'headache_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _headacheSeverityMeta = const VerificationMeta(
    'headacheSeverity',
  );
  @override
  late final GeneratedColumn<String> headacheSeverity = GeneratedColumn<String>(
    'headache_severity',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    ymd,
    mindfulnessMinutes,
    headacheMinutes,
    headacheSeverity,
    source,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mindfulness_metrics';
  @override
  VerificationContext validateIntegrity(
    Insertable<MindfulnessMetric> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ymd')) {
      context.handle(
        _ymdMeta,
        ymd.isAcceptableOrUnknown(data['ymd']!, _ymdMeta),
      );
    }
    if (data.containsKey('mindfulness_minutes')) {
      context.handle(
        _mindfulnessMinutesMeta,
        mindfulnessMinutes.isAcceptableOrUnknown(
          data['mindfulness_minutes']!,
          _mindfulnessMinutesMeta,
        ),
      );
    }
    if (data.containsKey('headache_minutes')) {
      context.handle(
        _headacheMinutesMeta,
        headacheMinutes.isAcceptableOrUnknown(
          data['headache_minutes']!,
          _headacheMinutesMeta,
        ),
      );
    }
    if (data.containsKey('headache_severity')) {
      context.handle(
        _headacheSeverityMeta,
        headacheSeverity.isAcceptableOrUnknown(
          data['headache_severity']!,
          _headacheSeverityMeta,
        ),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ymd};
  @override
  MindfulnessMetric map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MindfulnessMetric(
      ymd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ymd'],
      )!,
      mindfulnessMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mindfulness_minutes'],
      ),
      headacheMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}headache_minutes'],
      ),
      headacheSeverity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}headache_severity'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $MindfulnessMetricsTable createAlias(String alias) {
    return $MindfulnessMetricsTable(attachedDatabase, alias);
  }
}

class MindfulnessMetric extends DataClass
    implements Insertable<MindfulnessMetric> {
  final int ymd;
  final int? mindfulnessMinutes;
  final int? headacheMinutes;
  final String? headacheSeverity;
  final String? source;
  const MindfulnessMetric({
    required this.ymd,
    this.mindfulnessMinutes,
    this.headacheMinutes,
    this.headacheSeverity,
    this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ymd'] = Variable<int>(ymd);
    if (!nullToAbsent || mindfulnessMinutes != null) {
      map['mindfulness_minutes'] = Variable<int>(mindfulnessMinutes);
    }
    if (!nullToAbsent || headacheMinutes != null) {
      map['headache_minutes'] = Variable<int>(headacheMinutes);
    }
    if (!nullToAbsent || headacheSeverity != null) {
      map['headache_severity'] = Variable<String>(headacheSeverity);
    }
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  MindfulnessMetricsCompanion toCompanion(bool nullToAbsent) {
    return MindfulnessMetricsCompanion(
      ymd: Value(ymd),
      mindfulnessMinutes: mindfulnessMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(mindfulnessMinutes),
      headacheMinutes: headacheMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(headacheMinutes),
      headacheSeverity: headacheSeverity == null && nullToAbsent
          ? const Value.absent()
          : Value(headacheSeverity),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory MindfulnessMetric.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MindfulnessMetric(
      ymd: serializer.fromJson<int>(json['ymd']),
      mindfulnessMinutes: serializer.fromJson<int?>(json['mindfulnessMinutes']),
      headacheMinutes: serializer.fromJson<int?>(json['headacheMinutes']),
      headacheSeverity: serializer.fromJson<String?>(json['headacheSeverity']),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ymd': serializer.toJson<int>(ymd),
      'mindfulnessMinutes': serializer.toJson<int?>(mindfulnessMinutes),
      'headacheMinutes': serializer.toJson<int?>(headacheMinutes),
      'headacheSeverity': serializer.toJson<String?>(headacheSeverity),
      'source': serializer.toJson<String?>(source),
    };
  }

  MindfulnessMetric copyWith({
    int? ymd,
    Value<int?> mindfulnessMinutes = const Value.absent(),
    Value<int?> headacheMinutes = const Value.absent(),
    Value<String?> headacheSeverity = const Value.absent(),
    Value<String?> source = const Value.absent(),
  }) => MindfulnessMetric(
    ymd: ymd ?? this.ymd,
    mindfulnessMinutes: mindfulnessMinutes.present
        ? mindfulnessMinutes.value
        : this.mindfulnessMinutes,
    headacheMinutes: headacheMinutes.present
        ? headacheMinutes.value
        : this.headacheMinutes,
    headacheSeverity: headacheSeverity.present
        ? headacheSeverity.value
        : this.headacheSeverity,
    source: source.present ? source.value : this.source,
  );
  MindfulnessMetric copyWithCompanion(MindfulnessMetricsCompanion data) {
    return MindfulnessMetric(
      ymd: data.ymd.present ? data.ymd.value : this.ymd,
      mindfulnessMinutes: data.mindfulnessMinutes.present
          ? data.mindfulnessMinutes.value
          : this.mindfulnessMinutes,
      headacheMinutes: data.headacheMinutes.present
          ? data.headacheMinutes.value
          : this.headacheMinutes,
      headacheSeverity: data.headacheSeverity.present
          ? data.headacheSeverity.value
          : this.headacheSeverity,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MindfulnessMetric(')
          ..write('ymd: $ymd, ')
          ..write('mindfulnessMinutes: $mindfulnessMinutes, ')
          ..write('headacheMinutes: $headacheMinutes, ')
          ..write('headacheSeverity: $headacheSeverity, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    ymd,
    mindfulnessMinutes,
    headacheMinutes,
    headacheSeverity,
    source,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MindfulnessMetric &&
          other.ymd == this.ymd &&
          other.mindfulnessMinutes == this.mindfulnessMinutes &&
          other.headacheMinutes == this.headacheMinutes &&
          other.headacheSeverity == this.headacheSeverity &&
          other.source == this.source);
}

class MindfulnessMetricsCompanion extends UpdateCompanion<MindfulnessMetric> {
  final Value<int> ymd;
  final Value<int?> mindfulnessMinutes;
  final Value<int?> headacheMinutes;
  final Value<String?> headacheSeverity;
  final Value<String?> source;
  const MindfulnessMetricsCompanion({
    this.ymd = const Value.absent(),
    this.mindfulnessMinutes = const Value.absent(),
    this.headacheMinutes = const Value.absent(),
    this.headacheSeverity = const Value.absent(),
    this.source = const Value.absent(),
  });
  MindfulnessMetricsCompanion.insert({
    this.ymd = const Value.absent(),
    this.mindfulnessMinutes = const Value.absent(),
    this.headacheMinutes = const Value.absent(),
    this.headacheSeverity = const Value.absent(),
    this.source = const Value.absent(),
  });
  static Insertable<MindfulnessMetric> custom({
    Expression<int>? ymd,
    Expression<int>? mindfulnessMinutes,
    Expression<int>? headacheMinutes,
    Expression<String>? headacheSeverity,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (ymd != null) 'ymd': ymd,
      if (mindfulnessMinutes != null) 'mindfulness_minutes': mindfulnessMinutes,
      if (headacheMinutes != null) 'headache_minutes': headacheMinutes,
      if (headacheSeverity != null) 'headache_severity': headacheSeverity,
      if (source != null) 'source': source,
    });
  }

  MindfulnessMetricsCompanion copyWith({
    Value<int>? ymd,
    Value<int?>? mindfulnessMinutes,
    Value<int?>? headacheMinutes,
    Value<String?>? headacheSeverity,
    Value<String?>? source,
  }) {
    return MindfulnessMetricsCompanion(
      ymd: ymd ?? this.ymd,
      mindfulnessMinutes: mindfulnessMinutes ?? this.mindfulnessMinutes,
      headacheMinutes: headacheMinutes ?? this.headacheMinutes,
      headacheSeverity: headacheSeverity ?? this.headacheSeverity,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ymd.present) {
      map['ymd'] = Variable<int>(ymd.value);
    }
    if (mindfulnessMinutes.present) {
      map['mindfulness_minutes'] = Variable<int>(mindfulnessMinutes.value);
    }
    if (headacheMinutes.present) {
      map['headache_minutes'] = Variable<int>(headacheMinutes.value);
    }
    if (headacheSeverity.present) {
      map['headache_severity'] = Variable<String>(headacheSeverity.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MindfulnessMetricsCompanion(')
          ..write('ymd: $ymd, ')
          ..write('mindfulnessMinutes: $mindfulnessMinutes, ')
          ..write('headacheMinutes: $headacheMinutes, ')
          ..write('headacheSeverity: $headacheSeverity, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $WorkoutSessionsTable extends WorkoutSessions
    with TableInfo<$WorkoutSessionsTable, WorkoutSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _startMeta = const VerificationMeta('start');
  @override
  late final GeneratedColumn<DateTime> start = GeneratedColumn<DateTime>(
    'start',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endMeta = const VerificationMeta('end');
  @override
  late final GeneratedColumn<DateTime> end = GeneratedColumn<DateTime>(
    'end',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workoutTypeMeta = const VerificationMeta(
    'workoutType',
  );
  @override
  late final GeneratedColumn<String> workoutType = GeneratedColumn<String>(
    'workout_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMinutesMeta = const VerificationMeta(
    'durationMinutes',
  );
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
    'duration_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _distanceMeta = const VerificationMeta(
    'distance',
  );
  @override
  late final GeneratedColumn<double> distance = GeneratedColumn<double>(
    'distance',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeEnergyBurnedMeta =
      const VerificationMeta('activeEnergyBurned');
  @override
  late final GeneratedColumn<double> activeEnergyBurned =
      GeneratedColumn<double>(
        'active_energy_burned',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _averageHeartRateMeta = const VerificationMeta(
    'averageHeartRate',
  );
  @override
  late final GeneratedColumn<int> averageHeartRate = GeneratedColumn<int>(
    'average_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxHeartRateMeta = const VerificationMeta(
    'maxHeartRate',
  );
  @override
  late final GeneratedColumn<int> maxHeartRate = GeneratedColumn<int>(
    'max_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    start,
    end,
    workoutType,
    durationMinutes,
    distance,
    activeEnergyBurned,
    averageHeartRate,
    maxHeartRate,
    source,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('start')) {
      context.handle(
        _startMeta,
        start.isAcceptableOrUnknown(data['start']!, _startMeta),
      );
    } else if (isInserting) {
      context.missing(_startMeta);
    }
    if (data.containsKey('end')) {
      context.handle(
        _endMeta,
        end.isAcceptableOrUnknown(data['end']!, _endMeta),
      );
    } else if (isInserting) {
      context.missing(_endMeta);
    }
    if (data.containsKey('workout_type')) {
      context.handle(
        _workoutTypeMeta,
        workoutType.isAcceptableOrUnknown(
          data['workout_type']!,
          _workoutTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workoutTypeMeta);
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
        _durationMinutesMeta,
        durationMinutes.isAcceptableOrUnknown(
          data['duration_minutes']!,
          _durationMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationMinutesMeta);
    }
    if (data.containsKey('distance')) {
      context.handle(
        _distanceMeta,
        distance.isAcceptableOrUnknown(data['distance']!, _distanceMeta),
      );
    }
    if (data.containsKey('active_energy_burned')) {
      context.handle(
        _activeEnergyBurnedMeta,
        activeEnergyBurned.isAcceptableOrUnknown(
          data['active_energy_burned']!,
          _activeEnergyBurnedMeta,
        ),
      );
    }
    if (data.containsKey('average_heart_rate')) {
      context.handle(
        _averageHeartRateMeta,
        averageHeartRate.isAcceptableOrUnknown(
          data['average_heart_rate']!,
          _averageHeartRateMeta,
        ),
      );
    }
    if (data.containsKey('max_heart_rate')) {
      context.handle(
        _maxHeartRateMeta,
        maxHeartRate.isAcceptableOrUnknown(
          data['max_heart_rate']!,
          _maxHeartRateMeta,
        ),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      start: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start'],
      )!,
      end: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end'],
      )!,
      workoutType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workout_type'],
      )!,
      durationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_minutes'],
      )!,
      distance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance'],
      ),
      activeEnergyBurned: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}active_energy_burned'],
      ),
      averageHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}average_heart_rate'],
      ),
      maxHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_heart_rate'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $WorkoutSessionsTable createAlias(String alias) {
    return $WorkoutSessionsTable(attachedDatabase, alias);
  }
}

class WorkoutSession extends DataClass implements Insertable<WorkoutSession> {
  final int id;
  final DateTime start;
  final DateTime end;
  final String workoutType;
  final int durationMinutes;
  final double? distance;
  final double? activeEnergyBurned;
  final int? averageHeartRate;
  final int? maxHeartRate;
  final String? source;
  const WorkoutSession({
    required this.id,
    required this.start,
    required this.end,
    required this.workoutType,
    required this.durationMinutes,
    this.distance,
    this.activeEnergyBurned,
    this.averageHeartRate,
    this.maxHeartRate,
    this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['start'] = Variable<DateTime>(start);
    map['end'] = Variable<DateTime>(end);
    map['workout_type'] = Variable<String>(workoutType);
    map['duration_minutes'] = Variable<int>(durationMinutes);
    if (!nullToAbsent || distance != null) {
      map['distance'] = Variable<double>(distance);
    }
    if (!nullToAbsent || activeEnergyBurned != null) {
      map['active_energy_burned'] = Variable<double>(activeEnergyBurned);
    }
    if (!nullToAbsent || averageHeartRate != null) {
      map['average_heart_rate'] = Variable<int>(averageHeartRate);
    }
    if (!nullToAbsent || maxHeartRate != null) {
      map['max_heart_rate'] = Variable<int>(maxHeartRate);
    }
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  WorkoutSessionsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSessionsCompanion(
      id: Value(id),
      start: Value(start),
      end: Value(end),
      workoutType: Value(workoutType),
      durationMinutes: Value(durationMinutes),
      distance: distance == null && nullToAbsent
          ? const Value.absent()
          : Value(distance),
      activeEnergyBurned: activeEnergyBurned == null && nullToAbsent
          ? const Value.absent()
          : Value(activeEnergyBurned),
      averageHeartRate: averageHeartRate == null && nullToAbsent
          ? const Value.absent()
          : Value(averageHeartRate),
      maxHeartRate: maxHeartRate == null && nullToAbsent
          ? const Value.absent()
          : Value(maxHeartRate),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory WorkoutSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSession(
      id: serializer.fromJson<int>(json['id']),
      start: serializer.fromJson<DateTime>(json['start']),
      end: serializer.fromJson<DateTime>(json['end']),
      workoutType: serializer.fromJson<String>(json['workoutType']),
      durationMinutes: serializer.fromJson<int>(json['durationMinutes']),
      distance: serializer.fromJson<double?>(json['distance']),
      activeEnergyBurned: serializer.fromJson<double?>(
        json['activeEnergyBurned'],
      ),
      averageHeartRate: serializer.fromJson<int?>(json['averageHeartRate']),
      maxHeartRate: serializer.fromJson<int?>(json['maxHeartRate']),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'start': serializer.toJson<DateTime>(start),
      'end': serializer.toJson<DateTime>(end),
      'workoutType': serializer.toJson<String>(workoutType),
      'durationMinutes': serializer.toJson<int>(durationMinutes),
      'distance': serializer.toJson<double?>(distance),
      'activeEnergyBurned': serializer.toJson<double?>(activeEnergyBurned),
      'averageHeartRate': serializer.toJson<int?>(averageHeartRate),
      'maxHeartRate': serializer.toJson<int?>(maxHeartRate),
      'source': serializer.toJson<String?>(source),
    };
  }

  WorkoutSession copyWith({
    int? id,
    DateTime? start,
    DateTime? end,
    String? workoutType,
    int? durationMinutes,
    Value<double?> distance = const Value.absent(),
    Value<double?> activeEnergyBurned = const Value.absent(),
    Value<int?> averageHeartRate = const Value.absent(),
    Value<int?> maxHeartRate = const Value.absent(),
    Value<String?> source = const Value.absent(),
  }) => WorkoutSession(
    id: id ?? this.id,
    start: start ?? this.start,
    end: end ?? this.end,
    workoutType: workoutType ?? this.workoutType,
    durationMinutes: durationMinutes ?? this.durationMinutes,
    distance: distance.present ? distance.value : this.distance,
    activeEnergyBurned: activeEnergyBurned.present
        ? activeEnergyBurned.value
        : this.activeEnergyBurned,
    averageHeartRate: averageHeartRate.present
        ? averageHeartRate.value
        : this.averageHeartRate,
    maxHeartRate: maxHeartRate.present ? maxHeartRate.value : this.maxHeartRate,
    source: source.present ? source.value : this.source,
  );
  WorkoutSession copyWithCompanion(WorkoutSessionsCompanion data) {
    return WorkoutSession(
      id: data.id.present ? data.id.value : this.id,
      start: data.start.present ? data.start.value : this.start,
      end: data.end.present ? data.end.value : this.end,
      workoutType: data.workoutType.present
          ? data.workoutType.value
          : this.workoutType,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      distance: data.distance.present ? data.distance.value : this.distance,
      activeEnergyBurned: data.activeEnergyBurned.present
          ? data.activeEnergyBurned.value
          : this.activeEnergyBurned,
      averageHeartRate: data.averageHeartRate.present
          ? data.averageHeartRate.value
          : this.averageHeartRate,
      maxHeartRate: data.maxHeartRate.present
          ? data.maxHeartRate.value
          : this.maxHeartRate,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSession(')
          ..write('id: $id, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('workoutType: $workoutType, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('distance: $distance, ')
          ..write('activeEnergyBurned: $activeEnergyBurned, ')
          ..write('averageHeartRate: $averageHeartRate, ')
          ..write('maxHeartRate: $maxHeartRate, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    start,
    end,
    workoutType,
    durationMinutes,
    distance,
    activeEnergyBurned,
    averageHeartRate,
    maxHeartRate,
    source,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSession &&
          other.id == this.id &&
          other.start == this.start &&
          other.end == this.end &&
          other.workoutType == this.workoutType &&
          other.durationMinutes == this.durationMinutes &&
          other.distance == this.distance &&
          other.activeEnergyBurned == this.activeEnergyBurned &&
          other.averageHeartRate == this.averageHeartRate &&
          other.maxHeartRate == this.maxHeartRate &&
          other.source == this.source);
}

class WorkoutSessionsCompanion extends UpdateCompanion<WorkoutSession> {
  final Value<int> id;
  final Value<DateTime> start;
  final Value<DateTime> end;
  final Value<String> workoutType;
  final Value<int> durationMinutes;
  final Value<double?> distance;
  final Value<double?> activeEnergyBurned;
  final Value<int?> averageHeartRate;
  final Value<int?> maxHeartRate;
  final Value<String?> source;
  const WorkoutSessionsCompanion({
    this.id = const Value.absent(),
    this.start = const Value.absent(),
    this.end = const Value.absent(),
    this.workoutType = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.distance = const Value.absent(),
    this.activeEnergyBurned = const Value.absent(),
    this.averageHeartRate = const Value.absent(),
    this.maxHeartRate = const Value.absent(),
    this.source = const Value.absent(),
  });
  WorkoutSessionsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime start,
    required DateTime end,
    required String workoutType,
    required int durationMinutes,
    this.distance = const Value.absent(),
    this.activeEnergyBurned = const Value.absent(),
    this.averageHeartRate = const Value.absent(),
    this.maxHeartRate = const Value.absent(),
    this.source = const Value.absent(),
  }) : start = Value(start),
       end = Value(end),
       workoutType = Value(workoutType),
       durationMinutes = Value(durationMinutes);
  static Insertable<WorkoutSession> custom({
    Expression<int>? id,
    Expression<DateTime>? start,
    Expression<DateTime>? end,
    Expression<String>? workoutType,
    Expression<int>? durationMinutes,
    Expression<double>? distance,
    Expression<double>? activeEnergyBurned,
    Expression<int>? averageHeartRate,
    Expression<int>? maxHeartRate,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (start != null) 'start': start,
      if (end != null) 'end': end,
      if (workoutType != null) 'workout_type': workoutType,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (distance != null) 'distance': distance,
      if (activeEnergyBurned != null)
        'active_energy_burned': activeEnergyBurned,
      if (averageHeartRate != null) 'average_heart_rate': averageHeartRate,
      if (maxHeartRate != null) 'max_heart_rate': maxHeartRate,
      if (source != null) 'source': source,
    });
  }

  WorkoutSessionsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? start,
    Value<DateTime>? end,
    Value<String>? workoutType,
    Value<int>? durationMinutes,
    Value<double?>? distance,
    Value<double?>? activeEnergyBurned,
    Value<int?>? averageHeartRate,
    Value<int?>? maxHeartRate,
    Value<String?>? source,
  }) {
    return WorkoutSessionsCompanion(
      id: id ?? this.id,
      start: start ?? this.start,
      end: end ?? this.end,
      workoutType: workoutType ?? this.workoutType,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      distance: distance ?? this.distance,
      activeEnergyBurned: activeEnergyBurned ?? this.activeEnergyBurned,
      averageHeartRate: averageHeartRate ?? this.averageHeartRate,
      maxHeartRate: maxHeartRate ?? this.maxHeartRate,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (start.present) {
      map['start'] = Variable<DateTime>(start.value);
    }
    if (end.present) {
      map['end'] = Variable<DateTime>(end.value);
    }
    if (workoutType.present) {
      map['workout_type'] = Variable<String>(workoutType.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (distance.present) {
      map['distance'] = Variable<double>(distance.value);
    }
    if (activeEnergyBurned.present) {
      map['active_energy_burned'] = Variable<double>(activeEnergyBurned.value);
    }
    if (averageHeartRate.present) {
      map['average_heart_rate'] = Variable<int>(averageHeartRate.value);
    }
    if (maxHeartRate.present) {
      map['max_heart_rate'] = Variable<int>(maxHeartRate.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSessionsCompanion(')
          ..write('id: $id, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('workoutType: $workoutType, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('distance: $distance, ')
          ..write('activeEnergyBurned: $activeEnergyBurned, ')
          ..write('averageHeartRate: $averageHeartRate, ')
          ..write('maxHeartRate: $maxHeartRate, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $HealthReportsTable extends HealthReports
    with TableInfo<$HealthReportsTable, HealthReport> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthReportsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _generatedAtMeta = const VerificationMeta(
    'generatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> generatedAt = GeneratedColumn<DateTime>(
    'generated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _insightsMeta = const VerificationMeta(
    'insights',
  );
  @override
  late final GeneratedColumn<String> insights = GeneratedColumn<String>(
    'insights',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recommendationsMeta = const VerificationMeta(
    'recommendations',
  );
  @override
  late final GeneratedColumn<String> recommendations = GeneratedColumn<String>(
    'recommendations',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keyMetricsMeta = const VerificationMeta(
    'keyMetrics',
  );
  @override
  late final GeneratedColumn<String> keyMetrics = GeneratedColumn<String>(
    'key_metrics',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trendsMeta = const VerificationMeta('trends');
  @override
  late final GeneratedColumn<String> trends = GeneratedColumn<String>(
    'trends',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    category,
    startDate,
    endDate,
    generatedAt,
    title,
    summary,
    insights,
    recommendations,
    keyMetrics,
    trends,
    data,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_reports';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthReport> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('generated_at')) {
      context.handle(
        _generatedAtMeta,
        generatedAt.isAcceptableOrUnknown(
          data['generated_at']!,
          _generatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_generatedAtMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    } else if (isInserting) {
      context.missing(_summaryMeta);
    }
    if (data.containsKey('insights')) {
      context.handle(
        _insightsMeta,
        insights.isAcceptableOrUnknown(data['insights']!, _insightsMeta),
      );
    } else if (isInserting) {
      context.missing(_insightsMeta);
    }
    if (data.containsKey('recommendations')) {
      context.handle(
        _recommendationsMeta,
        recommendations.isAcceptableOrUnknown(
          data['recommendations']!,
          _recommendationsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recommendationsMeta);
    }
    if (data.containsKey('key_metrics')) {
      context.handle(
        _keyMetricsMeta,
        keyMetrics.isAcceptableOrUnknown(data['key_metrics']!, _keyMetricsMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMetricsMeta);
    }
    if (data.containsKey('trends')) {
      context.handle(
        _trendsMeta,
        trends.isAcceptableOrUnknown(data['trends']!, _trendsMeta),
      );
    } else if (isInserting) {
      context.missing(_trendsMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthReport map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthReport(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      )!,
      generatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}generated_at'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      insights: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}insights'],
      )!,
      recommendations: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recommendations'],
      )!,
      keyMetrics: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key_metrics'],
      )!,
      trends: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trends'],
      )!,
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
    );
  }

  @override
  $HealthReportsTable createAlias(String alias) {
    return $HealthReportsTable(attachedDatabase, alias);
  }
}

class HealthReport extends DataClass implements Insertable<HealthReport> {
  final String id;
  final String type;
  final String category;
  final DateTime startDate;
  final DateTime endDate;
  final DateTime generatedAt;
  final String title;
  final String summary;
  final String insights;
  final String recommendations;
  final String keyMetrics;
  final String trends;
  final String data;
  const HealthReport({
    required this.id,
    required this.type,
    required this.category,
    required this.startDate,
    required this.endDate,
    required this.generatedAt,
    required this.title,
    required this.summary,
    required this.insights,
    required this.recommendations,
    required this.keyMetrics,
    required this.trends,
    required this.data,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['type'] = Variable<String>(type);
    map['category'] = Variable<String>(category);
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    map['generated_at'] = Variable<DateTime>(generatedAt);
    map['title'] = Variable<String>(title);
    map['summary'] = Variable<String>(summary);
    map['insights'] = Variable<String>(insights);
    map['recommendations'] = Variable<String>(recommendations);
    map['key_metrics'] = Variable<String>(keyMetrics);
    map['trends'] = Variable<String>(trends);
    map['data'] = Variable<String>(data);
    return map;
  }

  HealthReportsCompanion toCompanion(bool nullToAbsent) {
    return HealthReportsCompanion(
      id: Value(id),
      type: Value(type),
      category: Value(category),
      startDate: Value(startDate),
      endDate: Value(endDate),
      generatedAt: Value(generatedAt),
      title: Value(title),
      summary: Value(summary),
      insights: Value(insights),
      recommendations: Value(recommendations),
      keyMetrics: Value(keyMetrics),
      trends: Value(trends),
      data: Value(data),
    );
  }

  factory HealthReport.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthReport(
      id: serializer.fromJson<String>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      category: serializer.fromJson<String>(json['category']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      generatedAt: serializer.fromJson<DateTime>(json['generatedAt']),
      title: serializer.fromJson<String>(json['title']),
      summary: serializer.fromJson<String>(json['summary']),
      insights: serializer.fromJson<String>(json['insights']),
      recommendations: serializer.fromJson<String>(json['recommendations']),
      keyMetrics: serializer.fromJson<String>(json['keyMetrics']),
      trends: serializer.fromJson<String>(json['trends']),
      data: serializer.fromJson<String>(json['data']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(type),
      'category': serializer.toJson<String>(category),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'generatedAt': serializer.toJson<DateTime>(generatedAt),
      'title': serializer.toJson<String>(title),
      'summary': serializer.toJson<String>(summary),
      'insights': serializer.toJson<String>(insights),
      'recommendations': serializer.toJson<String>(recommendations),
      'keyMetrics': serializer.toJson<String>(keyMetrics),
      'trends': serializer.toJson<String>(trends),
      'data': serializer.toJson<String>(data),
    };
  }

  HealthReport copyWith({
    String? id,
    String? type,
    String? category,
    DateTime? startDate,
    DateTime? endDate,
    DateTime? generatedAt,
    String? title,
    String? summary,
    String? insights,
    String? recommendations,
    String? keyMetrics,
    String? trends,
    String? data,
  }) => HealthReport(
    id: id ?? this.id,
    type: type ?? this.type,
    category: category ?? this.category,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    generatedAt: generatedAt ?? this.generatedAt,
    title: title ?? this.title,
    summary: summary ?? this.summary,
    insights: insights ?? this.insights,
    recommendations: recommendations ?? this.recommendations,
    keyMetrics: keyMetrics ?? this.keyMetrics,
    trends: trends ?? this.trends,
    data: data ?? this.data,
  );
  HealthReport copyWithCompanion(HealthReportsCompanion data) {
    return HealthReport(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      category: data.category.present ? data.category.value : this.category,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      generatedAt: data.generatedAt.present
          ? data.generatedAt.value
          : this.generatedAt,
      title: data.title.present ? data.title.value : this.title,
      summary: data.summary.present ? data.summary.value : this.summary,
      insights: data.insights.present ? data.insights.value : this.insights,
      recommendations: data.recommendations.present
          ? data.recommendations.value
          : this.recommendations,
      keyMetrics: data.keyMetrics.present
          ? data.keyMetrics.value
          : this.keyMetrics,
      trends: data.trends.present ? data.trends.value : this.trends,
      data: data.data.present ? data.data.value : this.data,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthReport(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('category: $category, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('generatedAt: $generatedAt, ')
          ..write('title: $title, ')
          ..write('summary: $summary, ')
          ..write('insights: $insights, ')
          ..write('recommendations: $recommendations, ')
          ..write('keyMetrics: $keyMetrics, ')
          ..write('trends: $trends, ')
          ..write('data: $data')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    type,
    category,
    startDate,
    endDate,
    generatedAt,
    title,
    summary,
    insights,
    recommendations,
    keyMetrics,
    trends,
    data,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthReport &&
          other.id == this.id &&
          other.type == this.type &&
          other.category == this.category &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.generatedAt == this.generatedAt &&
          other.title == this.title &&
          other.summary == this.summary &&
          other.insights == this.insights &&
          other.recommendations == this.recommendations &&
          other.keyMetrics == this.keyMetrics &&
          other.trends == this.trends &&
          other.data == this.data);
}

class HealthReportsCompanion extends UpdateCompanion<HealthReport> {
  final Value<String> id;
  final Value<String> type;
  final Value<String> category;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<DateTime> generatedAt;
  final Value<String> title;
  final Value<String> summary;
  final Value<String> insights;
  final Value<String> recommendations;
  final Value<String> keyMetrics;
  final Value<String> trends;
  final Value<String> data;
  final Value<int> rowid;
  const HealthReportsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.category = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.generatedAt = const Value.absent(),
    this.title = const Value.absent(),
    this.summary = const Value.absent(),
    this.insights = const Value.absent(),
    this.recommendations = const Value.absent(),
    this.keyMetrics = const Value.absent(),
    this.trends = const Value.absent(),
    this.data = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HealthReportsCompanion.insert({
    required String id,
    required String type,
    required String category,
    required DateTime startDate,
    required DateTime endDate,
    required DateTime generatedAt,
    required String title,
    required String summary,
    required String insights,
    required String recommendations,
    required String keyMetrics,
    required String trends,
    required String data,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       category = Value(category),
       startDate = Value(startDate),
       endDate = Value(endDate),
       generatedAt = Value(generatedAt),
       title = Value(title),
       summary = Value(summary),
       insights = Value(insights),
       recommendations = Value(recommendations),
       keyMetrics = Value(keyMetrics),
       trends = Value(trends),
       data = Value(data);
  static Insertable<HealthReport> custom({
    Expression<String>? id,
    Expression<String>? type,
    Expression<String>? category,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<DateTime>? generatedAt,
    Expression<String>? title,
    Expression<String>? summary,
    Expression<String>? insights,
    Expression<String>? recommendations,
    Expression<String>? keyMetrics,
    Expression<String>? trends,
    Expression<String>? data,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (category != null) 'category': category,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (generatedAt != null) 'generated_at': generatedAt,
      if (title != null) 'title': title,
      if (summary != null) 'summary': summary,
      if (insights != null) 'insights': insights,
      if (recommendations != null) 'recommendations': recommendations,
      if (keyMetrics != null) 'key_metrics': keyMetrics,
      if (trends != null) 'trends': trends,
      if (data != null) 'data': data,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HealthReportsCompanion copyWith({
    Value<String>? id,
    Value<String>? type,
    Value<String>? category,
    Value<DateTime>? startDate,
    Value<DateTime>? endDate,
    Value<DateTime>? generatedAt,
    Value<String>? title,
    Value<String>? summary,
    Value<String>? insights,
    Value<String>? recommendations,
    Value<String>? keyMetrics,
    Value<String>? trends,
    Value<String>? data,
    Value<int>? rowid,
  }) {
    return HealthReportsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      category: category ?? this.category,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      generatedAt: generatedAt ?? this.generatedAt,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      insights: insights ?? this.insights,
      recommendations: recommendations ?? this.recommendations,
      keyMetrics: keyMetrics ?? this.keyMetrics,
      trends: trends ?? this.trends,
      data: data ?? this.data,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (generatedAt.present) {
      map['generated_at'] = Variable<DateTime>(generatedAt.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (insights.present) {
      map['insights'] = Variable<String>(insights.value);
    }
    if (recommendations.present) {
      map['recommendations'] = Variable<String>(recommendations.value);
    }
    if (keyMetrics.present) {
      map['key_metrics'] = Variable<String>(keyMetrics.value);
    }
    if (trends.present) {
      map['trends'] = Variable<String>(trends.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthReportsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('category: $category, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('generatedAt: $generatedAt, ')
          ..write('title: $title, ')
          ..write('summary: $summary, ')
          ..write('insights: $insights, ')
          ..write('recommendations: $recommendations, ')
          ..write('keyMetrics: $keyMetrics, ')
          ..write('trends: $trends, ')
          ..write('data: $data, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AdvancedFeatureConfigsTable extends AdvancedFeatureConfigs
    with TableInfo<$AdvancedFeatureConfigsTable, AdvancedFeatureConfig> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AdvancedFeatureConfigsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _featureIdMeta = const VerificationMeta(
    'featureId',
  );
  @override
  late final GeneratedColumn<String> featureId = GeneratedColumn<String>(
    'feature_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _configMeta = const VerificationMeta('config');
  @override
  late final GeneratedColumn<String> config = GeneratedColumn<String>(
    'config',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _enabledAtMeta = const VerificationMeta(
    'enabledAt',
  );
  @override
  late final GeneratedColumn<DateTime> enabledAt = GeneratedColumn<DateTime>(
    'enabled_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastUsedAtMeta = const VerificationMeta(
    'lastUsedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastUsedAt = GeneratedColumn<DateTime>(
    'last_used_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    featureId,
    enabled,
    config,
    enabledAt,
    lastUsedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'advanced_feature_configs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AdvancedFeatureConfig> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('feature_id')) {
      context.handle(
        _featureIdMeta,
        featureId.isAcceptableOrUnknown(data['feature_id']!, _featureIdMeta),
      );
    } else if (isInserting) {
      context.missing(_featureIdMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('config')) {
      context.handle(
        _configMeta,
        config.isAcceptableOrUnknown(data['config']!, _configMeta),
      );
    }
    if (data.containsKey('enabled_at')) {
      context.handle(
        _enabledAtMeta,
        enabledAt.isAcceptableOrUnknown(data['enabled_at']!, _enabledAtMeta),
      );
    }
    if (data.containsKey('last_used_at')) {
      context.handle(
        _lastUsedAtMeta,
        lastUsedAt.isAcceptableOrUnknown(
          data['last_used_at']!,
          _lastUsedAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AdvancedFeatureConfig map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AdvancedFeatureConfig(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      featureId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feature_id'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      config: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}config'],
      ),
      enabledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}enabled_at'],
      ),
      lastUsedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_used_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AdvancedFeatureConfigsTable createAlias(String alias) {
    return $AdvancedFeatureConfigsTable(attachedDatabase, alias);
  }
}

class AdvancedFeatureConfig extends DataClass
    implements Insertable<AdvancedFeatureConfig> {
  final int id;

  /// Feature identifier (e.g., 'healthkit_write', 'proactive_collection', 'ai_speech')
  final String featureId;

  /// Whether the feature is enabled
  final bool enabled;

  /// Feature-specific configuration as JSON
  final String? config;

  /// When the feature was first enabled
  final DateTime? enabledAt;

  /// Last time the feature was used
  final DateTime? lastUsedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const AdvancedFeatureConfig({
    required this.id,
    required this.featureId,
    required this.enabled,
    this.config,
    this.enabledAt,
    this.lastUsedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['feature_id'] = Variable<String>(featureId);
    map['enabled'] = Variable<bool>(enabled);
    if (!nullToAbsent || config != null) {
      map['config'] = Variable<String>(config);
    }
    if (!nullToAbsent || enabledAt != null) {
      map['enabled_at'] = Variable<DateTime>(enabledAt);
    }
    if (!nullToAbsent || lastUsedAt != null) {
      map['last_used_at'] = Variable<DateTime>(lastUsedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AdvancedFeatureConfigsCompanion toCompanion(bool nullToAbsent) {
    return AdvancedFeatureConfigsCompanion(
      id: Value(id),
      featureId: Value(featureId),
      enabled: Value(enabled),
      config: config == null && nullToAbsent
          ? const Value.absent()
          : Value(config),
      enabledAt: enabledAt == null && nullToAbsent
          ? const Value.absent()
          : Value(enabledAt),
      lastUsedAt: lastUsedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastUsedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory AdvancedFeatureConfig.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AdvancedFeatureConfig(
      id: serializer.fromJson<int>(json['id']),
      featureId: serializer.fromJson<String>(json['featureId']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      config: serializer.fromJson<String?>(json['config']),
      enabledAt: serializer.fromJson<DateTime?>(json['enabledAt']),
      lastUsedAt: serializer.fromJson<DateTime?>(json['lastUsedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'featureId': serializer.toJson<String>(featureId),
      'enabled': serializer.toJson<bool>(enabled),
      'config': serializer.toJson<String?>(config),
      'enabledAt': serializer.toJson<DateTime?>(enabledAt),
      'lastUsedAt': serializer.toJson<DateTime?>(lastUsedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AdvancedFeatureConfig copyWith({
    int? id,
    String? featureId,
    bool? enabled,
    Value<String?> config = const Value.absent(),
    Value<DateTime?> enabledAt = const Value.absent(),
    Value<DateTime?> lastUsedAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => AdvancedFeatureConfig(
    id: id ?? this.id,
    featureId: featureId ?? this.featureId,
    enabled: enabled ?? this.enabled,
    config: config.present ? config.value : this.config,
    enabledAt: enabledAt.present ? enabledAt.value : this.enabledAt,
    lastUsedAt: lastUsedAt.present ? lastUsedAt.value : this.lastUsedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AdvancedFeatureConfig copyWithCompanion(
    AdvancedFeatureConfigsCompanion data,
  ) {
    return AdvancedFeatureConfig(
      id: data.id.present ? data.id.value : this.id,
      featureId: data.featureId.present ? data.featureId.value : this.featureId,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      config: data.config.present ? data.config.value : this.config,
      enabledAt: data.enabledAt.present ? data.enabledAt.value : this.enabledAt,
      lastUsedAt: data.lastUsedAt.present
          ? data.lastUsedAt.value
          : this.lastUsedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AdvancedFeatureConfig(')
          ..write('id: $id, ')
          ..write('featureId: $featureId, ')
          ..write('enabled: $enabled, ')
          ..write('config: $config, ')
          ..write('enabledAt: $enabledAt, ')
          ..write('lastUsedAt: $lastUsedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    featureId,
    enabled,
    config,
    enabledAt,
    lastUsedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AdvancedFeatureConfig &&
          other.id == this.id &&
          other.featureId == this.featureId &&
          other.enabled == this.enabled &&
          other.config == this.config &&
          other.enabledAt == this.enabledAt &&
          other.lastUsedAt == this.lastUsedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AdvancedFeatureConfigsCompanion
    extends UpdateCompanion<AdvancedFeatureConfig> {
  final Value<int> id;
  final Value<String> featureId;
  final Value<bool> enabled;
  final Value<String?> config;
  final Value<DateTime?> enabledAt;
  final Value<DateTime?> lastUsedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const AdvancedFeatureConfigsCompanion({
    this.id = const Value.absent(),
    this.featureId = const Value.absent(),
    this.enabled = const Value.absent(),
    this.config = const Value.absent(),
    this.enabledAt = const Value.absent(),
    this.lastUsedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  AdvancedFeatureConfigsCompanion.insert({
    this.id = const Value.absent(),
    required String featureId,
    this.enabled = const Value.absent(),
    this.config = const Value.absent(),
    this.enabledAt = const Value.absent(),
    this.lastUsedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : featureId = Value(featureId);
  static Insertable<AdvancedFeatureConfig> custom({
    Expression<int>? id,
    Expression<String>? featureId,
    Expression<bool>? enabled,
    Expression<String>? config,
    Expression<DateTime>? enabledAt,
    Expression<DateTime>? lastUsedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (featureId != null) 'feature_id': featureId,
      if (enabled != null) 'enabled': enabled,
      if (config != null) 'config': config,
      if (enabledAt != null) 'enabled_at': enabledAt,
      if (lastUsedAt != null) 'last_used_at': lastUsedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  AdvancedFeatureConfigsCompanion copyWith({
    Value<int>? id,
    Value<String>? featureId,
    Value<bool>? enabled,
    Value<String?>? config,
    Value<DateTime?>? enabledAt,
    Value<DateTime?>? lastUsedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return AdvancedFeatureConfigsCompanion(
      id: id ?? this.id,
      featureId: featureId ?? this.featureId,
      enabled: enabled ?? this.enabled,
      config: config ?? this.config,
      enabledAt: enabledAt ?? this.enabledAt,
      lastUsedAt: lastUsedAt ?? this.lastUsedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (featureId.present) {
      map['feature_id'] = Variable<String>(featureId.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (config.present) {
      map['config'] = Variable<String>(config.value);
    }
    if (enabledAt.present) {
      map['enabled_at'] = Variable<DateTime>(enabledAt.value);
    }
    if (lastUsedAt.present) {
      map['last_used_at'] = Variable<DateTime>(lastUsedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AdvancedFeatureConfigsCompanion(')
          ..write('id: $id, ')
          ..write('featureId: $featureId, ')
          ..write('enabled: $enabled, ')
          ..write('config: $config, ')
          ..write('enabledAt: $enabledAt, ')
          ..write('lastUsedAt: $lastUsedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $HealthGoalsTable extends HealthGoals
    with TableInfo<$HealthGoalsTable, HealthGoal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthGoalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _goalTypeMeta = const VerificationMeta(
    'goalType',
  );
  @override
  late final GeneratedColumn<String> goalType = GeneratedColumn<String>(
    'goal_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('daily'),
  );
  static const VerificationMeta _targetValueMeta = const VerificationMeta(
    'targetValue',
  );
  @override
  late final GeneratedColumn<double> targetValue = GeneratedColumn<double>(
    'target_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetUnitMeta = const VerificationMeta(
    'targetUnit',
  );
  @override
  late final GeneratedColumn<String> targetUnit = GeneratedColumn<String>(
    'target_unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentValueMeta = const VerificationMeta(
    'currentValue',
  );
  @override
  late final GeneratedColumn<double> currentValue = GeneratedColumn<double>(
    'current_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('medium'),
  );
  static const VerificationMeta _reminderConfigMeta = const VerificationMeta(
    'reminderConfig',
  );
  @override
  late final GeneratedColumn<String> reminderConfig = GeneratedColumn<String>(
    'reminder_config',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _achievementsMeta = const VerificationMeta(
    'achievements',
  );
  @override
  late final GeneratedColumn<String> achievements = GeneratedColumn<String>(
    'achievements',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    category,
    goalType,
    targetValue,
    targetUnit,
    currentValue,
    startDate,
    endDate,
    status,
    priority,
    reminderConfig,
    achievements,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_goals';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthGoal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('goal_type')) {
      context.handle(
        _goalTypeMeta,
        goalType.isAcceptableOrUnknown(data['goal_type']!, _goalTypeMeta),
      );
    }
    if (data.containsKey('target_value')) {
      context.handle(
        _targetValueMeta,
        targetValue.isAcceptableOrUnknown(
          data['target_value']!,
          _targetValueMeta,
        ),
      );
    }
    if (data.containsKey('target_unit')) {
      context.handle(
        _targetUnitMeta,
        targetUnit.isAcceptableOrUnknown(data['target_unit']!, _targetUnitMeta),
      );
    }
    if (data.containsKey('current_value')) {
      context.handle(
        _currentValueMeta,
        currentValue.isAcceptableOrUnknown(
          data['current_value']!,
          _currentValueMeta,
        ),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('reminder_config')) {
      context.handle(
        _reminderConfigMeta,
        reminderConfig.isAcceptableOrUnknown(
          data['reminder_config']!,
          _reminderConfigMeta,
        ),
      );
    }
    if (data.containsKey('achievements')) {
      context.handle(
        _achievementsMeta,
        achievements.isAcceptableOrUnknown(
          data['achievements']!,
          _achievementsMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthGoal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthGoal(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      goalType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal_type'],
      )!,
      targetValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_value'],
      ),
      targetUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_unit'],
      ),
      currentValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}current_value'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priority'],
      )!,
      reminderConfig: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_config'],
      ),
      achievements: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}achievements'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $HealthGoalsTable createAlias(String alias) {
    return $HealthGoalsTable(attachedDatabase, alias);
  }
}

class HealthGoal extends DataClass implements Insertable<HealthGoal> {
  final int id;

  /// Goal title (e.g., "Walk 10,000 steps daily")
  final String title;

  /// Goal description
  final String? description;

  /// Goal category (steps, weight, heart_rate, sleep, etc.)
  final String category;

  /// Goal type: daily, weekly, monthly, one_time, custom
  final String goalType;

  /// Target value (numeric goals)
  final double? targetValue;

  /// Target unit (steps, kg, hours, etc.)
  final String? targetUnit;

  /// Current progress value
  final double currentValue;

  /// Goal start date
  final DateTime startDate;

  /// Goal end date (null for ongoing goals)
  final DateTime? endDate;

  /// Goal status: active, completed, paused, cancelled
  final String status;

  /// Priority level: low, medium, high
  final String priority;

  /// Reminder settings as JSON
  final String? reminderConfig;

  /// Achievement data as JSON (badges, streaks, etc.)
  final String? achievements;
  final DateTime createdAt;
  final DateTime updatedAt;
  const HealthGoal({
    required this.id,
    required this.title,
    this.description,
    required this.category,
    required this.goalType,
    this.targetValue,
    this.targetUnit,
    required this.currentValue,
    required this.startDate,
    this.endDate,
    required this.status,
    required this.priority,
    this.reminderConfig,
    this.achievements,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['category'] = Variable<String>(category);
    map['goal_type'] = Variable<String>(goalType);
    if (!nullToAbsent || targetValue != null) {
      map['target_value'] = Variable<double>(targetValue);
    }
    if (!nullToAbsent || targetUnit != null) {
      map['target_unit'] = Variable<String>(targetUnit);
    }
    map['current_value'] = Variable<double>(currentValue);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['status'] = Variable<String>(status);
    map['priority'] = Variable<String>(priority);
    if (!nullToAbsent || reminderConfig != null) {
      map['reminder_config'] = Variable<String>(reminderConfig);
    }
    if (!nullToAbsent || achievements != null) {
      map['achievements'] = Variable<String>(achievements);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  HealthGoalsCompanion toCompanion(bool nullToAbsent) {
    return HealthGoalsCompanion(
      id: Value(id),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      category: Value(category),
      goalType: Value(goalType),
      targetValue: targetValue == null && nullToAbsent
          ? const Value.absent()
          : Value(targetValue),
      targetUnit: targetUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(targetUnit),
      currentValue: Value(currentValue),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      status: Value(status),
      priority: Value(priority),
      reminderConfig: reminderConfig == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderConfig),
      achievements: achievements == null && nullToAbsent
          ? const Value.absent()
          : Value(achievements),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory HealthGoal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthGoal(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      category: serializer.fromJson<String>(json['category']),
      goalType: serializer.fromJson<String>(json['goalType']),
      targetValue: serializer.fromJson<double?>(json['targetValue']),
      targetUnit: serializer.fromJson<String?>(json['targetUnit']),
      currentValue: serializer.fromJson<double>(json['currentValue']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      status: serializer.fromJson<String>(json['status']),
      priority: serializer.fromJson<String>(json['priority']),
      reminderConfig: serializer.fromJson<String?>(json['reminderConfig']),
      achievements: serializer.fromJson<String?>(json['achievements']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
      'category': serializer.toJson<String>(category),
      'goalType': serializer.toJson<String>(goalType),
      'targetValue': serializer.toJson<double?>(targetValue),
      'targetUnit': serializer.toJson<String?>(targetUnit),
      'currentValue': serializer.toJson<double>(currentValue),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'status': serializer.toJson<String>(status),
      'priority': serializer.toJson<String>(priority),
      'reminderConfig': serializer.toJson<String?>(reminderConfig),
      'achievements': serializer.toJson<String?>(achievements),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  HealthGoal copyWith({
    int? id,
    String? title,
    Value<String?> description = const Value.absent(),
    String? category,
    String? goalType,
    Value<double?> targetValue = const Value.absent(),
    Value<String?> targetUnit = const Value.absent(),
    double? currentValue,
    DateTime? startDate,
    Value<DateTime?> endDate = const Value.absent(),
    String? status,
    String? priority,
    Value<String?> reminderConfig = const Value.absent(),
    Value<String?> achievements = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => HealthGoal(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description.present ? description.value : this.description,
    category: category ?? this.category,
    goalType: goalType ?? this.goalType,
    targetValue: targetValue.present ? targetValue.value : this.targetValue,
    targetUnit: targetUnit.present ? targetUnit.value : this.targetUnit,
    currentValue: currentValue ?? this.currentValue,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    status: status ?? this.status,
    priority: priority ?? this.priority,
    reminderConfig: reminderConfig.present
        ? reminderConfig.value
        : this.reminderConfig,
    achievements: achievements.present ? achievements.value : this.achievements,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  HealthGoal copyWithCompanion(HealthGoalsCompanion data) {
    return HealthGoal(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      category: data.category.present ? data.category.value : this.category,
      goalType: data.goalType.present ? data.goalType.value : this.goalType,
      targetValue: data.targetValue.present
          ? data.targetValue.value
          : this.targetValue,
      targetUnit: data.targetUnit.present
          ? data.targetUnit.value
          : this.targetUnit,
      currentValue: data.currentValue.present
          ? data.currentValue.value
          : this.currentValue,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      status: data.status.present ? data.status.value : this.status,
      priority: data.priority.present ? data.priority.value : this.priority,
      reminderConfig: data.reminderConfig.present
          ? data.reminderConfig.value
          : this.reminderConfig,
      achievements: data.achievements.present
          ? data.achievements.value
          : this.achievements,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthGoal(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('goalType: $goalType, ')
          ..write('targetValue: $targetValue, ')
          ..write('targetUnit: $targetUnit, ')
          ..write('currentValue: $currentValue, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('priority: $priority, ')
          ..write('reminderConfig: $reminderConfig, ')
          ..write('achievements: $achievements, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    description,
    category,
    goalType,
    targetValue,
    targetUnit,
    currentValue,
    startDate,
    endDate,
    status,
    priority,
    reminderConfig,
    achievements,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthGoal &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.category == this.category &&
          other.goalType == this.goalType &&
          other.targetValue == this.targetValue &&
          other.targetUnit == this.targetUnit &&
          other.currentValue == this.currentValue &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.status == this.status &&
          other.priority == this.priority &&
          other.reminderConfig == this.reminderConfig &&
          other.achievements == this.achievements &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class HealthGoalsCompanion extends UpdateCompanion<HealthGoal> {
  final Value<int> id;
  final Value<String> title;
  final Value<String?> description;
  final Value<String> category;
  final Value<String> goalType;
  final Value<double?> targetValue;
  final Value<String?> targetUnit;
  final Value<double> currentValue;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<String> status;
  final Value<String> priority;
  final Value<String?> reminderConfig;
  final Value<String?> achievements;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const HealthGoalsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.category = const Value.absent(),
    this.goalType = const Value.absent(),
    this.targetValue = const Value.absent(),
    this.targetUnit = const Value.absent(),
    this.currentValue = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.priority = const Value.absent(),
    this.reminderConfig = const Value.absent(),
    this.achievements = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  HealthGoalsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    required String category,
    this.goalType = const Value.absent(),
    this.targetValue = const Value.absent(),
    this.targetUnit = const Value.absent(),
    this.currentValue = const Value.absent(),
    required DateTime startDate,
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.priority = const Value.absent(),
    this.reminderConfig = const Value.absent(),
    this.achievements = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : title = Value(title),
       category = Value(category),
       startDate = Value(startDate);
  static Insertable<HealthGoal> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? category,
    Expression<String>? goalType,
    Expression<double>? targetValue,
    Expression<String>? targetUnit,
    Expression<double>? currentValue,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? status,
    Expression<String>? priority,
    Expression<String>? reminderConfig,
    Expression<String>? achievements,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (category != null) 'category': category,
      if (goalType != null) 'goal_type': goalType,
      if (targetValue != null) 'target_value': targetValue,
      if (targetUnit != null) 'target_unit': targetUnit,
      if (currentValue != null) 'current_value': currentValue,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (status != null) 'status': status,
      if (priority != null) 'priority': priority,
      if (reminderConfig != null) 'reminder_config': reminderConfig,
      if (achievements != null) 'achievements': achievements,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  HealthGoalsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String?>? description,
    Value<String>? category,
    Value<String>? goalType,
    Value<double?>? targetValue,
    Value<String?>? targetUnit,
    Value<double>? currentValue,
    Value<DateTime>? startDate,
    Value<DateTime?>? endDate,
    Value<String>? status,
    Value<String>? priority,
    Value<String?>? reminderConfig,
    Value<String?>? achievements,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return HealthGoalsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      goalType: goalType ?? this.goalType,
      targetValue: targetValue ?? this.targetValue,
      targetUnit: targetUnit ?? this.targetUnit,
      currentValue: currentValue ?? this.currentValue,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      reminderConfig: reminderConfig ?? this.reminderConfig,
      achievements: achievements ?? this.achievements,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (goalType.present) {
      map['goal_type'] = Variable<String>(goalType.value);
    }
    if (targetValue.present) {
      map['target_value'] = Variable<double>(targetValue.value);
    }
    if (targetUnit.present) {
      map['target_unit'] = Variable<String>(targetUnit.value);
    }
    if (currentValue.present) {
      map['current_value'] = Variable<double>(currentValue.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (reminderConfig.present) {
      map['reminder_config'] = Variable<String>(reminderConfig.value);
    }
    if (achievements.present) {
      map['achievements'] = Variable<String>(achievements.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthGoalsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('goalType: $goalType, ')
          ..write('targetValue: $targetValue, ')
          ..write('targetUnit: $targetUnit, ')
          ..write('currentValue: $currentValue, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('priority: $priority, ')
          ..write('reminderConfig: $reminderConfig, ')
          ..write('achievements: $achievements, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $GoalProgressEntriesTable extends GoalProgressEntries
    with TableInfo<$GoalProgressEntriesTable, GoalProgress> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalProgressEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _goalIdMeta = const VerificationMeta('goalId');
  @override
  late final GeneratedColumn<int> goalId = GeneratedColumn<int>(
    'goal_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES health_goals (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ymdMeta = const VerificationMeta('ymd');
  @override
  late final GeneratedColumn<int> ymd = GeneratedColumn<int>(
    'ymd',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _achievedMeta = const VerificationMeta(
    'achieved',
  );
  @override
  late final GeneratedColumn<bool> achieved = GeneratedColumn<bool>(
    'achieved',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("achieved" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('manual'),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    goalId,
    ymd,
    value,
    achieved,
    notes,
    source,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'goal_progress_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<GoalProgress> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('goal_id')) {
      context.handle(
        _goalIdMeta,
        goalId.isAcceptableOrUnknown(data['goal_id']!, _goalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_goalIdMeta);
    }
    if (data.containsKey('ymd')) {
      context.handle(
        _ymdMeta,
        ymd.isAcceptableOrUnknown(data['ymd']!, _ymdMeta),
      );
    } else if (isInserting) {
      context.missing(_ymdMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('achieved')) {
      context.handle(
        _achievedMeta,
        achieved.isAcceptableOrUnknown(data['achieved']!, _achievedMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {goalId, ymd};
  @override
  GoalProgress map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GoalProgress(
      goalId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}goal_id'],
      )!,
      ymd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ymd'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      )!,
      achieved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}achieved'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $GoalProgressEntriesTable createAlias(String alias) {
    return $GoalProgressEntriesTable(attachedDatabase, alias);
  }
}

class GoalProgress extends DataClass implements Insertable<GoalProgress> {
  /// Reference to the goal
  final int goalId;

  /// Date of progress entry (YYYYMMDD format)
  final int ymd;

  /// Progress value for this date
  final double value;

  /// Whether the goal was achieved on this date
  final bool achieved;

  /// Notes for this progress entry
  final String? notes;

  /// Data source (manual, healthkit, calculated, etc.)
  final String source;
  final DateTime createdAt;
  const GoalProgress({
    required this.goalId,
    required this.ymd,
    required this.value,
    required this.achieved,
    this.notes,
    required this.source,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['goal_id'] = Variable<int>(goalId);
    map['ymd'] = Variable<int>(ymd);
    map['value'] = Variable<double>(value);
    map['achieved'] = Variable<bool>(achieved);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['source'] = Variable<String>(source);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  GoalProgressEntriesCompanion toCompanion(bool nullToAbsent) {
    return GoalProgressEntriesCompanion(
      goalId: Value(goalId),
      ymd: Value(ymd),
      value: Value(value),
      achieved: Value(achieved),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      source: Value(source),
      createdAt: Value(createdAt),
    );
  }

  factory GoalProgress.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GoalProgress(
      goalId: serializer.fromJson<int>(json['goalId']),
      ymd: serializer.fromJson<int>(json['ymd']),
      value: serializer.fromJson<double>(json['value']),
      achieved: serializer.fromJson<bool>(json['achieved']),
      notes: serializer.fromJson<String?>(json['notes']),
      source: serializer.fromJson<String>(json['source']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'goalId': serializer.toJson<int>(goalId),
      'ymd': serializer.toJson<int>(ymd),
      'value': serializer.toJson<double>(value),
      'achieved': serializer.toJson<bool>(achieved),
      'notes': serializer.toJson<String?>(notes),
      'source': serializer.toJson<String>(source),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  GoalProgress copyWith({
    int? goalId,
    int? ymd,
    double? value,
    bool? achieved,
    Value<String?> notes = const Value.absent(),
    String? source,
    DateTime? createdAt,
  }) => GoalProgress(
    goalId: goalId ?? this.goalId,
    ymd: ymd ?? this.ymd,
    value: value ?? this.value,
    achieved: achieved ?? this.achieved,
    notes: notes.present ? notes.value : this.notes,
    source: source ?? this.source,
    createdAt: createdAt ?? this.createdAt,
  );
  GoalProgress copyWithCompanion(GoalProgressEntriesCompanion data) {
    return GoalProgress(
      goalId: data.goalId.present ? data.goalId.value : this.goalId,
      ymd: data.ymd.present ? data.ymd.value : this.ymd,
      value: data.value.present ? data.value.value : this.value,
      achieved: data.achieved.present ? data.achieved.value : this.achieved,
      notes: data.notes.present ? data.notes.value : this.notes,
      source: data.source.present ? data.source.value : this.source,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GoalProgress(')
          ..write('goalId: $goalId, ')
          ..write('ymd: $ymd, ')
          ..write('value: $value, ')
          ..write('achieved: $achieved, ')
          ..write('notes: $notes, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(goalId, ymd, value, achieved, notes, source, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GoalProgress &&
          other.goalId == this.goalId &&
          other.ymd == this.ymd &&
          other.value == this.value &&
          other.achieved == this.achieved &&
          other.notes == this.notes &&
          other.source == this.source &&
          other.createdAt == this.createdAt);
}

class GoalProgressEntriesCompanion extends UpdateCompanion<GoalProgress> {
  final Value<int> goalId;
  final Value<int> ymd;
  final Value<double> value;
  final Value<bool> achieved;
  final Value<String?> notes;
  final Value<String> source;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const GoalProgressEntriesCompanion({
    this.goalId = const Value.absent(),
    this.ymd = const Value.absent(),
    this.value = const Value.absent(),
    this.achieved = const Value.absent(),
    this.notes = const Value.absent(),
    this.source = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GoalProgressEntriesCompanion.insert({
    required int goalId,
    required int ymd,
    required double value,
    this.achieved = const Value.absent(),
    this.notes = const Value.absent(),
    this.source = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : goalId = Value(goalId),
       ymd = Value(ymd),
       value = Value(value);
  static Insertable<GoalProgress> custom({
    Expression<int>? goalId,
    Expression<int>? ymd,
    Expression<double>? value,
    Expression<bool>? achieved,
    Expression<String>? notes,
    Expression<String>? source,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (goalId != null) 'goal_id': goalId,
      if (ymd != null) 'ymd': ymd,
      if (value != null) 'value': value,
      if (achieved != null) 'achieved': achieved,
      if (notes != null) 'notes': notes,
      if (source != null) 'source': source,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GoalProgressEntriesCompanion copyWith({
    Value<int>? goalId,
    Value<int>? ymd,
    Value<double>? value,
    Value<bool>? achieved,
    Value<String?>? notes,
    Value<String>? source,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return GoalProgressEntriesCompanion(
      goalId: goalId ?? this.goalId,
      ymd: ymd ?? this.ymd,
      value: value ?? this.value,
      achieved: achieved ?? this.achieved,
      notes: notes ?? this.notes,
      source: source ?? this.source,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (goalId.present) {
      map['goal_id'] = Variable<int>(goalId.value);
    }
    if (ymd.present) {
      map['ymd'] = Variable<int>(ymd.value);
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (achieved.present) {
      map['achieved'] = Variable<bool>(achieved.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalProgressEntriesCompanion(')
          ..write('goalId: $goalId, ')
          ..write('ymd: $ymd, ')
          ..write('value: $value, ')
          ..write('achieved: $achieved, ')
          ..write('notes: $notes, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DataCollectionPromptsTable extends DataCollectionPrompts
    with TableInfo<$DataCollectionPromptsTable, DataCollectionPrompt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DataCollectionPromptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
    'frequency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('smart'),
  );
  static const VerificationMeta _preferredTimesMeta = const VerificationMeta(
    'preferredTimes',
  );
  @override
  late final GeneratedColumn<String> preferredTimes = GeneratedColumn<String>(
    'preferred_times',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastPromptedAtMeta = const VerificationMeta(
    'lastPromptedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastPromptedAt =
      GeneratedColumn<DateTime>(
        'last_prompted_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lastDataEntryAtMeta = const VerificationMeta(
    'lastDataEntryAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastDataEntryAt =
      GeneratedColumn<DateTime>(
        'last_data_entry_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _dismissCountMeta = const VerificationMeta(
    'dismissCount',
  );
  @override
  late final GeneratedColumn<int> dismissCount = GeneratedColumn<int>(
    'dismiss_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _promptTemplatesMeta = const VerificationMeta(
    'promptTemplates',
  );
  @override
  late final GeneratedColumn<String> promptTemplates = GeneratedColumn<String>(
    'prompt_templates',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    category,
    enabled,
    frequency,
    preferredTimes,
    lastPromptedAt,
    lastDataEntryAt,
    dismissCount,
    promptTemplates,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'data_collection_prompts';
  @override
  VerificationContext validateIntegrity(
    Insertable<DataCollectionPrompt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    }
    if (data.containsKey('preferred_times')) {
      context.handle(
        _preferredTimesMeta,
        preferredTimes.isAcceptableOrUnknown(
          data['preferred_times']!,
          _preferredTimesMeta,
        ),
      );
    }
    if (data.containsKey('last_prompted_at')) {
      context.handle(
        _lastPromptedAtMeta,
        lastPromptedAt.isAcceptableOrUnknown(
          data['last_prompted_at']!,
          _lastPromptedAtMeta,
        ),
      );
    }
    if (data.containsKey('last_data_entry_at')) {
      context.handle(
        _lastDataEntryAtMeta,
        lastDataEntryAt.isAcceptableOrUnknown(
          data['last_data_entry_at']!,
          _lastDataEntryAtMeta,
        ),
      );
    }
    if (data.containsKey('dismiss_count')) {
      context.handle(
        _dismissCountMeta,
        dismissCount.isAcceptableOrUnknown(
          data['dismiss_count']!,
          _dismissCountMeta,
        ),
      );
    }
    if (data.containsKey('prompt_templates')) {
      context.handle(
        _promptTemplatesMeta,
        promptTemplates.isAcceptableOrUnknown(
          data['prompt_templates']!,
          _promptTemplatesMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DataCollectionPrompt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DataCollectionPrompt(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency'],
      )!,
      preferredTimes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_times'],
      ),
      lastPromptedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_prompted_at'],
      ),
      lastDataEntryAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_data_entry_at'],
      ),
      dismissCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dismiss_count'],
      )!,
      promptTemplates: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt_templates'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DataCollectionPromptsTable createAlias(String alias) {
    return $DataCollectionPromptsTable(attachedDatabase, alias);
  }
}

class DataCollectionPrompt extends DataClass
    implements Insertable<DataCollectionPrompt> {
  final int id;

  /// Health data category (weight, blood_pressure, mood, etc.)
  final String category;

  /// Whether prompts are enabled for this category
  final bool enabled;

  /// Prompt frequency: daily, weekly, bi_weekly, monthly, smart
  final String frequency;

  /// Preferred time of day for prompts (JSON array of hours)
  final String? preferredTimes;

  /// Last time user was prompted for this category
  final DateTime? lastPromptedAt;

  /// Last time user entered data for this category
  final DateTime? lastDataEntryAt;

  /// Number of times user dismissed prompts
  final int dismissCount;

  /// AI-generated prompt templates as JSON
  final String? promptTemplates;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DataCollectionPrompt({
    required this.id,
    required this.category,
    required this.enabled,
    required this.frequency,
    this.preferredTimes,
    this.lastPromptedAt,
    this.lastDataEntryAt,
    required this.dismissCount,
    this.promptTemplates,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['category'] = Variable<String>(category);
    map['enabled'] = Variable<bool>(enabled);
    map['frequency'] = Variable<String>(frequency);
    if (!nullToAbsent || preferredTimes != null) {
      map['preferred_times'] = Variable<String>(preferredTimes);
    }
    if (!nullToAbsent || lastPromptedAt != null) {
      map['last_prompted_at'] = Variable<DateTime>(lastPromptedAt);
    }
    if (!nullToAbsent || lastDataEntryAt != null) {
      map['last_data_entry_at'] = Variable<DateTime>(lastDataEntryAt);
    }
    map['dismiss_count'] = Variable<int>(dismissCount);
    if (!nullToAbsent || promptTemplates != null) {
      map['prompt_templates'] = Variable<String>(promptTemplates);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DataCollectionPromptsCompanion toCompanion(bool nullToAbsent) {
    return DataCollectionPromptsCompanion(
      id: Value(id),
      category: Value(category),
      enabled: Value(enabled),
      frequency: Value(frequency),
      preferredTimes: preferredTimes == null && nullToAbsent
          ? const Value.absent()
          : Value(preferredTimes),
      lastPromptedAt: lastPromptedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPromptedAt),
      lastDataEntryAt: lastDataEntryAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastDataEntryAt),
      dismissCount: Value(dismissCount),
      promptTemplates: promptTemplates == null && nullToAbsent
          ? const Value.absent()
          : Value(promptTemplates),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DataCollectionPrompt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DataCollectionPrompt(
      id: serializer.fromJson<int>(json['id']),
      category: serializer.fromJson<String>(json['category']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      frequency: serializer.fromJson<String>(json['frequency']),
      preferredTimes: serializer.fromJson<String?>(json['preferredTimes']),
      lastPromptedAt: serializer.fromJson<DateTime?>(json['lastPromptedAt']),
      lastDataEntryAt: serializer.fromJson<DateTime?>(json['lastDataEntryAt']),
      dismissCount: serializer.fromJson<int>(json['dismissCount']),
      promptTemplates: serializer.fromJson<String?>(json['promptTemplates']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'category': serializer.toJson<String>(category),
      'enabled': serializer.toJson<bool>(enabled),
      'frequency': serializer.toJson<String>(frequency),
      'preferredTimes': serializer.toJson<String?>(preferredTimes),
      'lastPromptedAt': serializer.toJson<DateTime?>(lastPromptedAt),
      'lastDataEntryAt': serializer.toJson<DateTime?>(lastDataEntryAt),
      'dismissCount': serializer.toJson<int>(dismissCount),
      'promptTemplates': serializer.toJson<String?>(promptTemplates),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DataCollectionPrompt copyWith({
    int? id,
    String? category,
    bool? enabled,
    String? frequency,
    Value<String?> preferredTimes = const Value.absent(),
    Value<DateTime?> lastPromptedAt = const Value.absent(),
    Value<DateTime?> lastDataEntryAt = const Value.absent(),
    int? dismissCount,
    Value<String?> promptTemplates = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DataCollectionPrompt(
    id: id ?? this.id,
    category: category ?? this.category,
    enabled: enabled ?? this.enabled,
    frequency: frequency ?? this.frequency,
    preferredTimes: preferredTimes.present
        ? preferredTimes.value
        : this.preferredTimes,
    lastPromptedAt: lastPromptedAt.present
        ? lastPromptedAt.value
        : this.lastPromptedAt,
    lastDataEntryAt: lastDataEntryAt.present
        ? lastDataEntryAt.value
        : this.lastDataEntryAt,
    dismissCount: dismissCount ?? this.dismissCount,
    promptTemplates: promptTemplates.present
        ? promptTemplates.value
        : this.promptTemplates,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DataCollectionPrompt copyWithCompanion(DataCollectionPromptsCompanion data) {
    return DataCollectionPrompt(
      id: data.id.present ? data.id.value : this.id,
      category: data.category.present ? data.category.value : this.category,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      preferredTimes: data.preferredTimes.present
          ? data.preferredTimes.value
          : this.preferredTimes,
      lastPromptedAt: data.lastPromptedAt.present
          ? data.lastPromptedAt.value
          : this.lastPromptedAt,
      lastDataEntryAt: data.lastDataEntryAt.present
          ? data.lastDataEntryAt.value
          : this.lastDataEntryAt,
      dismissCount: data.dismissCount.present
          ? data.dismissCount.value
          : this.dismissCount,
      promptTemplates: data.promptTemplates.present
          ? data.promptTemplates.value
          : this.promptTemplates,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DataCollectionPrompt(')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('enabled: $enabled, ')
          ..write('frequency: $frequency, ')
          ..write('preferredTimes: $preferredTimes, ')
          ..write('lastPromptedAt: $lastPromptedAt, ')
          ..write('lastDataEntryAt: $lastDataEntryAt, ')
          ..write('dismissCount: $dismissCount, ')
          ..write('promptTemplates: $promptTemplates, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    category,
    enabled,
    frequency,
    preferredTimes,
    lastPromptedAt,
    lastDataEntryAt,
    dismissCount,
    promptTemplates,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DataCollectionPrompt &&
          other.id == this.id &&
          other.category == this.category &&
          other.enabled == this.enabled &&
          other.frequency == this.frequency &&
          other.preferredTimes == this.preferredTimes &&
          other.lastPromptedAt == this.lastPromptedAt &&
          other.lastDataEntryAt == this.lastDataEntryAt &&
          other.dismissCount == this.dismissCount &&
          other.promptTemplates == this.promptTemplates &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DataCollectionPromptsCompanion
    extends UpdateCompanion<DataCollectionPrompt> {
  final Value<int> id;
  final Value<String> category;
  final Value<bool> enabled;
  final Value<String> frequency;
  final Value<String?> preferredTimes;
  final Value<DateTime?> lastPromptedAt;
  final Value<DateTime?> lastDataEntryAt;
  final Value<int> dismissCount;
  final Value<String?> promptTemplates;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const DataCollectionPromptsCompanion({
    this.id = const Value.absent(),
    this.category = const Value.absent(),
    this.enabled = const Value.absent(),
    this.frequency = const Value.absent(),
    this.preferredTimes = const Value.absent(),
    this.lastPromptedAt = const Value.absent(),
    this.lastDataEntryAt = const Value.absent(),
    this.dismissCount = const Value.absent(),
    this.promptTemplates = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DataCollectionPromptsCompanion.insert({
    this.id = const Value.absent(),
    required String category,
    this.enabled = const Value.absent(),
    this.frequency = const Value.absent(),
    this.preferredTimes = const Value.absent(),
    this.lastPromptedAt = const Value.absent(),
    this.lastDataEntryAt = const Value.absent(),
    this.dismissCount = const Value.absent(),
    this.promptTemplates = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : category = Value(category);
  static Insertable<DataCollectionPrompt> custom({
    Expression<int>? id,
    Expression<String>? category,
    Expression<bool>? enabled,
    Expression<String>? frequency,
    Expression<String>? preferredTimes,
    Expression<DateTime>? lastPromptedAt,
    Expression<DateTime>? lastDataEntryAt,
    Expression<int>? dismissCount,
    Expression<String>? promptTemplates,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (category != null) 'category': category,
      if (enabled != null) 'enabled': enabled,
      if (frequency != null) 'frequency': frequency,
      if (preferredTimes != null) 'preferred_times': preferredTimes,
      if (lastPromptedAt != null) 'last_prompted_at': lastPromptedAt,
      if (lastDataEntryAt != null) 'last_data_entry_at': lastDataEntryAt,
      if (dismissCount != null) 'dismiss_count': dismissCount,
      if (promptTemplates != null) 'prompt_templates': promptTemplates,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DataCollectionPromptsCompanion copyWith({
    Value<int>? id,
    Value<String>? category,
    Value<bool>? enabled,
    Value<String>? frequency,
    Value<String?>? preferredTimes,
    Value<DateTime?>? lastPromptedAt,
    Value<DateTime?>? lastDataEntryAt,
    Value<int>? dismissCount,
    Value<String?>? promptTemplates,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return DataCollectionPromptsCompanion(
      id: id ?? this.id,
      category: category ?? this.category,
      enabled: enabled ?? this.enabled,
      frequency: frequency ?? this.frequency,
      preferredTimes: preferredTimes ?? this.preferredTimes,
      lastPromptedAt: lastPromptedAt ?? this.lastPromptedAt,
      lastDataEntryAt: lastDataEntryAt ?? this.lastDataEntryAt,
      dismissCount: dismissCount ?? this.dismissCount,
      promptTemplates: promptTemplates ?? this.promptTemplates,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (preferredTimes.present) {
      map['preferred_times'] = Variable<String>(preferredTimes.value);
    }
    if (lastPromptedAt.present) {
      map['last_prompted_at'] = Variable<DateTime>(lastPromptedAt.value);
    }
    if (lastDataEntryAt.present) {
      map['last_data_entry_at'] = Variable<DateTime>(lastDataEntryAt.value);
    }
    if (dismissCount.present) {
      map['dismiss_count'] = Variable<int>(dismissCount.value);
    }
    if (promptTemplates.present) {
      map['prompt_templates'] = Variable<String>(promptTemplates.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DataCollectionPromptsCompanion(')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('enabled: $enabled, ')
          ..write('frequency: $frequency, ')
          ..write('preferredTimes: $preferredTimes, ')
          ..write('lastPromptedAt: $lastPromptedAt, ')
          ..write('lastDataEntryAt: $lastDataEntryAt, ')
          ..write('dismissCount: $dismissCount, ')
          ..write('promptTemplates: $promptTemplates, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $PromptResponsesTable extends PromptResponses
    with TableInfo<$PromptResponsesTable, PromptResponse> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PromptResponsesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _promptIdMeta = const VerificationMeta(
    'promptId',
  );
  @override
  late final GeneratedColumn<int> promptId = GeneratedColumn<int>(
    'prompt_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES data_collection_prompts (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _promptedAtMeta = const VerificationMeta(
    'promptedAt',
  );
  @override
  late final GeneratedColumn<DateTime> promptedAt = GeneratedColumn<DateTime>(
    'prompted_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _responseMeta = const VerificationMeta(
    'response',
  );
  @override
  late final GeneratedColumn<String> response = GeneratedColumn<String>(
    'response',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enteredValueMeta = const VerificationMeta(
    'enteredValue',
  );
  @override
  late final GeneratedColumn<double> enteredValue = GeneratedColumn<double>(
    'entered_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _entryMethodMeta = const VerificationMeta(
    'entryMethod',
  );
  @override
  late final GeneratedColumn<String> entryMethod = GeneratedColumn<String>(
    'entry_method',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _responseTimeSecondsMeta =
      const VerificationMeta('responseTimeSeconds');
  @override
  late final GeneratedColumn<int> responseTimeSeconds = GeneratedColumn<int>(
    'response_time_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    promptId,
    promptedAt,
    response,
    enteredValue,
    entryMethod,
    responseTimeSeconds,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prompt_responses';
  @override
  VerificationContext validateIntegrity(
    Insertable<PromptResponse> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('prompt_id')) {
      context.handle(
        _promptIdMeta,
        promptId.isAcceptableOrUnknown(data['prompt_id']!, _promptIdMeta),
      );
    } else if (isInserting) {
      context.missing(_promptIdMeta);
    }
    if (data.containsKey('prompted_at')) {
      context.handle(
        _promptedAtMeta,
        promptedAt.isAcceptableOrUnknown(data['prompted_at']!, _promptedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_promptedAtMeta);
    }
    if (data.containsKey('response')) {
      context.handle(
        _responseMeta,
        response.isAcceptableOrUnknown(data['response']!, _responseMeta),
      );
    } else if (isInserting) {
      context.missing(_responseMeta);
    }
    if (data.containsKey('entered_value')) {
      context.handle(
        _enteredValueMeta,
        enteredValue.isAcceptableOrUnknown(
          data['entered_value']!,
          _enteredValueMeta,
        ),
      );
    }
    if (data.containsKey('entry_method')) {
      context.handle(
        _entryMethodMeta,
        entryMethod.isAcceptableOrUnknown(
          data['entry_method']!,
          _entryMethodMeta,
        ),
      );
    }
    if (data.containsKey('response_time_seconds')) {
      context.handle(
        _responseTimeSecondsMeta,
        responseTimeSeconds.isAcceptableOrUnknown(
          data['response_time_seconds']!,
          _responseTimeSecondsMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PromptResponse map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PromptResponse(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      promptId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prompt_id'],
      )!,
      promptedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}prompted_at'],
      )!,
      response: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}response'],
      )!,
      enteredValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}entered_value'],
      ),
      entryMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_method'],
      ),
      responseTimeSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}response_time_seconds'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PromptResponsesTable createAlias(String alias) {
    return $PromptResponsesTable(attachedDatabase, alias);
  }
}

class PromptResponse extends DataClass implements Insertable<PromptResponse> {
  final int id;

  /// Reference to the prompt configuration
  final int promptId;

  /// When the prompt was shown
  final DateTime promptedAt;

  /// User response: completed, dismissed, snoozed
  final String response;

  /// If completed, the entered value
  final double? enteredValue;

  /// Entry method: manual, voice, ai_assisted
  final String? entryMethod;

  /// Time taken to respond (seconds)
  final int? responseTimeSeconds;
  final DateTime createdAt;
  const PromptResponse({
    required this.id,
    required this.promptId,
    required this.promptedAt,
    required this.response,
    this.enteredValue,
    this.entryMethod,
    this.responseTimeSeconds,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['prompt_id'] = Variable<int>(promptId);
    map['prompted_at'] = Variable<DateTime>(promptedAt);
    map['response'] = Variable<String>(response);
    if (!nullToAbsent || enteredValue != null) {
      map['entered_value'] = Variable<double>(enteredValue);
    }
    if (!nullToAbsent || entryMethod != null) {
      map['entry_method'] = Variable<String>(entryMethod);
    }
    if (!nullToAbsent || responseTimeSeconds != null) {
      map['response_time_seconds'] = Variable<int>(responseTimeSeconds);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PromptResponsesCompanion toCompanion(bool nullToAbsent) {
    return PromptResponsesCompanion(
      id: Value(id),
      promptId: Value(promptId),
      promptedAt: Value(promptedAt),
      response: Value(response),
      enteredValue: enteredValue == null && nullToAbsent
          ? const Value.absent()
          : Value(enteredValue),
      entryMethod: entryMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(entryMethod),
      responseTimeSeconds: responseTimeSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(responseTimeSeconds),
      createdAt: Value(createdAt),
    );
  }

  factory PromptResponse.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PromptResponse(
      id: serializer.fromJson<int>(json['id']),
      promptId: serializer.fromJson<int>(json['promptId']),
      promptedAt: serializer.fromJson<DateTime>(json['promptedAt']),
      response: serializer.fromJson<String>(json['response']),
      enteredValue: serializer.fromJson<double?>(json['enteredValue']),
      entryMethod: serializer.fromJson<String?>(json['entryMethod']),
      responseTimeSeconds: serializer.fromJson<int?>(
        json['responseTimeSeconds'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'promptId': serializer.toJson<int>(promptId),
      'promptedAt': serializer.toJson<DateTime>(promptedAt),
      'response': serializer.toJson<String>(response),
      'enteredValue': serializer.toJson<double?>(enteredValue),
      'entryMethod': serializer.toJson<String?>(entryMethod),
      'responseTimeSeconds': serializer.toJson<int?>(responseTimeSeconds),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PromptResponse copyWith({
    int? id,
    int? promptId,
    DateTime? promptedAt,
    String? response,
    Value<double?> enteredValue = const Value.absent(),
    Value<String?> entryMethod = const Value.absent(),
    Value<int?> responseTimeSeconds = const Value.absent(),
    DateTime? createdAt,
  }) => PromptResponse(
    id: id ?? this.id,
    promptId: promptId ?? this.promptId,
    promptedAt: promptedAt ?? this.promptedAt,
    response: response ?? this.response,
    enteredValue: enteredValue.present ? enteredValue.value : this.enteredValue,
    entryMethod: entryMethod.present ? entryMethod.value : this.entryMethod,
    responseTimeSeconds: responseTimeSeconds.present
        ? responseTimeSeconds.value
        : this.responseTimeSeconds,
    createdAt: createdAt ?? this.createdAt,
  );
  PromptResponse copyWithCompanion(PromptResponsesCompanion data) {
    return PromptResponse(
      id: data.id.present ? data.id.value : this.id,
      promptId: data.promptId.present ? data.promptId.value : this.promptId,
      promptedAt: data.promptedAt.present
          ? data.promptedAt.value
          : this.promptedAt,
      response: data.response.present ? data.response.value : this.response,
      enteredValue: data.enteredValue.present
          ? data.enteredValue.value
          : this.enteredValue,
      entryMethod: data.entryMethod.present
          ? data.entryMethod.value
          : this.entryMethod,
      responseTimeSeconds: data.responseTimeSeconds.present
          ? data.responseTimeSeconds.value
          : this.responseTimeSeconds,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PromptResponse(')
          ..write('id: $id, ')
          ..write('promptId: $promptId, ')
          ..write('promptedAt: $promptedAt, ')
          ..write('response: $response, ')
          ..write('enteredValue: $enteredValue, ')
          ..write('entryMethod: $entryMethod, ')
          ..write('responseTimeSeconds: $responseTimeSeconds, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    promptId,
    promptedAt,
    response,
    enteredValue,
    entryMethod,
    responseTimeSeconds,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PromptResponse &&
          other.id == this.id &&
          other.promptId == this.promptId &&
          other.promptedAt == this.promptedAt &&
          other.response == this.response &&
          other.enteredValue == this.enteredValue &&
          other.entryMethod == this.entryMethod &&
          other.responseTimeSeconds == this.responseTimeSeconds &&
          other.createdAt == this.createdAt);
}

class PromptResponsesCompanion extends UpdateCompanion<PromptResponse> {
  final Value<int> id;
  final Value<int> promptId;
  final Value<DateTime> promptedAt;
  final Value<String> response;
  final Value<double?> enteredValue;
  final Value<String?> entryMethod;
  final Value<int?> responseTimeSeconds;
  final Value<DateTime> createdAt;
  const PromptResponsesCompanion({
    this.id = const Value.absent(),
    this.promptId = const Value.absent(),
    this.promptedAt = const Value.absent(),
    this.response = const Value.absent(),
    this.enteredValue = const Value.absent(),
    this.entryMethod = const Value.absent(),
    this.responseTimeSeconds = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  PromptResponsesCompanion.insert({
    this.id = const Value.absent(),
    required int promptId,
    required DateTime promptedAt,
    required String response,
    this.enteredValue = const Value.absent(),
    this.entryMethod = const Value.absent(),
    this.responseTimeSeconds = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : promptId = Value(promptId),
       promptedAt = Value(promptedAt),
       response = Value(response);
  static Insertable<PromptResponse> custom({
    Expression<int>? id,
    Expression<int>? promptId,
    Expression<DateTime>? promptedAt,
    Expression<String>? response,
    Expression<double>? enteredValue,
    Expression<String>? entryMethod,
    Expression<int>? responseTimeSeconds,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (promptId != null) 'prompt_id': promptId,
      if (promptedAt != null) 'prompted_at': promptedAt,
      if (response != null) 'response': response,
      if (enteredValue != null) 'entered_value': enteredValue,
      if (entryMethod != null) 'entry_method': entryMethod,
      if (responseTimeSeconds != null)
        'response_time_seconds': responseTimeSeconds,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  PromptResponsesCompanion copyWith({
    Value<int>? id,
    Value<int>? promptId,
    Value<DateTime>? promptedAt,
    Value<String>? response,
    Value<double?>? enteredValue,
    Value<String?>? entryMethod,
    Value<int?>? responseTimeSeconds,
    Value<DateTime>? createdAt,
  }) {
    return PromptResponsesCompanion(
      id: id ?? this.id,
      promptId: promptId ?? this.promptId,
      promptedAt: promptedAt ?? this.promptedAt,
      response: response ?? this.response,
      enteredValue: enteredValue ?? this.enteredValue,
      entryMethod: entryMethod ?? this.entryMethod,
      responseTimeSeconds: responseTimeSeconds ?? this.responseTimeSeconds,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (promptId.present) {
      map['prompt_id'] = Variable<int>(promptId.value);
    }
    if (promptedAt.present) {
      map['prompted_at'] = Variable<DateTime>(promptedAt.value);
    }
    if (response.present) {
      map['response'] = Variable<String>(response.value);
    }
    if (enteredValue.present) {
      map['entered_value'] = Variable<double>(enteredValue.value);
    }
    if (entryMethod.present) {
      map['entry_method'] = Variable<String>(entryMethod.value);
    }
    if (responseTimeSeconds.present) {
      map['response_time_seconds'] = Variable<int>(responseTimeSeconds.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PromptResponsesCompanion(')
          ..write('id: $id, ')
          ..write('promptId: $promptId, ')
          ..write('promptedAt: $promptedAt, ')
          ..write('response: $response, ')
          ..write('enteredValue: $enteredValue, ')
          ..write('entryMethod: $entryMethod, ')
          ..write('responseTimeSeconds: $responseTimeSeconds, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SupplementsTable supplements = $SupplementsTable(this);
  late final $ExperimentsTable experiments = $ExperimentsTable(this);
  late final $ExperimentLogsTable experimentLogs = $ExperimentLogsTable(this);
  late final $ExperimentCorrelationsTable experimentCorrelations =
      $ExperimentCorrelationsTable(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $HealthSyncsTable healthSyncs = $HealthSyncsTable(this);
  late final $DailyStepsTable dailySteps = $DailyStepsTable(this);
  late final $ActiveEnergyDailyTable activeEnergyDaily =
      $ActiveEnergyDailyTable(this);
  late final $DistanceDailyTable distanceDaily = $DistanceDailyTable(this);
  late final $HrSamplesTable hrSamples = $HrSamplesTable(this);
  late final $SleepSessionsTable sleepSessions = $SleepSessionsTable(this);
  late final $BodyMetricsTable bodyMetrics = $BodyMetricsTable(this);
  late final $BloodPressureTable bloodPressure = $BloodPressureTable(this);
  late final $BloodGlucoseTable bloodGlucose = $BloodGlucoseTable(this);
  late final $RespiratoryMetricsTable respiratoryMetrics =
      $RespiratoryMetricsTable(this);
  late final $BodyTemperatureTable bodyTemperature = $BodyTemperatureTable(
    this,
  );
  late final $HrvMetricsTable hrvMetrics = $HrvMetricsTable(this);
  late final $FitnessMetricsTable fitnessMetrics = $FitnessMetricsTable(this);
  late final $NutritionMetricsTable nutritionMetrics = $NutritionMetricsTable(
    this,
  );
  late final $MindfulnessMetricsTable mindfulnessMetrics =
      $MindfulnessMetricsTable(this);
  late final $WorkoutSessionsTable workoutSessions = $WorkoutSessionsTable(
    this,
  );
  late final $HealthReportsTable healthReports = $HealthReportsTable(this);
  late final $AdvancedFeatureConfigsTable advancedFeatureConfigs =
      $AdvancedFeatureConfigsTable(this);
  late final $HealthGoalsTable healthGoals = $HealthGoalsTable(this);
  late final $GoalProgressEntriesTable goalProgressEntries =
      $GoalProgressEntriesTable(this);
  late final $DataCollectionPromptsTable dataCollectionPrompts =
      $DataCollectionPromptsTable(this);
  late final $PromptResponsesTable promptResponses = $PromptResponsesTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    supplements,
    experiments,
    experimentLogs,
    experimentCorrelations,
    userProfiles,
    healthSyncs,
    dailySteps,
    activeEnergyDaily,
    distanceDaily,
    hrSamples,
    sleepSessions,
    bodyMetrics,
    bloodPressure,
    bloodGlucose,
    respiratoryMetrics,
    bodyTemperature,
    hrvMetrics,
    fitnessMetrics,
    nutritionMetrics,
    mindfulnessMetrics,
    workoutSessions,
    healthReports,
    advancedFeatureConfigs,
    healthGoals,
    goalProgressEntries,
    dataCollectionPrompts,
    promptResponses,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'experiments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('experiment_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'experiments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('experiment_correlations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'health_goals',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('goal_progress_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'data_collection_prompts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('prompt_responses', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$SupplementsTableCreateCompanionBuilder =
    SupplementsCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> form,
      Value<String?> notes,
    });
typedef $$SupplementsTableUpdateCompanionBuilder =
    SupplementsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> form,
      Value<String?> notes,
    });

class $$SupplementsTableFilterComposer
    extends Composer<_$AppDatabase, $SupplementsTable> {
  $$SupplementsTableFilterComposer({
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

  ColumnFilters<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SupplementsTableOrderingComposer
    extends Composer<_$AppDatabase, $SupplementsTable> {
  $$SupplementsTableOrderingComposer({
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

  ColumnOrderings<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SupplementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SupplementsTable> {
  $$SupplementsTableAnnotationComposer({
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

  GeneratedColumn<String> get form =>
      $composableBuilder(column: $table.form, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$SupplementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SupplementsTable,
          Supplement,
          $$SupplementsTableFilterComposer,
          $$SupplementsTableOrderingComposer,
          $$SupplementsTableAnnotationComposer,
          $$SupplementsTableCreateCompanionBuilder,
          $$SupplementsTableUpdateCompanionBuilder,
          (
            Supplement,
            BaseReferences<_$AppDatabase, $SupplementsTable, Supplement>,
          ),
          Supplement,
          PrefetchHooks Function()
        > {
  $$SupplementsTableTableManager(_$AppDatabase db, $SupplementsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SupplementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SupplementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SupplementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> form = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => SupplementsCompanion(
                id: id,
                name: name,
                form: form,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> form = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => SupplementsCompanion.insert(
                id: id,
                name: name,
                form: form,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SupplementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SupplementsTable,
      Supplement,
      $$SupplementsTableFilterComposer,
      $$SupplementsTableOrderingComposer,
      $$SupplementsTableAnnotationComposer,
      $$SupplementsTableCreateCompanionBuilder,
      $$SupplementsTableUpdateCompanionBuilder,
      (
        Supplement,
        BaseReferences<_$AppDatabase, $SupplementsTable, Supplement>,
      ),
      Supplement,
      PrefetchHooks Function()
    >;
typedef $$ExperimentsTableCreateCompanionBuilder =
    ExperimentsCompanion Function({
      Value<int> id,
      required String title,
      required String description,
      required String category,
      required DateTime startDate,
      Value<DateTime?> endDate,
      Value<String> status,
      Value<String?> parameters,
      Value<String?> trackedMetrics,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$ExperimentsTableUpdateCompanionBuilder =
    ExperimentsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> description,
      Value<String> category,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<String> status,
      Value<String?> parameters,
      Value<String?> trackedMetrics,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ExperimentsTableReferences
    extends BaseReferences<_$AppDatabase, $ExperimentsTable, Experiment> {
  $$ExperimentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ExperimentLogsTable, List<ExperimentLog>>
  _experimentLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.experimentLogs,
    aliasName: $_aliasNameGenerator(
      db.experiments.id,
      db.experimentLogs.experimentId,
    ),
  );

  $$ExperimentLogsTableProcessedTableManager get experimentLogsRefs {
    final manager = $$ExperimentLogsTableTableManager(
      $_db,
      $_db.experimentLogs,
    ).filter((f) => f.experimentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_experimentLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ExperimentCorrelationsTable,
    List<ExperimentCorrelation>
  >
  _experimentCorrelationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.experimentCorrelations,
        aliasName: $_aliasNameGenerator(
          db.experiments.id,
          db.experimentCorrelations.experimentId,
        ),
      );

  $$ExperimentCorrelationsTableProcessedTableManager
  get experimentCorrelationsRefs {
    final manager = $$ExperimentCorrelationsTableTableManager(
      $_db,
      $_db.experimentCorrelations,
    ).filter((f) => f.experimentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _experimentCorrelationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExperimentsTableFilterComposer
    extends Composer<_$AppDatabase, $ExperimentsTable> {
  $$ExperimentsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parameters => $composableBuilder(
    column: $table.parameters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trackedMetrics => $composableBuilder(
    column: $table.trackedMetrics,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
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

  Expression<bool> experimentLogsRefs(
    Expression<bool> Function($$ExperimentLogsTableFilterComposer f) f,
  ) {
    final $$ExperimentLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.experimentLogs,
      getReferencedColumn: (t) => t.experimentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExperimentLogsTableFilterComposer(
            $db: $db,
            $table: $db.experimentLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> experimentCorrelationsRefs(
    Expression<bool> Function($$ExperimentCorrelationsTableFilterComposer f) f,
  ) {
    final $$ExperimentCorrelationsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.experimentCorrelations,
          getReferencedColumn: (t) => t.experimentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExperimentCorrelationsTableFilterComposer(
                $db: $db,
                $table: $db.experimentCorrelations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ExperimentsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExperimentsTable> {
  $$ExperimentsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parameters => $composableBuilder(
    column: $table.parameters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trackedMetrics => $composableBuilder(
    column: $table.trackedMetrics,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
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
}

class $$ExperimentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExperimentsTable> {
  $$ExperimentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get parameters => $composableBuilder(
    column: $table.parameters,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trackedMetrics => $composableBuilder(
    column: $table.trackedMetrics,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> experimentLogsRefs<T extends Object>(
    Expression<T> Function($$ExperimentLogsTableAnnotationComposer a) f,
  ) {
    final $$ExperimentLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.experimentLogs,
      getReferencedColumn: (t) => t.experimentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExperimentLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.experimentLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> experimentCorrelationsRefs<T extends Object>(
    Expression<T> Function($$ExperimentCorrelationsTableAnnotationComposer a) f,
  ) {
    final $$ExperimentCorrelationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.experimentCorrelations,
          getReferencedColumn: (t) => t.experimentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExperimentCorrelationsTableAnnotationComposer(
                $db: $db,
                $table: $db.experimentCorrelations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ExperimentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExperimentsTable,
          Experiment,
          $$ExperimentsTableFilterComposer,
          $$ExperimentsTableOrderingComposer,
          $$ExperimentsTableAnnotationComposer,
          $$ExperimentsTableCreateCompanionBuilder,
          $$ExperimentsTableUpdateCompanionBuilder,
          (Experiment, $$ExperimentsTableReferences),
          Experiment,
          PrefetchHooks Function({
            bool experimentLogsRefs,
            bool experimentCorrelationsRefs,
          })
        > {
  $$ExperimentsTableTableManager(_$AppDatabase db, $ExperimentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExperimentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExperimentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExperimentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> parameters = const Value.absent(),
                Value<String?> trackedMetrics = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ExperimentsCompanion(
                id: id,
                title: title,
                description: description,
                category: category,
                startDate: startDate,
                endDate: endDate,
                status: status,
                parameters: parameters,
                trackedMetrics: trackedMetrics,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String description,
                required String category,
                required DateTime startDate,
                Value<DateTime?> endDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> parameters = const Value.absent(),
                Value<String?> trackedMetrics = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ExperimentsCompanion.insert(
                id: id,
                title: title,
                description: description,
                category: category,
                startDate: startDate,
                endDate: endDate,
                status: status,
                parameters: parameters,
                trackedMetrics: trackedMetrics,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExperimentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                experimentLogsRefs = false,
                experimentCorrelationsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (experimentLogsRefs) db.experimentLogs,
                    if (experimentCorrelationsRefs) db.experimentCorrelations,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (experimentLogsRefs)
                        await $_getPrefetchedData<
                          Experiment,
                          $ExperimentsTable,
                          ExperimentLog
                        >(
                          currentTable: table,
                          referencedTable: $$ExperimentsTableReferences
                              ._experimentLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExperimentsTableReferences(
                                db,
                                table,
                                p0,
                              ).experimentLogsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.experimentId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (experimentCorrelationsRefs)
                        await $_getPrefetchedData<
                          Experiment,
                          $ExperimentsTable,
                          ExperimentCorrelation
                        >(
                          currentTable: table,
                          referencedTable: $$ExperimentsTableReferences
                              ._experimentCorrelationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExperimentsTableReferences(
                                db,
                                table,
                                p0,
                              ).experimentCorrelationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.experimentId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExperimentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExperimentsTable,
      Experiment,
      $$ExperimentsTableFilterComposer,
      $$ExperimentsTableOrderingComposer,
      $$ExperimentsTableAnnotationComposer,
      $$ExperimentsTableCreateCompanionBuilder,
      $$ExperimentsTableUpdateCompanionBuilder,
      (Experiment, $$ExperimentsTableReferences),
      Experiment,
      PrefetchHooks Function({
        bool experimentLogsRefs,
        bool experimentCorrelationsRefs,
      })
    >;
typedef $$ExperimentLogsTableCreateCompanionBuilder =
    ExperimentLogsCompanion Function({
      required int experimentId,
      required int ymd,
      Value<bool> completed,
      Value<String?> dosage,
      Value<String?> timeOfDay,
      Value<String?> notes,
      Value<String?> sideEffects,
      Value<int?> rating,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$ExperimentLogsTableUpdateCompanionBuilder =
    ExperimentLogsCompanion Function({
      Value<int> experimentId,
      Value<int> ymd,
      Value<bool> completed,
      Value<String?> dosage,
      Value<String?> timeOfDay,
      Value<String?> notes,
      Value<String?> sideEffects,
      Value<int?> rating,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$ExperimentLogsTableReferences
    extends BaseReferences<_$AppDatabase, $ExperimentLogsTable, ExperimentLog> {
  $$ExperimentLogsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExperimentsTable _experimentIdTable(_$AppDatabase db) =>
      db.experiments.createAlias(
        $_aliasNameGenerator(db.experimentLogs.experimentId, db.experiments.id),
      );

  $$ExperimentsTableProcessedTableManager get experimentId {
    final $_column = $_itemColumn<int>('experiment_id')!;

    final manager = $$ExperimentsTableTableManager(
      $_db,
      $_db.experiments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_experimentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExperimentLogsTableFilterComposer
    extends Composer<_$AppDatabase, $ExperimentLogsTable> {
  $$ExperimentLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dosage => $composableBuilder(
    column: $table.dosage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeOfDay => $composableBuilder(
    column: $table.timeOfDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sideEffects => $composableBuilder(
    column: $table.sideEffects,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ExperimentsTableFilterComposer get experimentId {
    final $$ExperimentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.experimentId,
      referencedTable: $db.experiments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExperimentsTableFilterComposer(
            $db: $db,
            $table: $db.experiments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExperimentLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExperimentLogsTable> {
  $$ExperimentLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dosage => $composableBuilder(
    column: $table.dosage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeOfDay => $composableBuilder(
    column: $table.timeOfDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sideEffects => $composableBuilder(
    column: $table.sideEffects,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExperimentsTableOrderingComposer get experimentId {
    final $$ExperimentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.experimentId,
      referencedTable: $db.experiments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExperimentsTableOrderingComposer(
            $db: $db,
            $table: $db.experiments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExperimentLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExperimentLogsTable> {
  $$ExperimentLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ymd =>
      $composableBuilder(column: $table.ymd, builder: (column) => column);

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);

  GeneratedColumn<String> get dosage =>
      $composableBuilder(column: $table.dosage, builder: (column) => column);

  GeneratedColumn<String> get timeOfDay =>
      $composableBuilder(column: $table.timeOfDay, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get sideEffects => $composableBuilder(
    column: $table.sideEffects,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ExperimentsTableAnnotationComposer get experimentId {
    final $$ExperimentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.experimentId,
      referencedTable: $db.experiments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExperimentsTableAnnotationComposer(
            $db: $db,
            $table: $db.experiments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExperimentLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExperimentLogsTable,
          ExperimentLog,
          $$ExperimentLogsTableFilterComposer,
          $$ExperimentLogsTableOrderingComposer,
          $$ExperimentLogsTableAnnotationComposer,
          $$ExperimentLogsTableCreateCompanionBuilder,
          $$ExperimentLogsTableUpdateCompanionBuilder,
          (ExperimentLog, $$ExperimentLogsTableReferences),
          ExperimentLog,
          PrefetchHooks Function({bool experimentId})
        > {
  $$ExperimentLogsTableTableManager(
    _$AppDatabase db,
    $ExperimentLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExperimentLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExperimentLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExperimentLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> experimentId = const Value.absent(),
                Value<int> ymd = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<String?> dosage = const Value.absent(),
                Value<String?> timeOfDay = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> sideEffects = const Value.absent(),
                Value<int?> rating = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExperimentLogsCompanion(
                experimentId: experimentId,
                ymd: ymd,
                completed: completed,
                dosage: dosage,
                timeOfDay: timeOfDay,
                notes: notes,
                sideEffects: sideEffects,
                rating: rating,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int experimentId,
                required int ymd,
                Value<bool> completed = const Value.absent(),
                Value<String?> dosage = const Value.absent(),
                Value<String?> timeOfDay = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> sideEffects = const Value.absent(),
                Value<int?> rating = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExperimentLogsCompanion.insert(
                experimentId: experimentId,
                ymd: ymd,
                completed: completed,
                dosage: dosage,
                timeOfDay: timeOfDay,
                notes: notes,
                sideEffects: sideEffects,
                rating: rating,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExperimentLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({experimentId = false}) {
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
                    if (experimentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.experimentId,
                                referencedTable: $$ExperimentLogsTableReferences
                                    ._experimentIdTable(db),
                                referencedColumn:
                                    $$ExperimentLogsTableReferences
                                        ._experimentIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$ExperimentLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExperimentLogsTable,
      ExperimentLog,
      $$ExperimentLogsTableFilterComposer,
      $$ExperimentLogsTableOrderingComposer,
      $$ExperimentLogsTableAnnotationComposer,
      $$ExperimentLogsTableCreateCompanionBuilder,
      $$ExperimentLogsTableUpdateCompanionBuilder,
      (ExperimentLog, $$ExperimentLogsTableReferences),
      ExperimentLog,
      PrefetchHooks Function({bool experimentId})
    >;
typedef $$ExperimentCorrelationsTableCreateCompanionBuilder =
    ExperimentCorrelationsCompanion Function({
      Value<int> id,
      required int experimentId,
      required String metricName,
      Value<double?> baselineValue,
      Value<double?> currentValue,
      Value<double?> percentChange,
      Value<double?> pValue,
      Value<int> dataPoints,
      Value<DateTime> lastCalculated,
    });
typedef $$ExperimentCorrelationsTableUpdateCompanionBuilder =
    ExperimentCorrelationsCompanion Function({
      Value<int> id,
      Value<int> experimentId,
      Value<String> metricName,
      Value<double?> baselineValue,
      Value<double?> currentValue,
      Value<double?> percentChange,
      Value<double?> pValue,
      Value<int> dataPoints,
      Value<DateTime> lastCalculated,
    });

final class $$ExperimentCorrelationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ExperimentCorrelationsTable,
          ExperimentCorrelation
        > {
  $$ExperimentCorrelationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExperimentsTable _experimentIdTable(_$AppDatabase db) =>
      db.experiments.createAlias(
        $_aliasNameGenerator(
          db.experimentCorrelations.experimentId,
          db.experiments.id,
        ),
      );

  $$ExperimentsTableProcessedTableManager get experimentId {
    final $_column = $_itemColumn<int>('experiment_id')!;

    final manager = $$ExperimentsTableTableManager(
      $_db,
      $_db.experiments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_experimentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExperimentCorrelationsTableFilterComposer
    extends Composer<_$AppDatabase, $ExperimentCorrelationsTable> {
  $$ExperimentCorrelationsTableFilterComposer({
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

  ColumnFilters<String> get metricName => $composableBuilder(
    column: $table.metricName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get baselineValue => $composableBuilder(
    column: $table.baselineValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get percentChange => $composableBuilder(
    column: $table.percentChange,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pValue => $composableBuilder(
    column: $table.pValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dataPoints => $composableBuilder(
    column: $table.dataPoints,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastCalculated => $composableBuilder(
    column: $table.lastCalculated,
    builder: (column) => ColumnFilters(column),
  );

  $$ExperimentsTableFilterComposer get experimentId {
    final $$ExperimentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.experimentId,
      referencedTable: $db.experiments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExperimentsTableFilterComposer(
            $db: $db,
            $table: $db.experiments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExperimentCorrelationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExperimentCorrelationsTable> {
  $$ExperimentCorrelationsTableOrderingComposer({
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

  ColumnOrderings<String> get metricName => $composableBuilder(
    column: $table.metricName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get baselineValue => $composableBuilder(
    column: $table.baselineValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get percentChange => $composableBuilder(
    column: $table.percentChange,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pValue => $composableBuilder(
    column: $table.pValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dataPoints => $composableBuilder(
    column: $table.dataPoints,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastCalculated => $composableBuilder(
    column: $table.lastCalculated,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExperimentsTableOrderingComposer get experimentId {
    final $$ExperimentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.experimentId,
      referencedTable: $db.experiments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExperimentsTableOrderingComposer(
            $db: $db,
            $table: $db.experiments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExperimentCorrelationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExperimentCorrelationsTable> {
  $$ExperimentCorrelationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get metricName => $composableBuilder(
    column: $table.metricName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get baselineValue => $composableBuilder(
    column: $table.baselineValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get percentChange => $composableBuilder(
    column: $table.percentChange,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pValue =>
      $composableBuilder(column: $table.pValue, builder: (column) => column);

  GeneratedColumn<int> get dataPoints => $composableBuilder(
    column: $table.dataPoints,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastCalculated => $composableBuilder(
    column: $table.lastCalculated,
    builder: (column) => column,
  );

  $$ExperimentsTableAnnotationComposer get experimentId {
    final $$ExperimentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.experimentId,
      referencedTable: $db.experiments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExperimentsTableAnnotationComposer(
            $db: $db,
            $table: $db.experiments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExperimentCorrelationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExperimentCorrelationsTable,
          ExperimentCorrelation,
          $$ExperimentCorrelationsTableFilterComposer,
          $$ExperimentCorrelationsTableOrderingComposer,
          $$ExperimentCorrelationsTableAnnotationComposer,
          $$ExperimentCorrelationsTableCreateCompanionBuilder,
          $$ExperimentCorrelationsTableUpdateCompanionBuilder,
          (ExperimentCorrelation, $$ExperimentCorrelationsTableReferences),
          ExperimentCorrelation,
          PrefetchHooks Function({bool experimentId})
        > {
  $$ExperimentCorrelationsTableTableManager(
    _$AppDatabase db,
    $ExperimentCorrelationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExperimentCorrelationsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ExperimentCorrelationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ExperimentCorrelationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> experimentId = const Value.absent(),
                Value<String> metricName = const Value.absent(),
                Value<double?> baselineValue = const Value.absent(),
                Value<double?> currentValue = const Value.absent(),
                Value<double?> percentChange = const Value.absent(),
                Value<double?> pValue = const Value.absent(),
                Value<int> dataPoints = const Value.absent(),
                Value<DateTime> lastCalculated = const Value.absent(),
              }) => ExperimentCorrelationsCompanion(
                id: id,
                experimentId: experimentId,
                metricName: metricName,
                baselineValue: baselineValue,
                currentValue: currentValue,
                percentChange: percentChange,
                pValue: pValue,
                dataPoints: dataPoints,
                lastCalculated: lastCalculated,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int experimentId,
                required String metricName,
                Value<double?> baselineValue = const Value.absent(),
                Value<double?> currentValue = const Value.absent(),
                Value<double?> percentChange = const Value.absent(),
                Value<double?> pValue = const Value.absent(),
                Value<int> dataPoints = const Value.absent(),
                Value<DateTime> lastCalculated = const Value.absent(),
              }) => ExperimentCorrelationsCompanion.insert(
                id: id,
                experimentId: experimentId,
                metricName: metricName,
                baselineValue: baselineValue,
                currentValue: currentValue,
                percentChange: percentChange,
                pValue: pValue,
                dataPoints: dataPoints,
                lastCalculated: lastCalculated,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExperimentCorrelationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({experimentId = false}) {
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
                    if (experimentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.experimentId,
                                referencedTable:
                                    $$ExperimentCorrelationsTableReferences
                                        ._experimentIdTable(db),
                                referencedColumn:
                                    $$ExperimentCorrelationsTableReferences
                                        ._experimentIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$ExperimentCorrelationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExperimentCorrelationsTable,
      ExperimentCorrelation,
      $$ExperimentCorrelationsTableFilterComposer,
      $$ExperimentCorrelationsTableOrderingComposer,
      $$ExperimentCorrelationsTableAnnotationComposer,
      $$ExperimentCorrelationsTableCreateCompanionBuilder,
      $$ExperimentCorrelationsTableUpdateCompanionBuilder,
      (ExperimentCorrelation, $$ExperimentCorrelationsTableReferences),
      ExperimentCorrelation,
      PrefetchHooks Function({bool experimentId})
    >;
typedef $$UserProfilesTableCreateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      Value<String?> firstName,
      Value<String?> lastName,
      Value<String?> biologicalSex,
      Value<DateTime?> dateOfBirth,
      Value<String?> email,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$UserProfilesTableUpdateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      Value<String?> firstName,
      Value<String?> lastName,
      Value<String?> biologicalSex,
      Value<DateTime?> dateOfBirth,
      Value<String?> email,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$UserProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableFilterComposer({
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

  ColumnFilters<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get biologicalSex => $composableBuilder(
    column: $table.biologicalSex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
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
}

class $$UserProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableOrderingComposer({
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

  ColumnOrderings<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get biologicalSex => $composableBuilder(
    column: $table.biologicalSex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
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
}

class $$UserProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<String> get biologicalSex => $composableBuilder(
    column: $table.biologicalSex,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfilesTable,
          UserProfile,
          $$UserProfilesTableFilterComposer,
          $$UserProfilesTableOrderingComposer,
          $$UserProfilesTableAnnotationComposer,
          $$UserProfilesTableCreateCompanionBuilder,
          $$UserProfilesTableUpdateCompanionBuilder,
          (
            UserProfile,
            BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
          ),
          UserProfile,
          PrefetchHooks Function()
        > {
  $$UserProfilesTableTableManager(_$AppDatabase db, $UserProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> firstName = const Value.absent(),
                Value<String?> lastName = const Value.absent(),
                Value<String?> biologicalSex = const Value.absent(),
                Value<DateTime?> dateOfBirth = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => UserProfilesCompanion(
                id: id,
                firstName: firstName,
                lastName: lastName,
                biologicalSex: biologicalSex,
                dateOfBirth: dateOfBirth,
                email: email,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> firstName = const Value.absent(),
                Value<String?> lastName = const Value.absent(),
                Value<String?> biologicalSex = const Value.absent(),
                Value<DateTime?> dateOfBirth = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => UserProfilesCompanion.insert(
                id: id,
                firstName: firstName,
                lastName: lastName,
                biologicalSex: biologicalSex,
                dateOfBirth: dateOfBirth,
                email: email,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfilesTable,
      UserProfile,
      $$UserProfilesTableFilterComposer,
      $$UserProfilesTableOrderingComposer,
      $$UserProfilesTableAnnotationComposer,
      $$UserProfilesTableCreateCompanionBuilder,
      $$UserProfilesTableUpdateCompanionBuilder,
      (
        UserProfile,
        BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
      ),
      UserProfile,
      PrefetchHooks Function()
    >;
typedef $$HealthSyncsTableCreateCompanionBuilder =
    HealthSyncsCompanion Function({
      Value<int> id,
      required DateTime startedAt,
      Value<DateTime?> endedAt,
      Value<bool> ok,
      Value<String?> message,
    });
typedef $$HealthSyncsTableUpdateCompanionBuilder =
    HealthSyncsCompanion Function({
      Value<int> id,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<bool> ok,
      Value<String?> message,
    });

class $$HealthSyncsTableFilterComposer
    extends Composer<_$AppDatabase, $HealthSyncsTable> {
  $$HealthSyncsTableFilterComposer({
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

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ok => $composableBuilder(
    column: $table.ok,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HealthSyncsTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthSyncsTable> {
  $$HealthSyncsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ok => $composableBuilder(
    column: $table.ok,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HealthSyncsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthSyncsTable> {
  $$HealthSyncsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<bool> get ok =>
      $composableBuilder(column: $table.ok, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);
}

class $$HealthSyncsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HealthSyncsTable,
          HealthSync,
          $$HealthSyncsTableFilterComposer,
          $$HealthSyncsTableOrderingComposer,
          $$HealthSyncsTableAnnotationComposer,
          $$HealthSyncsTableCreateCompanionBuilder,
          $$HealthSyncsTableUpdateCompanionBuilder,
          (
            HealthSync,
            BaseReferences<_$AppDatabase, $HealthSyncsTable, HealthSync>,
          ),
          HealthSync,
          PrefetchHooks Function()
        > {
  $$HealthSyncsTableTableManager(_$AppDatabase db, $HealthSyncsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthSyncsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthSyncsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthSyncsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<bool> ok = const Value.absent(),
                Value<String?> message = const Value.absent(),
              }) => HealthSyncsCompanion(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                ok: ok,
                message: message,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<bool> ok = const Value.absent(),
                Value<String?> message = const Value.absent(),
              }) => HealthSyncsCompanion.insert(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                ok: ok,
                message: message,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HealthSyncsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HealthSyncsTable,
      HealthSync,
      $$HealthSyncsTableFilterComposer,
      $$HealthSyncsTableOrderingComposer,
      $$HealthSyncsTableAnnotationComposer,
      $$HealthSyncsTableCreateCompanionBuilder,
      $$HealthSyncsTableUpdateCompanionBuilder,
      (
        HealthSync,
        BaseReferences<_$AppDatabase, $HealthSyncsTable, HealthSync>,
      ),
      HealthSync,
      PrefetchHooks Function()
    >;
typedef $$DailyStepsTableCreateCompanionBuilder =
    DailyStepsCompanion Function({
      Value<int> ymd,
      Value<int> steps,
      Value<String?> source,
    });
typedef $$DailyStepsTableUpdateCompanionBuilder =
    DailyStepsCompanion Function({
      Value<int> ymd,
      Value<int> steps,
      Value<String?> source,
    });

class $$DailyStepsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyStepsTable> {
  $$DailyStepsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyStepsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyStepsTable> {
  $$DailyStepsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyStepsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyStepsTable> {
  $$DailyStepsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ymd =>
      $composableBuilder(column: $table.ymd, builder: (column) => column);

  GeneratedColumn<int> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$DailyStepsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyStepsTable,
          DailyStep,
          $$DailyStepsTableFilterComposer,
          $$DailyStepsTableOrderingComposer,
          $$DailyStepsTableAnnotationComposer,
          $$DailyStepsTableCreateCompanionBuilder,
          $$DailyStepsTableUpdateCompanionBuilder,
          (
            DailyStep,
            BaseReferences<_$AppDatabase, $DailyStepsTable, DailyStep>,
          ),
          DailyStep,
          PrefetchHooks Function()
        > {
  $$DailyStepsTableTableManager(_$AppDatabase db, $DailyStepsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyStepsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyStepsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyStepsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> ymd = const Value.absent(),
                Value<int> steps = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => DailyStepsCompanion(ymd: ymd, steps: steps, source: source),
          createCompanionCallback:
              ({
                Value<int> ymd = const Value.absent(),
                Value<int> steps = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => DailyStepsCompanion.insert(
                ymd: ymd,
                steps: steps,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyStepsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyStepsTable,
      DailyStep,
      $$DailyStepsTableFilterComposer,
      $$DailyStepsTableOrderingComposer,
      $$DailyStepsTableAnnotationComposer,
      $$DailyStepsTableCreateCompanionBuilder,
      $$DailyStepsTableUpdateCompanionBuilder,
      (DailyStep, BaseReferences<_$AppDatabase, $DailyStepsTable, DailyStep>),
      DailyStep,
      PrefetchHooks Function()
    >;
typedef $$ActiveEnergyDailyTableCreateCompanionBuilder =
    ActiveEnergyDailyCompanion Function({
      Value<int> ymd,
      Value<double> kcal,
      Value<String?> source,
    });
typedef $$ActiveEnergyDailyTableUpdateCompanionBuilder =
    ActiveEnergyDailyCompanion Function({
      Value<int> ymd,
      Value<double> kcal,
      Value<String?> source,
    });

class $$ActiveEnergyDailyTableFilterComposer
    extends Composer<_$AppDatabase, $ActiveEnergyDailyTable> {
  $$ActiveEnergyDailyTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ActiveEnergyDailyTableOrderingComposer
    extends Composer<_$AppDatabase, $ActiveEnergyDailyTable> {
  $$ActiveEnergyDailyTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ActiveEnergyDailyTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActiveEnergyDailyTable> {
  $$ActiveEnergyDailyTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ymd =>
      $composableBuilder(column: $table.ymd, builder: (column) => column);

  GeneratedColumn<double> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$ActiveEnergyDailyTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActiveEnergyDailyTable,
          ActiveEnergyDailyData,
          $$ActiveEnergyDailyTableFilterComposer,
          $$ActiveEnergyDailyTableOrderingComposer,
          $$ActiveEnergyDailyTableAnnotationComposer,
          $$ActiveEnergyDailyTableCreateCompanionBuilder,
          $$ActiveEnergyDailyTableUpdateCompanionBuilder,
          (
            ActiveEnergyDailyData,
            BaseReferences<
              _$AppDatabase,
              $ActiveEnergyDailyTable,
              ActiveEnergyDailyData
            >,
          ),
          ActiveEnergyDailyData,
          PrefetchHooks Function()
        > {
  $$ActiveEnergyDailyTableTableManager(
    _$AppDatabase db,
    $ActiveEnergyDailyTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActiveEnergyDailyTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActiveEnergyDailyTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActiveEnergyDailyTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> ymd = const Value.absent(),
                Value<double> kcal = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => ActiveEnergyDailyCompanion(
                ymd: ymd,
                kcal: kcal,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> ymd = const Value.absent(),
                Value<double> kcal = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => ActiveEnergyDailyCompanion.insert(
                ymd: ymd,
                kcal: kcal,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ActiveEnergyDailyTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActiveEnergyDailyTable,
      ActiveEnergyDailyData,
      $$ActiveEnergyDailyTableFilterComposer,
      $$ActiveEnergyDailyTableOrderingComposer,
      $$ActiveEnergyDailyTableAnnotationComposer,
      $$ActiveEnergyDailyTableCreateCompanionBuilder,
      $$ActiveEnergyDailyTableUpdateCompanionBuilder,
      (
        ActiveEnergyDailyData,
        BaseReferences<
          _$AppDatabase,
          $ActiveEnergyDailyTable,
          ActiveEnergyDailyData
        >,
      ),
      ActiveEnergyDailyData,
      PrefetchHooks Function()
    >;
typedef $$DistanceDailyTableCreateCompanionBuilder =
    DistanceDailyCompanion Function({
      Value<int> ymd,
      Value<double> meters,
      Value<String?> source,
    });
typedef $$DistanceDailyTableUpdateCompanionBuilder =
    DistanceDailyCompanion Function({
      Value<int> ymd,
      Value<double> meters,
      Value<String?> source,
    });

class $$DistanceDailyTableFilterComposer
    extends Composer<_$AppDatabase, $DistanceDailyTable> {
  $$DistanceDailyTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get meters => $composableBuilder(
    column: $table.meters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DistanceDailyTableOrderingComposer
    extends Composer<_$AppDatabase, $DistanceDailyTable> {
  $$DistanceDailyTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get meters => $composableBuilder(
    column: $table.meters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DistanceDailyTableAnnotationComposer
    extends Composer<_$AppDatabase, $DistanceDailyTable> {
  $$DistanceDailyTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ymd =>
      $composableBuilder(column: $table.ymd, builder: (column) => column);

  GeneratedColumn<double> get meters =>
      $composableBuilder(column: $table.meters, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$DistanceDailyTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DistanceDailyTable,
          DistanceDailyData,
          $$DistanceDailyTableFilterComposer,
          $$DistanceDailyTableOrderingComposer,
          $$DistanceDailyTableAnnotationComposer,
          $$DistanceDailyTableCreateCompanionBuilder,
          $$DistanceDailyTableUpdateCompanionBuilder,
          (
            DistanceDailyData,
            BaseReferences<
              _$AppDatabase,
              $DistanceDailyTable,
              DistanceDailyData
            >,
          ),
          DistanceDailyData,
          PrefetchHooks Function()
        > {
  $$DistanceDailyTableTableManager(_$AppDatabase db, $DistanceDailyTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DistanceDailyTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DistanceDailyTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DistanceDailyTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> ymd = const Value.absent(),
                Value<double> meters = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => DistanceDailyCompanion(
                ymd: ymd,
                meters: meters,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> ymd = const Value.absent(),
                Value<double> meters = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => DistanceDailyCompanion.insert(
                ymd: ymd,
                meters: meters,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DistanceDailyTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DistanceDailyTable,
      DistanceDailyData,
      $$DistanceDailyTableFilterComposer,
      $$DistanceDailyTableOrderingComposer,
      $$DistanceDailyTableAnnotationComposer,
      $$DistanceDailyTableCreateCompanionBuilder,
      $$DistanceDailyTableUpdateCompanionBuilder,
      (
        DistanceDailyData,
        BaseReferences<_$AppDatabase, $DistanceDailyTable, DistanceDailyData>,
      ),
      DistanceDailyData,
      PrefetchHooks Function()
    >;
typedef $$HrSamplesTableCreateCompanionBuilder =
    HrSamplesCompanion Function({
      Value<int> id,
      required DateTime ts,
      required double bpm,
      Value<String?> source,
    });
typedef $$HrSamplesTableUpdateCompanionBuilder =
    HrSamplesCompanion Function({
      Value<int> id,
      Value<DateTime> ts,
      Value<double> bpm,
      Value<String?> source,
    });

class $$HrSamplesTableFilterComposer
    extends Composer<_$AppDatabase, $HrSamplesTable> {
  $$HrSamplesTableFilterComposer({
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

  ColumnFilters<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bpm => $composableBuilder(
    column: $table.bpm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HrSamplesTableOrderingComposer
    extends Composer<_$AppDatabase, $HrSamplesTable> {
  $$HrSamplesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bpm => $composableBuilder(
    column: $table.bpm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HrSamplesTableAnnotationComposer
    extends Composer<_$AppDatabase, $HrSamplesTable> {
  $$HrSamplesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get ts =>
      $composableBuilder(column: $table.ts, builder: (column) => column);

  GeneratedColumn<double> get bpm =>
      $composableBuilder(column: $table.bpm, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$HrSamplesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HrSamplesTable,
          HrSample,
          $$HrSamplesTableFilterComposer,
          $$HrSamplesTableOrderingComposer,
          $$HrSamplesTableAnnotationComposer,
          $$HrSamplesTableCreateCompanionBuilder,
          $$HrSamplesTableUpdateCompanionBuilder,
          (HrSample, BaseReferences<_$AppDatabase, $HrSamplesTable, HrSample>),
          HrSample,
          PrefetchHooks Function()
        > {
  $$HrSamplesTableTableManager(_$AppDatabase db, $HrSamplesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HrSamplesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HrSamplesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HrSamplesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> ts = const Value.absent(),
                Value<double> bpm = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) =>
                  HrSamplesCompanion(id: id, ts: ts, bpm: bpm, source: source),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime ts,
                required double bpm,
                Value<String?> source = const Value.absent(),
              }) => HrSamplesCompanion.insert(
                id: id,
                ts: ts,
                bpm: bpm,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HrSamplesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HrSamplesTable,
      HrSample,
      $$HrSamplesTableFilterComposer,
      $$HrSamplesTableOrderingComposer,
      $$HrSamplesTableAnnotationComposer,
      $$HrSamplesTableCreateCompanionBuilder,
      $$HrSamplesTableUpdateCompanionBuilder,
      (HrSample, BaseReferences<_$AppDatabase, $HrSamplesTable, HrSample>),
      HrSample,
      PrefetchHooks Function()
    >;
typedef $$SleepSessionsTableCreateCompanionBuilder =
    SleepSessionsCompanion Function({
      Value<int> id,
      required DateTime start,
      required DateTime end,
      Value<int?> asleepSeconds,
      Value<String?> stage,
    });
typedef $$SleepSessionsTableUpdateCompanionBuilder =
    SleepSessionsCompanion Function({
      Value<int> id,
      Value<DateTime> start,
      Value<DateTime> end,
      Value<int?> asleepSeconds,
      Value<String?> stage,
    });

class $$SleepSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $SleepSessionsTable> {
  $$SleepSessionsTableFilterComposer({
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

  ColumnFilters<DateTime> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get end => $composableBuilder(
    column: $table.end,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get asleepSeconds => $composableBuilder(
    column: $table.asleepSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SleepSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SleepSessionsTable> {
  $$SleepSessionsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get end => $composableBuilder(
    column: $table.end,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get asleepSeconds => $composableBuilder(
    column: $table.asleepSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SleepSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SleepSessionsTable> {
  $$SleepSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get start =>
      $composableBuilder(column: $table.start, builder: (column) => column);

  GeneratedColumn<DateTime> get end =>
      $composableBuilder(column: $table.end, builder: (column) => column);

  GeneratedColumn<int> get asleepSeconds => $composableBuilder(
    column: $table.asleepSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);
}

class $$SleepSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SleepSessionsTable,
          SleepSession,
          $$SleepSessionsTableFilterComposer,
          $$SleepSessionsTableOrderingComposer,
          $$SleepSessionsTableAnnotationComposer,
          $$SleepSessionsTableCreateCompanionBuilder,
          $$SleepSessionsTableUpdateCompanionBuilder,
          (
            SleepSession,
            BaseReferences<_$AppDatabase, $SleepSessionsTable, SleepSession>,
          ),
          SleepSession,
          PrefetchHooks Function()
        > {
  $$SleepSessionsTableTableManager(_$AppDatabase db, $SleepSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SleepSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SleepSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SleepSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> start = const Value.absent(),
                Value<DateTime> end = const Value.absent(),
                Value<int?> asleepSeconds = const Value.absent(),
                Value<String?> stage = const Value.absent(),
              }) => SleepSessionsCompanion(
                id: id,
                start: start,
                end: end,
                asleepSeconds: asleepSeconds,
                stage: stage,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime start,
                required DateTime end,
                Value<int?> asleepSeconds = const Value.absent(),
                Value<String?> stage = const Value.absent(),
              }) => SleepSessionsCompanion.insert(
                id: id,
                start: start,
                end: end,
                asleepSeconds: asleepSeconds,
                stage: stage,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SleepSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SleepSessionsTable,
      SleepSession,
      $$SleepSessionsTableFilterComposer,
      $$SleepSessionsTableOrderingComposer,
      $$SleepSessionsTableAnnotationComposer,
      $$SleepSessionsTableCreateCompanionBuilder,
      $$SleepSessionsTableUpdateCompanionBuilder,
      (
        SleepSession,
        BaseReferences<_$AppDatabase, $SleepSessionsTable, SleepSession>,
      ),
      SleepSession,
      PrefetchHooks Function()
    >;
typedef $$BodyMetricsTableCreateCompanionBuilder =
    BodyMetricsCompanion Function({
      Value<int> ymd,
      Value<double?> weight,
      Value<double?> height,
      Value<double?> bodyFatPercentage,
      Value<double?> bodyMassIndex,
      Value<double?> leanBodyMass,
      Value<double?> bodyWaterMass,
      Value<double?> waistCircumference,
      Value<String?> source,
    });
typedef $$BodyMetricsTableUpdateCompanionBuilder =
    BodyMetricsCompanion Function({
      Value<int> ymd,
      Value<double?> weight,
      Value<double?> height,
      Value<double?> bodyFatPercentage,
      Value<double?> bodyMassIndex,
      Value<double?> leanBodyMass,
      Value<double?> bodyWaterMass,
      Value<double?> waistCircumference,
      Value<String?> source,
    });

class $$BodyMetricsTableFilterComposer
    extends Composer<_$AppDatabase, $BodyMetricsTable> {
  $$BodyMetricsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bodyFatPercentage => $composableBuilder(
    column: $table.bodyFatPercentage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bodyMassIndex => $composableBuilder(
    column: $table.bodyMassIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get leanBodyMass => $composableBuilder(
    column: $table.leanBodyMass,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bodyWaterMass => $composableBuilder(
    column: $table.bodyWaterMass,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get waistCircumference => $composableBuilder(
    column: $table.waistCircumference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BodyMetricsTableOrderingComposer
    extends Composer<_$AppDatabase, $BodyMetricsTable> {
  $$BodyMetricsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bodyFatPercentage => $composableBuilder(
    column: $table.bodyFatPercentage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bodyMassIndex => $composableBuilder(
    column: $table.bodyMassIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get leanBodyMass => $composableBuilder(
    column: $table.leanBodyMass,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bodyWaterMass => $composableBuilder(
    column: $table.bodyWaterMass,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get waistCircumference => $composableBuilder(
    column: $table.waistCircumference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BodyMetricsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BodyMetricsTable> {
  $$BodyMetricsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ymd =>
      $composableBuilder(column: $table.ymd, builder: (column) => column);

  GeneratedColumn<double> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  GeneratedColumn<double> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<double> get bodyFatPercentage => $composableBuilder(
    column: $table.bodyFatPercentage,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bodyMassIndex => $composableBuilder(
    column: $table.bodyMassIndex,
    builder: (column) => column,
  );

  GeneratedColumn<double> get leanBodyMass => $composableBuilder(
    column: $table.leanBodyMass,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bodyWaterMass => $composableBuilder(
    column: $table.bodyWaterMass,
    builder: (column) => column,
  );

  GeneratedColumn<double> get waistCircumference => $composableBuilder(
    column: $table.waistCircumference,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$BodyMetricsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BodyMetricsTable,
          BodyMetric,
          $$BodyMetricsTableFilterComposer,
          $$BodyMetricsTableOrderingComposer,
          $$BodyMetricsTableAnnotationComposer,
          $$BodyMetricsTableCreateCompanionBuilder,
          $$BodyMetricsTableUpdateCompanionBuilder,
          (
            BodyMetric,
            BaseReferences<_$AppDatabase, $BodyMetricsTable, BodyMetric>,
          ),
          BodyMetric,
          PrefetchHooks Function()
        > {
  $$BodyMetricsTableTableManager(_$AppDatabase db, $BodyMetricsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BodyMetricsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BodyMetricsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BodyMetricsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> ymd = const Value.absent(),
                Value<double?> weight = const Value.absent(),
                Value<double?> height = const Value.absent(),
                Value<double?> bodyFatPercentage = const Value.absent(),
                Value<double?> bodyMassIndex = const Value.absent(),
                Value<double?> leanBodyMass = const Value.absent(),
                Value<double?> bodyWaterMass = const Value.absent(),
                Value<double?> waistCircumference = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => BodyMetricsCompanion(
                ymd: ymd,
                weight: weight,
                height: height,
                bodyFatPercentage: bodyFatPercentage,
                bodyMassIndex: bodyMassIndex,
                leanBodyMass: leanBodyMass,
                bodyWaterMass: bodyWaterMass,
                waistCircumference: waistCircumference,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> ymd = const Value.absent(),
                Value<double?> weight = const Value.absent(),
                Value<double?> height = const Value.absent(),
                Value<double?> bodyFatPercentage = const Value.absent(),
                Value<double?> bodyMassIndex = const Value.absent(),
                Value<double?> leanBodyMass = const Value.absent(),
                Value<double?> bodyWaterMass = const Value.absent(),
                Value<double?> waistCircumference = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => BodyMetricsCompanion.insert(
                ymd: ymd,
                weight: weight,
                height: height,
                bodyFatPercentage: bodyFatPercentage,
                bodyMassIndex: bodyMassIndex,
                leanBodyMass: leanBodyMass,
                bodyWaterMass: bodyWaterMass,
                waistCircumference: waistCircumference,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BodyMetricsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BodyMetricsTable,
      BodyMetric,
      $$BodyMetricsTableFilterComposer,
      $$BodyMetricsTableOrderingComposer,
      $$BodyMetricsTableAnnotationComposer,
      $$BodyMetricsTableCreateCompanionBuilder,
      $$BodyMetricsTableUpdateCompanionBuilder,
      (
        BodyMetric,
        BaseReferences<_$AppDatabase, $BodyMetricsTable, BodyMetric>,
      ),
      BodyMetric,
      PrefetchHooks Function()
    >;
typedef $$BloodPressureTableCreateCompanionBuilder =
    BloodPressureCompanion Function({
      Value<int> id,
      required DateTime ts,
      required double systolic,
      required double diastolic,
      Value<String?> source,
    });
typedef $$BloodPressureTableUpdateCompanionBuilder =
    BloodPressureCompanion Function({
      Value<int> id,
      Value<DateTime> ts,
      Value<double> systolic,
      Value<double> diastolic,
      Value<String?> source,
    });

class $$BloodPressureTableFilterComposer
    extends Composer<_$AppDatabase, $BloodPressureTable> {
  $$BloodPressureTableFilterComposer({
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

  ColumnFilters<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get systolic => $composableBuilder(
    column: $table.systolic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get diastolic => $composableBuilder(
    column: $table.diastolic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BloodPressureTableOrderingComposer
    extends Composer<_$AppDatabase, $BloodPressureTable> {
  $$BloodPressureTableOrderingComposer({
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

  ColumnOrderings<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get systolic => $composableBuilder(
    column: $table.systolic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get diastolic => $composableBuilder(
    column: $table.diastolic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BloodPressureTableAnnotationComposer
    extends Composer<_$AppDatabase, $BloodPressureTable> {
  $$BloodPressureTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get ts =>
      $composableBuilder(column: $table.ts, builder: (column) => column);

  GeneratedColumn<double> get systolic =>
      $composableBuilder(column: $table.systolic, builder: (column) => column);

  GeneratedColumn<double> get diastolic =>
      $composableBuilder(column: $table.diastolic, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$BloodPressureTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BloodPressureTable,
          BloodPressureData,
          $$BloodPressureTableFilterComposer,
          $$BloodPressureTableOrderingComposer,
          $$BloodPressureTableAnnotationComposer,
          $$BloodPressureTableCreateCompanionBuilder,
          $$BloodPressureTableUpdateCompanionBuilder,
          (
            BloodPressureData,
            BaseReferences<
              _$AppDatabase,
              $BloodPressureTable,
              BloodPressureData
            >,
          ),
          BloodPressureData,
          PrefetchHooks Function()
        > {
  $$BloodPressureTableTableManager(_$AppDatabase db, $BloodPressureTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BloodPressureTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BloodPressureTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BloodPressureTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> ts = const Value.absent(),
                Value<double> systolic = const Value.absent(),
                Value<double> diastolic = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => BloodPressureCompanion(
                id: id,
                ts: ts,
                systolic: systolic,
                diastolic: diastolic,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime ts,
                required double systolic,
                required double diastolic,
                Value<String?> source = const Value.absent(),
              }) => BloodPressureCompanion.insert(
                id: id,
                ts: ts,
                systolic: systolic,
                diastolic: diastolic,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BloodPressureTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BloodPressureTable,
      BloodPressureData,
      $$BloodPressureTableFilterComposer,
      $$BloodPressureTableOrderingComposer,
      $$BloodPressureTableAnnotationComposer,
      $$BloodPressureTableCreateCompanionBuilder,
      $$BloodPressureTableUpdateCompanionBuilder,
      (
        BloodPressureData,
        BaseReferences<_$AppDatabase, $BloodPressureTable, BloodPressureData>,
      ),
      BloodPressureData,
      PrefetchHooks Function()
    >;
typedef $$BloodGlucoseTableCreateCompanionBuilder =
    BloodGlucoseCompanion Function({
      Value<int> id,
      required DateTime ts,
      required double glucose,
      Value<String?> source,
    });
typedef $$BloodGlucoseTableUpdateCompanionBuilder =
    BloodGlucoseCompanion Function({
      Value<int> id,
      Value<DateTime> ts,
      Value<double> glucose,
      Value<String?> source,
    });

class $$BloodGlucoseTableFilterComposer
    extends Composer<_$AppDatabase, $BloodGlucoseTable> {
  $$BloodGlucoseTableFilterComposer({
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

  ColumnFilters<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get glucose => $composableBuilder(
    column: $table.glucose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BloodGlucoseTableOrderingComposer
    extends Composer<_$AppDatabase, $BloodGlucoseTable> {
  $$BloodGlucoseTableOrderingComposer({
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

  ColumnOrderings<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get glucose => $composableBuilder(
    column: $table.glucose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BloodGlucoseTableAnnotationComposer
    extends Composer<_$AppDatabase, $BloodGlucoseTable> {
  $$BloodGlucoseTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get ts =>
      $composableBuilder(column: $table.ts, builder: (column) => column);

  GeneratedColumn<double> get glucose =>
      $composableBuilder(column: $table.glucose, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$BloodGlucoseTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BloodGlucoseTable,
          BloodGlucoseData,
          $$BloodGlucoseTableFilterComposer,
          $$BloodGlucoseTableOrderingComposer,
          $$BloodGlucoseTableAnnotationComposer,
          $$BloodGlucoseTableCreateCompanionBuilder,
          $$BloodGlucoseTableUpdateCompanionBuilder,
          (
            BloodGlucoseData,
            BaseReferences<_$AppDatabase, $BloodGlucoseTable, BloodGlucoseData>,
          ),
          BloodGlucoseData,
          PrefetchHooks Function()
        > {
  $$BloodGlucoseTableTableManager(_$AppDatabase db, $BloodGlucoseTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BloodGlucoseTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BloodGlucoseTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BloodGlucoseTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> ts = const Value.absent(),
                Value<double> glucose = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => BloodGlucoseCompanion(
                id: id,
                ts: ts,
                glucose: glucose,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime ts,
                required double glucose,
                Value<String?> source = const Value.absent(),
              }) => BloodGlucoseCompanion.insert(
                id: id,
                ts: ts,
                glucose: glucose,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BloodGlucoseTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BloodGlucoseTable,
      BloodGlucoseData,
      $$BloodGlucoseTableFilterComposer,
      $$BloodGlucoseTableOrderingComposer,
      $$BloodGlucoseTableAnnotationComposer,
      $$BloodGlucoseTableCreateCompanionBuilder,
      $$BloodGlucoseTableUpdateCompanionBuilder,
      (
        BloodGlucoseData,
        BaseReferences<_$AppDatabase, $BloodGlucoseTable, BloodGlucoseData>,
      ),
      BloodGlucoseData,
      PrefetchHooks Function()
    >;
typedef $$RespiratoryMetricsTableCreateCompanionBuilder =
    RespiratoryMetricsCompanion Function({
      Value<int> id,
      required DateTime ts,
      Value<double?> bloodOxygen,
      Value<double?> respiratoryRate,
      Value<String?> source,
    });
typedef $$RespiratoryMetricsTableUpdateCompanionBuilder =
    RespiratoryMetricsCompanion Function({
      Value<int> id,
      Value<DateTime> ts,
      Value<double?> bloodOxygen,
      Value<double?> respiratoryRate,
      Value<String?> source,
    });

class $$RespiratoryMetricsTableFilterComposer
    extends Composer<_$AppDatabase, $RespiratoryMetricsTable> {
  $$RespiratoryMetricsTableFilterComposer({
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

  ColumnFilters<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bloodOxygen => $composableBuilder(
    column: $table.bloodOxygen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get respiratoryRate => $composableBuilder(
    column: $table.respiratoryRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RespiratoryMetricsTableOrderingComposer
    extends Composer<_$AppDatabase, $RespiratoryMetricsTable> {
  $$RespiratoryMetricsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bloodOxygen => $composableBuilder(
    column: $table.bloodOxygen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get respiratoryRate => $composableBuilder(
    column: $table.respiratoryRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RespiratoryMetricsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RespiratoryMetricsTable> {
  $$RespiratoryMetricsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get ts =>
      $composableBuilder(column: $table.ts, builder: (column) => column);

  GeneratedColumn<double> get bloodOxygen => $composableBuilder(
    column: $table.bloodOxygen,
    builder: (column) => column,
  );

  GeneratedColumn<double> get respiratoryRate => $composableBuilder(
    column: $table.respiratoryRate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$RespiratoryMetricsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RespiratoryMetricsTable,
          RespiratoryMetric,
          $$RespiratoryMetricsTableFilterComposer,
          $$RespiratoryMetricsTableOrderingComposer,
          $$RespiratoryMetricsTableAnnotationComposer,
          $$RespiratoryMetricsTableCreateCompanionBuilder,
          $$RespiratoryMetricsTableUpdateCompanionBuilder,
          (
            RespiratoryMetric,
            BaseReferences<
              _$AppDatabase,
              $RespiratoryMetricsTable,
              RespiratoryMetric
            >,
          ),
          RespiratoryMetric,
          PrefetchHooks Function()
        > {
  $$RespiratoryMetricsTableTableManager(
    _$AppDatabase db,
    $RespiratoryMetricsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RespiratoryMetricsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RespiratoryMetricsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RespiratoryMetricsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> ts = const Value.absent(),
                Value<double?> bloodOxygen = const Value.absent(),
                Value<double?> respiratoryRate = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => RespiratoryMetricsCompanion(
                id: id,
                ts: ts,
                bloodOxygen: bloodOxygen,
                respiratoryRate: respiratoryRate,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime ts,
                Value<double?> bloodOxygen = const Value.absent(),
                Value<double?> respiratoryRate = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => RespiratoryMetricsCompanion.insert(
                id: id,
                ts: ts,
                bloodOxygen: bloodOxygen,
                respiratoryRate: respiratoryRate,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RespiratoryMetricsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RespiratoryMetricsTable,
      RespiratoryMetric,
      $$RespiratoryMetricsTableFilterComposer,
      $$RespiratoryMetricsTableOrderingComposer,
      $$RespiratoryMetricsTableAnnotationComposer,
      $$RespiratoryMetricsTableCreateCompanionBuilder,
      $$RespiratoryMetricsTableUpdateCompanionBuilder,
      (
        RespiratoryMetric,
        BaseReferences<
          _$AppDatabase,
          $RespiratoryMetricsTable,
          RespiratoryMetric
        >,
      ),
      RespiratoryMetric,
      PrefetchHooks Function()
    >;
typedef $$BodyTemperatureTableCreateCompanionBuilder =
    BodyTemperatureCompanion Function({
      Value<int> id,
      required DateTime ts,
      required double temperature,
      Value<String?> source,
    });
typedef $$BodyTemperatureTableUpdateCompanionBuilder =
    BodyTemperatureCompanion Function({
      Value<int> id,
      Value<DateTime> ts,
      Value<double> temperature,
      Value<String?> source,
    });

class $$BodyTemperatureTableFilterComposer
    extends Composer<_$AppDatabase, $BodyTemperatureTable> {
  $$BodyTemperatureTableFilterComposer({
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

  ColumnFilters<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get temperature => $composableBuilder(
    column: $table.temperature,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BodyTemperatureTableOrderingComposer
    extends Composer<_$AppDatabase, $BodyTemperatureTable> {
  $$BodyTemperatureTableOrderingComposer({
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

  ColumnOrderings<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get temperature => $composableBuilder(
    column: $table.temperature,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BodyTemperatureTableAnnotationComposer
    extends Composer<_$AppDatabase, $BodyTemperatureTable> {
  $$BodyTemperatureTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get ts =>
      $composableBuilder(column: $table.ts, builder: (column) => column);

  GeneratedColumn<double> get temperature => $composableBuilder(
    column: $table.temperature,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$BodyTemperatureTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BodyTemperatureTable,
          BodyTemperatureData,
          $$BodyTemperatureTableFilterComposer,
          $$BodyTemperatureTableOrderingComposer,
          $$BodyTemperatureTableAnnotationComposer,
          $$BodyTemperatureTableCreateCompanionBuilder,
          $$BodyTemperatureTableUpdateCompanionBuilder,
          (
            BodyTemperatureData,
            BaseReferences<
              _$AppDatabase,
              $BodyTemperatureTable,
              BodyTemperatureData
            >,
          ),
          BodyTemperatureData,
          PrefetchHooks Function()
        > {
  $$BodyTemperatureTableTableManager(
    _$AppDatabase db,
    $BodyTemperatureTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BodyTemperatureTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BodyTemperatureTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BodyTemperatureTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> ts = const Value.absent(),
                Value<double> temperature = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => BodyTemperatureCompanion(
                id: id,
                ts: ts,
                temperature: temperature,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime ts,
                required double temperature,
                Value<String?> source = const Value.absent(),
              }) => BodyTemperatureCompanion.insert(
                id: id,
                ts: ts,
                temperature: temperature,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BodyTemperatureTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BodyTemperatureTable,
      BodyTemperatureData,
      $$BodyTemperatureTableFilterComposer,
      $$BodyTemperatureTableOrderingComposer,
      $$BodyTemperatureTableAnnotationComposer,
      $$BodyTemperatureTableCreateCompanionBuilder,
      $$BodyTemperatureTableUpdateCompanionBuilder,
      (
        BodyTemperatureData,
        BaseReferences<
          _$AppDatabase,
          $BodyTemperatureTable,
          BodyTemperatureData
        >,
      ),
      BodyTemperatureData,
      PrefetchHooks Function()
    >;
typedef $$HrvMetricsTableCreateCompanionBuilder =
    HrvMetricsCompanion Function({
      Value<int> id,
      required DateTime ts,
      Value<double?> rmssd,
      Value<double?> sdnn,
      Value<String?> source,
    });
typedef $$HrvMetricsTableUpdateCompanionBuilder =
    HrvMetricsCompanion Function({
      Value<int> id,
      Value<DateTime> ts,
      Value<double?> rmssd,
      Value<double?> sdnn,
      Value<String?> source,
    });

class $$HrvMetricsTableFilterComposer
    extends Composer<_$AppDatabase, $HrvMetricsTable> {
  $$HrvMetricsTableFilterComposer({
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

  ColumnFilters<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rmssd => $composableBuilder(
    column: $table.rmssd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sdnn => $composableBuilder(
    column: $table.sdnn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HrvMetricsTableOrderingComposer
    extends Composer<_$AppDatabase, $HrvMetricsTable> {
  $$HrvMetricsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rmssd => $composableBuilder(
    column: $table.rmssd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sdnn => $composableBuilder(
    column: $table.sdnn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HrvMetricsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HrvMetricsTable> {
  $$HrvMetricsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get ts =>
      $composableBuilder(column: $table.ts, builder: (column) => column);

  GeneratedColumn<double> get rmssd =>
      $composableBuilder(column: $table.rmssd, builder: (column) => column);

  GeneratedColumn<double> get sdnn =>
      $composableBuilder(column: $table.sdnn, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$HrvMetricsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HrvMetricsTable,
          HrvMetric,
          $$HrvMetricsTableFilterComposer,
          $$HrvMetricsTableOrderingComposer,
          $$HrvMetricsTableAnnotationComposer,
          $$HrvMetricsTableCreateCompanionBuilder,
          $$HrvMetricsTableUpdateCompanionBuilder,
          (
            HrvMetric,
            BaseReferences<_$AppDatabase, $HrvMetricsTable, HrvMetric>,
          ),
          HrvMetric,
          PrefetchHooks Function()
        > {
  $$HrvMetricsTableTableManager(_$AppDatabase db, $HrvMetricsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HrvMetricsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HrvMetricsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HrvMetricsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> ts = const Value.absent(),
                Value<double?> rmssd = const Value.absent(),
                Value<double?> sdnn = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => HrvMetricsCompanion(
                id: id,
                ts: ts,
                rmssd: rmssd,
                sdnn: sdnn,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime ts,
                Value<double?> rmssd = const Value.absent(),
                Value<double?> sdnn = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => HrvMetricsCompanion.insert(
                id: id,
                ts: ts,
                rmssd: rmssd,
                sdnn: sdnn,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HrvMetricsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HrvMetricsTable,
      HrvMetric,
      $$HrvMetricsTableFilterComposer,
      $$HrvMetricsTableOrderingComposer,
      $$HrvMetricsTableAnnotationComposer,
      $$HrvMetricsTableCreateCompanionBuilder,
      $$HrvMetricsTableUpdateCompanionBuilder,
      (HrvMetric, BaseReferences<_$AppDatabase, $HrvMetricsTable, HrvMetric>),
      HrvMetric,
      PrefetchHooks Function()
    >;
typedef $$FitnessMetricsTableCreateCompanionBuilder =
    FitnessMetricsCompanion Function({
      Value<int> ymd,
      Value<double?> vo2Max,
      Value<int?> restingHeartRate,
      Value<int?> walkingHeartRate,
      Value<double?> walkingSpeed,
      Value<int?> flightsClimbed,
      Value<int?> exerciseMinutes,
      Value<String?> source,
    });
typedef $$FitnessMetricsTableUpdateCompanionBuilder =
    FitnessMetricsCompanion Function({
      Value<int> ymd,
      Value<double?> vo2Max,
      Value<int?> restingHeartRate,
      Value<int?> walkingHeartRate,
      Value<double?> walkingSpeed,
      Value<int?> flightsClimbed,
      Value<int?> exerciseMinutes,
      Value<String?> source,
    });

class $$FitnessMetricsTableFilterComposer
    extends Composer<_$AppDatabase, $FitnessMetricsTable> {
  $$FitnessMetricsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vo2Max => $composableBuilder(
    column: $table.vo2Max,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get restingHeartRate => $composableBuilder(
    column: $table.restingHeartRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get walkingHeartRate => $composableBuilder(
    column: $table.walkingHeartRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get walkingSpeed => $composableBuilder(
    column: $table.walkingSpeed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get flightsClimbed => $composableBuilder(
    column: $table.flightsClimbed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get exerciseMinutes => $composableBuilder(
    column: $table.exerciseMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FitnessMetricsTableOrderingComposer
    extends Composer<_$AppDatabase, $FitnessMetricsTable> {
  $$FitnessMetricsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vo2Max => $composableBuilder(
    column: $table.vo2Max,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get restingHeartRate => $composableBuilder(
    column: $table.restingHeartRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get walkingHeartRate => $composableBuilder(
    column: $table.walkingHeartRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get walkingSpeed => $composableBuilder(
    column: $table.walkingSpeed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get flightsClimbed => $composableBuilder(
    column: $table.flightsClimbed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get exerciseMinutes => $composableBuilder(
    column: $table.exerciseMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FitnessMetricsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FitnessMetricsTable> {
  $$FitnessMetricsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ymd =>
      $composableBuilder(column: $table.ymd, builder: (column) => column);

  GeneratedColumn<double> get vo2Max =>
      $composableBuilder(column: $table.vo2Max, builder: (column) => column);

  GeneratedColumn<int> get restingHeartRate => $composableBuilder(
    column: $table.restingHeartRate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get walkingHeartRate => $composableBuilder(
    column: $table.walkingHeartRate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get walkingSpeed => $composableBuilder(
    column: $table.walkingSpeed,
    builder: (column) => column,
  );

  GeneratedColumn<int> get flightsClimbed => $composableBuilder(
    column: $table.flightsClimbed,
    builder: (column) => column,
  );

  GeneratedColumn<int> get exerciseMinutes => $composableBuilder(
    column: $table.exerciseMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$FitnessMetricsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FitnessMetricsTable,
          FitnessMetric,
          $$FitnessMetricsTableFilterComposer,
          $$FitnessMetricsTableOrderingComposer,
          $$FitnessMetricsTableAnnotationComposer,
          $$FitnessMetricsTableCreateCompanionBuilder,
          $$FitnessMetricsTableUpdateCompanionBuilder,
          (
            FitnessMetric,
            BaseReferences<_$AppDatabase, $FitnessMetricsTable, FitnessMetric>,
          ),
          FitnessMetric,
          PrefetchHooks Function()
        > {
  $$FitnessMetricsTableTableManager(
    _$AppDatabase db,
    $FitnessMetricsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FitnessMetricsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FitnessMetricsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FitnessMetricsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> ymd = const Value.absent(),
                Value<double?> vo2Max = const Value.absent(),
                Value<int?> restingHeartRate = const Value.absent(),
                Value<int?> walkingHeartRate = const Value.absent(),
                Value<double?> walkingSpeed = const Value.absent(),
                Value<int?> flightsClimbed = const Value.absent(),
                Value<int?> exerciseMinutes = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => FitnessMetricsCompanion(
                ymd: ymd,
                vo2Max: vo2Max,
                restingHeartRate: restingHeartRate,
                walkingHeartRate: walkingHeartRate,
                walkingSpeed: walkingSpeed,
                flightsClimbed: flightsClimbed,
                exerciseMinutes: exerciseMinutes,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> ymd = const Value.absent(),
                Value<double?> vo2Max = const Value.absent(),
                Value<int?> restingHeartRate = const Value.absent(),
                Value<int?> walkingHeartRate = const Value.absent(),
                Value<double?> walkingSpeed = const Value.absent(),
                Value<int?> flightsClimbed = const Value.absent(),
                Value<int?> exerciseMinutes = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => FitnessMetricsCompanion.insert(
                ymd: ymd,
                vo2Max: vo2Max,
                restingHeartRate: restingHeartRate,
                walkingHeartRate: walkingHeartRate,
                walkingSpeed: walkingSpeed,
                flightsClimbed: flightsClimbed,
                exerciseMinutes: exerciseMinutes,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FitnessMetricsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FitnessMetricsTable,
      FitnessMetric,
      $$FitnessMetricsTableFilterComposer,
      $$FitnessMetricsTableOrderingComposer,
      $$FitnessMetricsTableAnnotationComposer,
      $$FitnessMetricsTableCreateCompanionBuilder,
      $$FitnessMetricsTableUpdateCompanionBuilder,
      (
        FitnessMetric,
        BaseReferences<_$AppDatabase, $FitnessMetricsTable, FitnessMetric>,
      ),
      FitnessMetric,
      PrefetchHooks Function()
    >;
typedef $$NutritionMetricsTableCreateCompanionBuilder =
    NutritionMetricsCompanion Function({
      Value<int> ymd,
      Value<double?> waterIntake,
      Value<double?> caffeine,
      Value<double?> protein,
      Value<double?> carbs,
      Value<double?> fat,
      Value<double?> fiber,
      Value<double?> sugar,
      Value<double?> sodium,
      Value<int?> calories,
      Value<String?> source,
    });
typedef $$NutritionMetricsTableUpdateCompanionBuilder =
    NutritionMetricsCompanion Function({
      Value<int> ymd,
      Value<double?> waterIntake,
      Value<double?> caffeine,
      Value<double?> protein,
      Value<double?> carbs,
      Value<double?> fat,
      Value<double?> fiber,
      Value<double?> sugar,
      Value<double?> sodium,
      Value<int?> calories,
      Value<String?> source,
    });

class $$NutritionMetricsTableFilterComposer
    extends Composer<_$AppDatabase, $NutritionMetricsTable> {
  $$NutritionMetricsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get waterIntake => $composableBuilder(
    column: $table.waterIntake,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get caffeine => $composableBuilder(
    column: $table.caffeine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get protein => $composableBuilder(
    column: $table.protein,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbs => $composableBuilder(
    column: $table.carbs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fiber => $composableBuilder(
    column: $table.fiber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sugar => $composableBuilder(
    column: $table.sugar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sodium => $composableBuilder(
    column: $table.sodium,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get calories => $composableBuilder(
    column: $table.calories,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NutritionMetricsTableOrderingComposer
    extends Composer<_$AppDatabase, $NutritionMetricsTable> {
  $$NutritionMetricsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get waterIntake => $composableBuilder(
    column: $table.waterIntake,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get caffeine => $composableBuilder(
    column: $table.caffeine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get protein => $composableBuilder(
    column: $table.protein,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbs => $composableBuilder(
    column: $table.carbs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fiber => $composableBuilder(
    column: $table.fiber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sugar => $composableBuilder(
    column: $table.sugar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sodium => $composableBuilder(
    column: $table.sodium,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get calories => $composableBuilder(
    column: $table.calories,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NutritionMetricsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NutritionMetricsTable> {
  $$NutritionMetricsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ymd =>
      $composableBuilder(column: $table.ymd, builder: (column) => column);

  GeneratedColumn<double> get waterIntake => $composableBuilder(
    column: $table.waterIntake,
    builder: (column) => column,
  );

  GeneratedColumn<double> get caffeine =>
      $composableBuilder(column: $table.caffeine, builder: (column) => column);

  GeneratedColumn<double> get protein =>
      $composableBuilder(column: $table.protein, builder: (column) => column);

  GeneratedColumn<double> get carbs =>
      $composableBuilder(column: $table.carbs, builder: (column) => column);

  GeneratedColumn<double> get fat =>
      $composableBuilder(column: $table.fat, builder: (column) => column);

  GeneratedColumn<double> get fiber =>
      $composableBuilder(column: $table.fiber, builder: (column) => column);

  GeneratedColumn<double> get sugar =>
      $composableBuilder(column: $table.sugar, builder: (column) => column);

  GeneratedColumn<double> get sodium =>
      $composableBuilder(column: $table.sodium, builder: (column) => column);

  GeneratedColumn<int> get calories =>
      $composableBuilder(column: $table.calories, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$NutritionMetricsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NutritionMetricsTable,
          NutritionMetric,
          $$NutritionMetricsTableFilterComposer,
          $$NutritionMetricsTableOrderingComposer,
          $$NutritionMetricsTableAnnotationComposer,
          $$NutritionMetricsTableCreateCompanionBuilder,
          $$NutritionMetricsTableUpdateCompanionBuilder,
          (
            NutritionMetric,
            BaseReferences<
              _$AppDatabase,
              $NutritionMetricsTable,
              NutritionMetric
            >,
          ),
          NutritionMetric,
          PrefetchHooks Function()
        > {
  $$NutritionMetricsTableTableManager(
    _$AppDatabase db,
    $NutritionMetricsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NutritionMetricsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NutritionMetricsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NutritionMetricsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> ymd = const Value.absent(),
                Value<double?> waterIntake = const Value.absent(),
                Value<double?> caffeine = const Value.absent(),
                Value<double?> protein = const Value.absent(),
                Value<double?> carbs = const Value.absent(),
                Value<double?> fat = const Value.absent(),
                Value<double?> fiber = const Value.absent(),
                Value<double?> sugar = const Value.absent(),
                Value<double?> sodium = const Value.absent(),
                Value<int?> calories = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => NutritionMetricsCompanion(
                ymd: ymd,
                waterIntake: waterIntake,
                caffeine: caffeine,
                protein: protein,
                carbs: carbs,
                fat: fat,
                fiber: fiber,
                sugar: sugar,
                sodium: sodium,
                calories: calories,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> ymd = const Value.absent(),
                Value<double?> waterIntake = const Value.absent(),
                Value<double?> caffeine = const Value.absent(),
                Value<double?> protein = const Value.absent(),
                Value<double?> carbs = const Value.absent(),
                Value<double?> fat = const Value.absent(),
                Value<double?> fiber = const Value.absent(),
                Value<double?> sugar = const Value.absent(),
                Value<double?> sodium = const Value.absent(),
                Value<int?> calories = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => NutritionMetricsCompanion.insert(
                ymd: ymd,
                waterIntake: waterIntake,
                caffeine: caffeine,
                protein: protein,
                carbs: carbs,
                fat: fat,
                fiber: fiber,
                sugar: sugar,
                sodium: sodium,
                calories: calories,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NutritionMetricsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NutritionMetricsTable,
      NutritionMetric,
      $$NutritionMetricsTableFilterComposer,
      $$NutritionMetricsTableOrderingComposer,
      $$NutritionMetricsTableAnnotationComposer,
      $$NutritionMetricsTableCreateCompanionBuilder,
      $$NutritionMetricsTableUpdateCompanionBuilder,
      (
        NutritionMetric,
        BaseReferences<_$AppDatabase, $NutritionMetricsTable, NutritionMetric>,
      ),
      NutritionMetric,
      PrefetchHooks Function()
    >;
typedef $$MindfulnessMetricsTableCreateCompanionBuilder =
    MindfulnessMetricsCompanion Function({
      Value<int> ymd,
      Value<int?> mindfulnessMinutes,
      Value<int?> headacheMinutes,
      Value<String?> headacheSeverity,
      Value<String?> source,
    });
typedef $$MindfulnessMetricsTableUpdateCompanionBuilder =
    MindfulnessMetricsCompanion Function({
      Value<int> ymd,
      Value<int?> mindfulnessMinutes,
      Value<int?> headacheMinutes,
      Value<String?> headacheSeverity,
      Value<String?> source,
    });

class $$MindfulnessMetricsTableFilterComposer
    extends Composer<_$AppDatabase, $MindfulnessMetricsTable> {
  $$MindfulnessMetricsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mindfulnessMinutes => $composableBuilder(
    column: $table.mindfulnessMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get headacheMinutes => $composableBuilder(
    column: $table.headacheMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get headacheSeverity => $composableBuilder(
    column: $table.headacheSeverity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MindfulnessMetricsTableOrderingComposer
    extends Composer<_$AppDatabase, $MindfulnessMetricsTable> {
  $$MindfulnessMetricsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mindfulnessMinutes => $composableBuilder(
    column: $table.mindfulnessMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get headacheMinutes => $composableBuilder(
    column: $table.headacheMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get headacheSeverity => $composableBuilder(
    column: $table.headacheSeverity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MindfulnessMetricsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MindfulnessMetricsTable> {
  $$MindfulnessMetricsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ymd =>
      $composableBuilder(column: $table.ymd, builder: (column) => column);

  GeneratedColumn<int> get mindfulnessMinutes => $composableBuilder(
    column: $table.mindfulnessMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get headacheMinutes => $composableBuilder(
    column: $table.headacheMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get headacheSeverity => $composableBuilder(
    column: $table.headacheSeverity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$MindfulnessMetricsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MindfulnessMetricsTable,
          MindfulnessMetric,
          $$MindfulnessMetricsTableFilterComposer,
          $$MindfulnessMetricsTableOrderingComposer,
          $$MindfulnessMetricsTableAnnotationComposer,
          $$MindfulnessMetricsTableCreateCompanionBuilder,
          $$MindfulnessMetricsTableUpdateCompanionBuilder,
          (
            MindfulnessMetric,
            BaseReferences<
              _$AppDatabase,
              $MindfulnessMetricsTable,
              MindfulnessMetric
            >,
          ),
          MindfulnessMetric,
          PrefetchHooks Function()
        > {
  $$MindfulnessMetricsTableTableManager(
    _$AppDatabase db,
    $MindfulnessMetricsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MindfulnessMetricsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MindfulnessMetricsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MindfulnessMetricsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> ymd = const Value.absent(),
                Value<int?> mindfulnessMinutes = const Value.absent(),
                Value<int?> headacheMinutes = const Value.absent(),
                Value<String?> headacheSeverity = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => MindfulnessMetricsCompanion(
                ymd: ymd,
                mindfulnessMinutes: mindfulnessMinutes,
                headacheMinutes: headacheMinutes,
                headacheSeverity: headacheSeverity,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> ymd = const Value.absent(),
                Value<int?> mindfulnessMinutes = const Value.absent(),
                Value<int?> headacheMinutes = const Value.absent(),
                Value<String?> headacheSeverity = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => MindfulnessMetricsCompanion.insert(
                ymd: ymd,
                mindfulnessMinutes: mindfulnessMinutes,
                headacheMinutes: headacheMinutes,
                headacheSeverity: headacheSeverity,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MindfulnessMetricsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MindfulnessMetricsTable,
      MindfulnessMetric,
      $$MindfulnessMetricsTableFilterComposer,
      $$MindfulnessMetricsTableOrderingComposer,
      $$MindfulnessMetricsTableAnnotationComposer,
      $$MindfulnessMetricsTableCreateCompanionBuilder,
      $$MindfulnessMetricsTableUpdateCompanionBuilder,
      (
        MindfulnessMetric,
        BaseReferences<
          _$AppDatabase,
          $MindfulnessMetricsTable,
          MindfulnessMetric
        >,
      ),
      MindfulnessMetric,
      PrefetchHooks Function()
    >;
typedef $$WorkoutSessionsTableCreateCompanionBuilder =
    WorkoutSessionsCompanion Function({
      Value<int> id,
      required DateTime start,
      required DateTime end,
      required String workoutType,
      required int durationMinutes,
      Value<double?> distance,
      Value<double?> activeEnergyBurned,
      Value<int?> averageHeartRate,
      Value<int?> maxHeartRate,
      Value<String?> source,
    });
typedef $$WorkoutSessionsTableUpdateCompanionBuilder =
    WorkoutSessionsCompanion Function({
      Value<int> id,
      Value<DateTime> start,
      Value<DateTime> end,
      Value<String> workoutType,
      Value<int> durationMinutes,
      Value<double?> distance,
      Value<double?> activeEnergyBurned,
      Value<int?> averageHeartRate,
      Value<int?> maxHeartRate,
      Value<String?> source,
    });

class $$WorkoutSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableFilterComposer({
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

  ColumnFilters<DateTime> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get end => $composableBuilder(
    column: $table.end,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get workoutType => $composableBuilder(
    column: $table.workoutType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distance => $composableBuilder(
    column: $table.distance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get activeEnergyBurned => $composableBuilder(
    column: $table.activeEnergyBurned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get averageHeartRate => $composableBuilder(
    column: $table.averageHeartRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxHeartRate => $composableBuilder(
    column: $table.maxHeartRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WorkoutSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get end => $composableBuilder(
    column: $table.end,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get workoutType => $composableBuilder(
    column: $table.workoutType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distance => $composableBuilder(
    column: $table.distance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get activeEnergyBurned => $composableBuilder(
    column: $table.activeEnergyBurned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get averageHeartRate => $composableBuilder(
    column: $table.averageHeartRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxHeartRate => $composableBuilder(
    column: $table.maxHeartRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkoutSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get start =>
      $composableBuilder(column: $table.start, builder: (column) => column);

  GeneratedColumn<DateTime> get end =>
      $composableBuilder(column: $table.end, builder: (column) => column);

  GeneratedColumn<String> get workoutType => $composableBuilder(
    column: $table.workoutType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<double> get distance =>
      $composableBuilder(column: $table.distance, builder: (column) => column);

  GeneratedColumn<double> get activeEnergyBurned => $composableBuilder(
    column: $table.activeEnergyBurned,
    builder: (column) => column,
  );

  GeneratedColumn<int> get averageHeartRate => $composableBuilder(
    column: $table.averageHeartRate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxHeartRate => $composableBuilder(
    column: $table.maxHeartRate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$WorkoutSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutSessionsTable,
          WorkoutSession,
          $$WorkoutSessionsTableFilterComposer,
          $$WorkoutSessionsTableOrderingComposer,
          $$WorkoutSessionsTableAnnotationComposer,
          $$WorkoutSessionsTableCreateCompanionBuilder,
          $$WorkoutSessionsTableUpdateCompanionBuilder,
          (
            WorkoutSession,
            BaseReferences<
              _$AppDatabase,
              $WorkoutSessionsTable,
              WorkoutSession
            >,
          ),
          WorkoutSession,
          PrefetchHooks Function()
        > {
  $$WorkoutSessionsTableTableManager(
    _$AppDatabase db,
    $WorkoutSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> start = const Value.absent(),
                Value<DateTime> end = const Value.absent(),
                Value<String> workoutType = const Value.absent(),
                Value<int> durationMinutes = const Value.absent(),
                Value<double?> distance = const Value.absent(),
                Value<double?> activeEnergyBurned = const Value.absent(),
                Value<int?> averageHeartRate = const Value.absent(),
                Value<int?> maxHeartRate = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => WorkoutSessionsCompanion(
                id: id,
                start: start,
                end: end,
                workoutType: workoutType,
                durationMinutes: durationMinutes,
                distance: distance,
                activeEnergyBurned: activeEnergyBurned,
                averageHeartRate: averageHeartRate,
                maxHeartRate: maxHeartRate,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime start,
                required DateTime end,
                required String workoutType,
                required int durationMinutes,
                Value<double?> distance = const Value.absent(),
                Value<double?> activeEnergyBurned = const Value.absent(),
                Value<int?> averageHeartRate = const Value.absent(),
                Value<int?> maxHeartRate = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => WorkoutSessionsCompanion.insert(
                id: id,
                start: start,
                end: end,
                workoutType: workoutType,
                durationMinutes: durationMinutes,
                distance: distance,
                activeEnergyBurned: activeEnergyBurned,
                averageHeartRate: averageHeartRate,
                maxHeartRate: maxHeartRate,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WorkoutSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutSessionsTable,
      WorkoutSession,
      $$WorkoutSessionsTableFilterComposer,
      $$WorkoutSessionsTableOrderingComposer,
      $$WorkoutSessionsTableAnnotationComposer,
      $$WorkoutSessionsTableCreateCompanionBuilder,
      $$WorkoutSessionsTableUpdateCompanionBuilder,
      (
        WorkoutSession,
        BaseReferences<_$AppDatabase, $WorkoutSessionsTable, WorkoutSession>,
      ),
      WorkoutSession,
      PrefetchHooks Function()
    >;
typedef $$HealthReportsTableCreateCompanionBuilder =
    HealthReportsCompanion Function({
      required String id,
      required String type,
      required String category,
      required DateTime startDate,
      required DateTime endDate,
      required DateTime generatedAt,
      required String title,
      required String summary,
      required String insights,
      required String recommendations,
      required String keyMetrics,
      required String trends,
      required String data,
      Value<int> rowid,
    });
typedef $$HealthReportsTableUpdateCompanionBuilder =
    HealthReportsCompanion Function({
      Value<String> id,
      Value<String> type,
      Value<String> category,
      Value<DateTime> startDate,
      Value<DateTime> endDate,
      Value<DateTime> generatedAt,
      Value<String> title,
      Value<String> summary,
      Value<String> insights,
      Value<String> recommendations,
      Value<String> keyMetrics,
      Value<String> trends,
      Value<String> data,
      Value<int> rowid,
    });

class $$HealthReportsTableFilterComposer
    extends Composer<_$AppDatabase, $HealthReportsTable> {
  $$HealthReportsTableFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get insights => $composableBuilder(
    column: $table.insights,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recommendations => $composableBuilder(
    column: $table.recommendations,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keyMetrics => $composableBuilder(
    column: $table.keyMetrics,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trends => $composableBuilder(
    column: $table.trends,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HealthReportsTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthReportsTable> {
  $$HealthReportsTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get insights => $composableBuilder(
    column: $table.insights,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recommendations => $composableBuilder(
    column: $table.recommendations,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keyMetrics => $composableBuilder(
    column: $table.keyMetrics,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trends => $composableBuilder(
    column: $table.trends,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HealthReportsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthReportsTable> {
  $$HealthReportsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<String> get insights =>
      $composableBuilder(column: $table.insights, builder: (column) => column);

  GeneratedColumn<String> get recommendations => $composableBuilder(
    column: $table.recommendations,
    builder: (column) => column,
  );

  GeneratedColumn<String> get keyMetrics => $composableBuilder(
    column: $table.keyMetrics,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trends =>
      $composableBuilder(column: $table.trends, builder: (column) => column);

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);
}

class $$HealthReportsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HealthReportsTable,
          HealthReport,
          $$HealthReportsTableFilterComposer,
          $$HealthReportsTableOrderingComposer,
          $$HealthReportsTableAnnotationComposer,
          $$HealthReportsTableCreateCompanionBuilder,
          $$HealthReportsTableUpdateCompanionBuilder,
          (
            HealthReport,
            BaseReferences<_$AppDatabase, $HealthReportsTable, HealthReport>,
          ),
          HealthReport,
          PrefetchHooks Function()
        > {
  $$HealthReportsTableTableManager(_$AppDatabase db, $HealthReportsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthReportsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthReportsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthReportsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> endDate = const Value.absent(),
                Value<DateTime> generatedAt = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<String> insights = const Value.absent(),
                Value<String> recommendations = const Value.absent(),
                Value<String> keyMetrics = const Value.absent(),
                Value<String> trends = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HealthReportsCompanion(
                id: id,
                type: type,
                category: category,
                startDate: startDate,
                endDate: endDate,
                generatedAt: generatedAt,
                title: title,
                summary: summary,
                insights: insights,
                recommendations: recommendations,
                keyMetrics: keyMetrics,
                trends: trends,
                data: data,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String type,
                required String category,
                required DateTime startDate,
                required DateTime endDate,
                required DateTime generatedAt,
                required String title,
                required String summary,
                required String insights,
                required String recommendations,
                required String keyMetrics,
                required String trends,
                required String data,
                Value<int> rowid = const Value.absent(),
              }) => HealthReportsCompanion.insert(
                id: id,
                type: type,
                category: category,
                startDate: startDate,
                endDate: endDate,
                generatedAt: generatedAt,
                title: title,
                summary: summary,
                insights: insights,
                recommendations: recommendations,
                keyMetrics: keyMetrics,
                trends: trends,
                data: data,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HealthReportsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HealthReportsTable,
      HealthReport,
      $$HealthReportsTableFilterComposer,
      $$HealthReportsTableOrderingComposer,
      $$HealthReportsTableAnnotationComposer,
      $$HealthReportsTableCreateCompanionBuilder,
      $$HealthReportsTableUpdateCompanionBuilder,
      (
        HealthReport,
        BaseReferences<_$AppDatabase, $HealthReportsTable, HealthReport>,
      ),
      HealthReport,
      PrefetchHooks Function()
    >;
typedef $$AdvancedFeatureConfigsTableCreateCompanionBuilder =
    AdvancedFeatureConfigsCompanion Function({
      Value<int> id,
      required String featureId,
      Value<bool> enabled,
      Value<String?> config,
      Value<DateTime?> enabledAt,
      Value<DateTime?> lastUsedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$AdvancedFeatureConfigsTableUpdateCompanionBuilder =
    AdvancedFeatureConfigsCompanion Function({
      Value<int> id,
      Value<String> featureId,
      Value<bool> enabled,
      Value<String?> config,
      Value<DateTime?> enabledAt,
      Value<DateTime?> lastUsedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$AdvancedFeatureConfigsTableFilterComposer
    extends Composer<_$AppDatabase, $AdvancedFeatureConfigsTable> {
  $$AdvancedFeatureConfigsTableFilterComposer({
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

  ColumnFilters<String> get featureId => $composableBuilder(
    column: $table.featureId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get config => $composableBuilder(
    column: $table.config,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get enabledAt => $composableBuilder(
    column: $table.enabledAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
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
}

class $$AdvancedFeatureConfigsTableOrderingComposer
    extends Composer<_$AppDatabase, $AdvancedFeatureConfigsTable> {
  $$AdvancedFeatureConfigsTableOrderingComposer({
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

  ColumnOrderings<String> get featureId => $composableBuilder(
    column: $table.featureId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get config => $composableBuilder(
    column: $table.config,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get enabledAt => $composableBuilder(
    column: $table.enabledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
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
}

class $$AdvancedFeatureConfigsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AdvancedFeatureConfigsTable> {
  $$AdvancedFeatureConfigsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get featureId =>
      $composableBuilder(column: $table.featureId, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<String> get config =>
      $composableBuilder(column: $table.config, builder: (column) => column);

  GeneratedColumn<DateTime> get enabledAt =>
      $composableBuilder(column: $table.enabledAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AdvancedFeatureConfigsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AdvancedFeatureConfigsTable,
          AdvancedFeatureConfig,
          $$AdvancedFeatureConfigsTableFilterComposer,
          $$AdvancedFeatureConfigsTableOrderingComposer,
          $$AdvancedFeatureConfigsTableAnnotationComposer,
          $$AdvancedFeatureConfigsTableCreateCompanionBuilder,
          $$AdvancedFeatureConfigsTableUpdateCompanionBuilder,
          (
            AdvancedFeatureConfig,
            BaseReferences<
              _$AppDatabase,
              $AdvancedFeatureConfigsTable,
              AdvancedFeatureConfig
            >,
          ),
          AdvancedFeatureConfig,
          PrefetchHooks Function()
        > {
  $$AdvancedFeatureConfigsTableTableManager(
    _$AppDatabase db,
    $AdvancedFeatureConfigsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AdvancedFeatureConfigsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AdvancedFeatureConfigsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AdvancedFeatureConfigsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> featureId = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<String?> config = const Value.absent(),
                Value<DateTime?> enabledAt = const Value.absent(),
                Value<DateTime?> lastUsedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AdvancedFeatureConfigsCompanion(
                id: id,
                featureId: featureId,
                enabled: enabled,
                config: config,
                enabledAt: enabledAt,
                lastUsedAt: lastUsedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String featureId,
                Value<bool> enabled = const Value.absent(),
                Value<String?> config = const Value.absent(),
                Value<DateTime?> enabledAt = const Value.absent(),
                Value<DateTime?> lastUsedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AdvancedFeatureConfigsCompanion.insert(
                id: id,
                featureId: featureId,
                enabled: enabled,
                config: config,
                enabledAt: enabledAt,
                lastUsedAt: lastUsedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AdvancedFeatureConfigsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AdvancedFeatureConfigsTable,
      AdvancedFeatureConfig,
      $$AdvancedFeatureConfigsTableFilterComposer,
      $$AdvancedFeatureConfigsTableOrderingComposer,
      $$AdvancedFeatureConfigsTableAnnotationComposer,
      $$AdvancedFeatureConfigsTableCreateCompanionBuilder,
      $$AdvancedFeatureConfigsTableUpdateCompanionBuilder,
      (
        AdvancedFeatureConfig,
        BaseReferences<
          _$AppDatabase,
          $AdvancedFeatureConfigsTable,
          AdvancedFeatureConfig
        >,
      ),
      AdvancedFeatureConfig,
      PrefetchHooks Function()
    >;
typedef $$HealthGoalsTableCreateCompanionBuilder =
    HealthGoalsCompanion Function({
      Value<int> id,
      required String title,
      Value<String?> description,
      required String category,
      Value<String> goalType,
      Value<double?> targetValue,
      Value<String?> targetUnit,
      Value<double> currentValue,
      required DateTime startDate,
      Value<DateTime?> endDate,
      Value<String> status,
      Value<String> priority,
      Value<String?> reminderConfig,
      Value<String?> achievements,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$HealthGoalsTableUpdateCompanionBuilder =
    HealthGoalsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String?> description,
      Value<String> category,
      Value<String> goalType,
      Value<double?> targetValue,
      Value<String?> targetUnit,
      Value<double> currentValue,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<String> status,
      Value<String> priority,
      Value<String?> reminderConfig,
      Value<String?> achievements,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$HealthGoalsTableReferences
    extends BaseReferences<_$AppDatabase, $HealthGoalsTable, HealthGoal> {
  $$HealthGoalsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$GoalProgressEntriesTable, List<GoalProgress>>
  _goalProgressEntriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.goalProgressEntries,
        aliasName: $_aliasNameGenerator(
          db.healthGoals.id,
          db.goalProgressEntries.goalId,
        ),
      );

  $$GoalProgressEntriesTableProcessedTableManager get goalProgressEntriesRefs {
    final manager = $$GoalProgressEntriesTableTableManager(
      $_db,
      $_db.goalProgressEntries,
    ).filter((f) => f.goalId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _goalProgressEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HealthGoalsTableFilterComposer
    extends Composer<_$AppDatabase, $HealthGoalsTable> {
  $$HealthGoalsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goalType => $composableBuilder(
    column: $table.goalType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetValue => $composableBuilder(
    column: $table.targetValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetUnit => $composableBuilder(
    column: $table.targetUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderConfig => $composableBuilder(
    column: $table.reminderConfig,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get achievements => $composableBuilder(
    column: $table.achievements,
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

  Expression<bool> goalProgressEntriesRefs(
    Expression<bool> Function($$GoalProgressEntriesTableFilterComposer f) f,
  ) {
    final $$GoalProgressEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.goalProgressEntries,
      getReferencedColumn: (t) => t.goalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalProgressEntriesTableFilterComposer(
            $db: $db,
            $table: $db.goalProgressEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HealthGoalsTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthGoalsTable> {
  $$HealthGoalsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goalType => $composableBuilder(
    column: $table.goalType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetValue => $composableBuilder(
    column: $table.targetValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetUnit => $composableBuilder(
    column: $table.targetUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderConfig => $composableBuilder(
    column: $table.reminderConfig,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get achievements => $composableBuilder(
    column: $table.achievements,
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
}

class $$HealthGoalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthGoalsTable> {
  $$HealthGoalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get goalType =>
      $composableBuilder(column: $table.goalType, builder: (column) => column);

  GeneratedColumn<double> get targetValue => $composableBuilder(
    column: $table.targetValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetUnit => $composableBuilder(
    column: $table.targetUnit,
    builder: (column) => column,
  );

  GeneratedColumn<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get reminderConfig => $composableBuilder(
    column: $table.reminderConfig,
    builder: (column) => column,
  );

  GeneratedColumn<String> get achievements => $composableBuilder(
    column: $table.achievements,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> goalProgressEntriesRefs<T extends Object>(
    Expression<T> Function($$GoalProgressEntriesTableAnnotationComposer a) f,
  ) {
    final $$GoalProgressEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.goalProgressEntries,
          getReferencedColumn: (t) => t.goalId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GoalProgressEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.goalProgressEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$HealthGoalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HealthGoalsTable,
          HealthGoal,
          $$HealthGoalsTableFilterComposer,
          $$HealthGoalsTableOrderingComposer,
          $$HealthGoalsTableAnnotationComposer,
          $$HealthGoalsTableCreateCompanionBuilder,
          $$HealthGoalsTableUpdateCompanionBuilder,
          (HealthGoal, $$HealthGoalsTableReferences),
          HealthGoal,
          PrefetchHooks Function({bool goalProgressEntriesRefs})
        > {
  $$HealthGoalsTableTableManager(_$AppDatabase db, $HealthGoalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthGoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthGoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthGoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> goalType = const Value.absent(),
                Value<double?> targetValue = const Value.absent(),
                Value<String?> targetUnit = const Value.absent(),
                Value<double> currentValue = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<String?> reminderConfig = const Value.absent(),
                Value<String?> achievements = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => HealthGoalsCompanion(
                id: id,
                title: title,
                description: description,
                category: category,
                goalType: goalType,
                targetValue: targetValue,
                targetUnit: targetUnit,
                currentValue: currentValue,
                startDate: startDate,
                endDate: endDate,
                status: status,
                priority: priority,
                reminderConfig: reminderConfig,
                achievements: achievements,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                Value<String?> description = const Value.absent(),
                required String category,
                Value<String> goalType = const Value.absent(),
                Value<double?> targetValue = const Value.absent(),
                Value<String?> targetUnit = const Value.absent(),
                Value<double> currentValue = const Value.absent(),
                required DateTime startDate,
                Value<DateTime?> endDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<String?> reminderConfig = const Value.absent(),
                Value<String?> achievements = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => HealthGoalsCompanion.insert(
                id: id,
                title: title,
                description: description,
                category: category,
                goalType: goalType,
                targetValue: targetValue,
                targetUnit: targetUnit,
                currentValue: currentValue,
                startDate: startDate,
                endDate: endDate,
                status: status,
                priority: priority,
                reminderConfig: reminderConfig,
                achievements: achievements,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HealthGoalsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({goalProgressEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (goalProgressEntriesRefs) db.goalProgressEntries,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (goalProgressEntriesRefs)
                    await $_getPrefetchedData<
                      HealthGoal,
                      $HealthGoalsTable,
                      GoalProgress
                    >(
                      currentTable: table,
                      referencedTable: $$HealthGoalsTableReferences
                          ._goalProgressEntriesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$HealthGoalsTableReferences(
                            db,
                            table,
                            p0,
                          ).goalProgressEntriesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.goalId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$HealthGoalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HealthGoalsTable,
      HealthGoal,
      $$HealthGoalsTableFilterComposer,
      $$HealthGoalsTableOrderingComposer,
      $$HealthGoalsTableAnnotationComposer,
      $$HealthGoalsTableCreateCompanionBuilder,
      $$HealthGoalsTableUpdateCompanionBuilder,
      (HealthGoal, $$HealthGoalsTableReferences),
      HealthGoal,
      PrefetchHooks Function({bool goalProgressEntriesRefs})
    >;
typedef $$GoalProgressEntriesTableCreateCompanionBuilder =
    GoalProgressEntriesCompanion Function({
      required int goalId,
      required int ymd,
      required double value,
      Value<bool> achieved,
      Value<String?> notes,
      Value<String> source,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$GoalProgressEntriesTableUpdateCompanionBuilder =
    GoalProgressEntriesCompanion Function({
      Value<int> goalId,
      Value<int> ymd,
      Value<double> value,
      Value<bool> achieved,
      Value<String?> notes,
      Value<String> source,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$GoalProgressEntriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $GoalProgressEntriesTable, GoalProgress> {
  $$GoalProgressEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $HealthGoalsTable _goalIdTable(_$AppDatabase db) =>
      db.healthGoals.createAlias(
        $_aliasNameGenerator(db.goalProgressEntries.goalId, db.healthGoals.id),
      );

  $$HealthGoalsTableProcessedTableManager get goalId {
    final $_column = $_itemColumn<int>('goal_id')!;

    final manager = $$HealthGoalsTableTableManager(
      $_db,
      $_db.healthGoals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_goalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GoalProgressEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $GoalProgressEntriesTable> {
  $$GoalProgressEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get achieved => $composableBuilder(
    column: $table.achieved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$HealthGoalsTableFilterComposer get goalId {
    final $$HealthGoalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.goalId,
      referencedTable: $db.healthGoals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HealthGoalsTableFilterComposer(
            $db: $db,
            $table: $db.healthGoals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GoalProgressEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $GoalProgressEntriesTable> {
  $$GoalProgressEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ymd => $composableBuilder(
    column: $table.ymd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get achieved => $composableBuilder(
    column: $table.achieved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$HealthGoalsTableOrderingComposer get goalId {
    final $$HealthGoalsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.goalId,
      referencedTable: $db.healthGoals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HealthGoalsTableOrderingComposer(
            $db: $db,
            $table: $db.healthGoals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GoalProgressEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $GoalProgressEntriesTable> {
  $$GoalProgressEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ymd =>
      $composableBuilder(column: $table.ymd, builder: (column) => column);

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<bool> get achieved =>
      $composableBuilder(column: $table.achieved, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$HealthGoalsTableAnnotationComposer get goalId {
    final $$HealthGoalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.goalId,
      referencedTable: $db.healthGoals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HealthGoalsTableAnnotationComposer(
            $db: $db,
            $table: $db.healthGoals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GoalProgressEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GoalProgressEntriesTable,
          GoalProgress,
          $$GoalProgressEntriesTableFilterComposer,
          $$GoalProgressEntriesTableOrderingComposer,
          $$GoalProgressEntriesTableAnnotationComposer,
          $$GoalProgressEntriesTableCreateCompanionBuilder,
          $$GoalProgressEntriesTableUpdateCompanionBuilder,
          (GoalProgress, $$GoalProgressEntriesTableReferences),
          GoalProgress,
          PrefetchHooks Function({bool goalId})
        > {
  $$GoalProgressEntriesTableTableManager(
    _$AppDatabase db,
    $GoalProgressEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GoalProgressEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GoalProgressEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$GoalProgressEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> goalId = const Value.absent(),
                Value<int> ymd = const Value.absent(),
                Value<double> value = const Value.absent(),
                Value<bool> achieved = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GoalProgressEntriesCompanion(
                goalId: goalId,
                ymd: ymd,
                value: value,
                achieved: achieved,
                notes: notes,
                source: source,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int goalId,
                required int ymd,
                required double value,
                Value<bool> achieved = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GoalProgressEntriesCompanion.insert(
                goalId: goalId,
                ymd: ymd,
                value: value,
                achieved: achieved,
                notes: notes,
                source: source,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$GoalProgressEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({goalId = false}) {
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
                    if (goalId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.goalId,
                                referencedTable:
                                    $$GoalProgressEntriesTableReferences
                                        ._goalIdTable(db),
                                referencedColumn:
                                    $$GoalProgressEntriesTableReferences
                                        ._goalIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$GoalProgressEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GoalProgressEntriesTable,
      GoalProgress,
      $$GoalProgressEntriesTableFilterComposer,
      $$GoalProgressEntriesTableOrderingComposer,
      $$GoalProgressEntriesTableAnnotationComposer,
      $$GoalProgressEntriesTableCreateCompanionBuilder,
      $$GoalProgressEntriesTableUpdateCompanionBuilder,
      (GoalProgress, $$GoalProgressEntriesTableReferences),
      GoalProgress,
      PrefetchHooks Function({bool goalId})
    >;
typedef $$DataCollectionPromptsTableCreateCompanionBuilder =
    DataCollectionPromptsCompanion Function({
      Value<int> id,
      required String category,
      Value<bool> enabled,
      Value<String> frequency,
      Value<String?> preferredTimes,
      Value<DateTime?> lastPromptedAt,
      Value<DateTime?> lastDataEntryAt,
      Value<int> dismissCount,
      Value<String?> promptTemplates,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$DataCollectionPromptsTableUpdateCompanionBuilder =
    DataCollectionPromptsCompanion Function({
      Value<int> id,
      Value<String> category,
      Value<bool> enabled,
      Value<String> frequency,
      Value<String?> preferredTimes,
      Value<DateTime?> lastPromptedAt,
      Value<DateTime?> lastDataEntryAt,
      Value<int> dismissCount,
      Value<String?> promptTemplates,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$DataCollectionPromptsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $DataCollectionPromptsTable,
          DataCollectionPrompt
        > {
  $$DataCollectionPromptsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$PromptResponsesTable, List<PromptResponse>>
  _promptResponsesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.promptResponses,
    aliasName: $_aliasNameGenerator(
      db.dataCollectionPrompts.id,
      db.promptResponses.promptId,
    ),
  );

  $$PromptResponsesTableProcessedTableManager get promptResponsesRefs {
    final manager = $$PromptResponsesTableTableManager(
      $_db,
      $_db.promptResponses,
    ).filter((f) => f.promptId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _promptResponsesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DataCollectionPromptsTableFilterComposer
    extends Composer<_$AppDatabase, $DataCollectionPromptsTable> {
  $$DataCollectionPromptsTableFilterComposer({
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

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredTimes => $composableBuilder(
    column: $table.preferredTimes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastPromptedAt => $composableBuilder(
    column: $table.lastPromptedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastDataEntryAt => $composableBuilder(
    column: $table.lastDataEntryAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dismissCount => $composableBuilder(
    column: $table.dismissCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get promptTemplates => $composableBuilder(
    column: $table.promptTemplates,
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

  Expression<bool> promptResponsesRefs(
    Expression<bool> Function($$PromptResponsesTableFilterComposer f) f,
  ) {
    final $$PromptResponsesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.promptResponses,
      getReferencedColumn: (t) => t.promptId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PromptResponsesTableFilterComposer(
            $db: $db,
            $table: $db.promptResponses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DataCollectionPromptsTableOrderingComposer
    extends Composer<_$AppDatabase, $DataCollectionPromptsTable> {
  $$DataCollectionPromptsTableOrderingComposer({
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

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredTimes => $composableBuilder(
    column: $table.preferredTimes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastPromptedAt => $composableBuilder(
    column: $table.lastPromptedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastDataEntryAt => $composableBuilder(
    column: $table.lastDataEntryAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dismissCount => $composableBuilder(
    column: $table.dismissCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get promptTemplates => $composableBuilder(
    column: $table.promptTemplates,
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
}

class $$DataCollectionPromptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DataCollectionPromptsTable> {
  $$DataCollectionPromptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<String> get preferredTimes => $composableBuilder(
    column: $table.preferredTimes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastPromptedAt => $composableBuilder(
    column: $table.lastPromptedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastDataEntryAt => $composableBuilder(
    column: $table.lastDataEntryAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dismissCount => $composableBuilder(
    column: $table.dismissCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get promptTemplates => $composableBuilder(
    column: $table.promptTemplates,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> promptResponsesRefs<T extends Object>(
    Expression<T> Function($$PromptResponsesTableAnnotationComposer a) f,
  ) {
    final $$PromptResponsesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.promptResponses,
      getReferencedColumn: (t) => t.promptId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PromptResponsesTableAnnotationComposer(
            $db: $db,
            $table: $db.promptResponses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DataCollectionPromptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DataCollectionPromptsTable,
          DataCollectionPrompt,
          $$DataCollectionPromptsTableFilterComposer,
          $$DataCollectionPromptsTableOrderingComposer,
          $$DataCollectionPromptsTableAnnotationComposer,
          $$DataCollectionPromptsTableCreateCompanionBuilder,
          $$DataCollectionPromptsTableUpdateCompanionBuilder,
          (DataCollectionPrompt, $$DataCollectionPromptsTableReferences),
          DataCollectionPrompt,
          PrefetchHooks Function({bool promptResponsesRefs})
        > {
  $$DataCollectionPromptsTableTableManager(
    _$AppDatabase db,
    $DataCollectionPromptsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DataCollectionPromptsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$DataCollectionPromptsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DataCollectionPromptsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<String> frequency = const Value.absent(),
                Value<String?> preferredTimes = const Value.absent(),
                Value<DateTime?> lastPromptedAt = const Value.absent(),
                Value<DateTime?> lastDataEntryAt = const Value.absent(),
                Value<int> dismissCount = const Value.absent(),
                Value<String?> promptTemplates = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => DataCollectionPromptsCompanion(
                id: id,
                category: category,
                enabled: enabled,
                frequency: frequency,
                preferredTimes: preferredTimes,
                lastPromptedAt: lastPromptedAt,
                lastDataEntryAt: lastDataEntryAt,
                dismissCount: dismissCount,
                promptTemplates: promptTemplates,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String category,
                Value<bool> enabled = const Value.absent(),
                Value<String> frequency = const Value.absent(),
                Value<String?> preferredTimes = const Value.absent(),
                Value<DateTime?> lastPromptedAt = const Value.absent(),
                Value<DateTime?> lastDataEntryAt = const Value.absent(),
                Value<int> dismissCount = const Value.absent(),
                Value<String?> promptTemplates = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => DataCollectionPromptsCompanion.insert(
                id: id,
                category: category,
                enabled: enabled,
                frequency: frequency,
                preferredTimes: preferredTimes,
                lastPromptedAt: lastPromptedAt,
                lastDataEntryAt: lastDataEntryAt,
                dismissCount: dismissCount,
                promptTemplates: promptTemplates,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DataCollectionPromptsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({promptResponsesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (promptResponsesRefs) db.promptResponses,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (promptResponsesRefs)
                    await $_getPrefetchedData<
                      DataCollectionPrompt,
                      $DataCollectionPromptsTable,
                      PromptResponse
                    >(
                      currentTable: table,
                      referencedTable: $$DataCollectionPromptsTableReferences
                          ._promptResponsesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$DataCollectionPromptsTableReferences(
                            db,
                            table,
                            p0,
                          ).promptResponsesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.promptId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$DataCollectionPromptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DataCollectionPromptsTable,
      DataCollectionPrompt,
      $$DataCollectionPromptsTableFilterComposer,
      $$DataCollectionPromptsTableOrderingComposer,
      $$DataCollectionPromptsTableAnnotationComposer,
      $$DataCollectionPromptsTableCreateCompanionBuilder,
      $$DataCollectionPromptsTableUpdateCompanionBuilder,
      (DataCollectionPrompt, $$DataCollectionPromptsTableReferences),
      DataCollectionPrompt,
      PrefetchHooks Function({bool promptResponsesRefs})
    >;
typedef $$PromptResponsesTableCreateCompanionBuilder =
    PromptResponsesCompanion Function({
      Value<int> id,
      required int promptId,
      required DateTime promptedAt,
      required String response,
      Value<double?> enteredValue,
      Value<String?> entryMethod,
      Value<int?> responseTimeSeconds,
      Value<DateTime> createdAt,
    });
typedef $$PromptResponsesTableUpdateCompanionBuilder =
    PromptResponsesCompanion Function({
      Value<int> id,
      Value<int> promptId,
      Value<DateTime> promptedAt,
      Value<String> response,
      Value<double?> enteredValue,
      Value<String?> entryMethod,
      Value<int?> responseTimeSeconds,
      Value<DateTime> createdAt,
    });

final class $$PromptResponsesTableReferences
    extends
        BaseReferences<_$AppDatabase, $PromptResponsesTable, PromptResponse> {
  $$PromptResponsesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DataCollectionPromptsTable _promptIdTable(_$AppDatabase db) =>
      db.dataCollectionPrompts.createAlias(
        $_aliasNameGenerator(
          db.promptResponses.promptId,
          db.dataCollectionPrompts.id,
        ),
      );

  $$DataCollectionPromptsTableProcessedTableManager get promptId {
    final $_column = $_itemColumn<int>('prompt_id')!;

    final manager = $$DataCollectionPromptsTableTableManager(
      $_db,
      $_db.dataCollectionPrompts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_promptIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PromptResponsesTableFilterComposer
    extends Composer<_$AppDatabase, $PromptResponsesTable> {
  $$PromptResponsesTableFilterComposer({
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

  ColumnFilters<DateTime> get promptedAt => $composableBuilder(
    column: $table.promptedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get response => $composableBuilder(
    column: $table.response,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get enteredValue => $composableBuilder(
    column: $table.enteredValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryMethod => $composableBuilder(
    column: $table.entryMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get responseTimeSeconds => $composableBuilder(
    column: $table.responseTimeSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$DataCollectionPromptsTableFilterComposer get promptId {
    final $$DataCollectionPromptsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.promptId,
          referencedTable: $db.dataCollectionPrompts,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DataCollectionPromptsTableFilterComposer(
                $db: $db,
                $table: $db.dataCollectionPrompts,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PromptResponsesTableOrderingComposer
    extends Composer<_$AppDatabase, $PromptResponsesTable> {
  $$PromptResponsesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get promptedAt => $composableBuilder(
    column: $table.promptedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get response => $composableBuilder(
    column: $table.response,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get enteredValue => $composableBuilder(
    column: $table.enteredValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryMethod => $composableBuilder(
    column: $table.entryMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get responseTimeSeconds => $composableBuilder(
    column: $table.responseTimeSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$DataCollectionPromptsTableOrderingComposer get promptId {
    final $$DataCollectionPromptsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.promptId,
          referencedTable: $db.dataCollectionPrompts,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DataCollectionPromptsTableOrderingComposer(
                $db: $db,
                $table: $db.dataCollectionPrompts,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PromptResponsesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PromptResponsesTable> {
  $$PromptResponsesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get promptedAt => $composableBuilder(
    column: $table.promptedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get response =>
      $composableBuilder(column: $table.response, builder: (column) => column);

  GeneratedColumn<double> get enteredValue => $composableBuilder(
    column: $table.enteredValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entryMethod => $composableBuilder(
    column: $table.entryMethod,
    builder: (column) => column,
  );

  GeneratedColumn<int> get responseTimeSeconds => $composableBuilder(
    column: $table.responseTimeSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$DataCollectionPromptsTableAnnotationComposer get promptId {
    final $$DataCollectionPromptsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.promptId,
          referencedTable: $db.dataCollectionPrompts,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DataCollectionPromptsTableAnnotationComposer(
                $db: $db,
                $table: $db.dataCollectionPrompts,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PromptResponsesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PromptResponsesTable,
          PromptResponse,
          $$PromptResponsesTableFilterComposer,
          $$PromptResponsesTableOrderingComposer,
          $$PromptResponsesTableAnnotationComposer,
          $$PromptResponsesTableCreateCompanionBuilder,
          $$PromptResponsesTableUpdateCompanionBuilder,
          (PromptResponse, $$PromptResponsesTableReferences),
          PromptResponse,
          PrefetchHooks Function({bool promptId})
        > {
  $$PromptResponsesTableTableManager(
    _$AppDatabase db,
    $PromptResponsesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PromptResponsesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PromptResponsesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PromptResponsesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> promptId = const Value.absent(),
                Value<DateTime> promptedAt = const Value.absent(),
                Value<String> response = const Value.absent(),
                Value<double?> enteredValue = const Value.absent(),
                Value<String?> entryMethod = const Value.absent(),
                Value<int?> responseTimeSeconds = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => PromptResponsesCompanion(
                id: id,
                promptId: promptId,
                promptedAt: promptedAt,
                response: response,
                enteredValue: enteredValue,
                entryMethod: entryMethod,
                responseTimeSeconds: responseTimeSeconds,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int promptId,
                required DateTime promptedAt,
                required String response,
                Value<double?> enteredValue = const Value.absent(),
                Value<String?> entryMethod = const Value.absent(),
                Value<int?> responseTimeSeconds = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => PromptResponsesCompanion.insert(
                id: id,
                promptId: promptId,
                promptedAt: promptedAt,
                response: response,
                enteredValue: enteredValue,
                entryMethod: entryMethod,
                responseTimeSeconds: responseTimeSeconds,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PromptResponsesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({promptId = false}) {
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
                    if (promptId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.promptId,
                                referencedTable:
                                    $$PromptResponsesTableReferences
                                        ._promptIdTable(db),
                                referencedColumn:
                                    $$PromptResponsesTableReferences
                                        ._promptIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$PromptResponsesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PromptResponsesTable,
      PromptResponse,
      $$PromptResponsesTableFilterComposer,
      $$PromptResponsesTableOrderingComposer,
      $$PromptResponsesTableAnnotationComposer,
      $$PromptResponsesTableCreateCompanionBuilder,
      $$PromptResponsesTableUpdateCompanionBuilder,
      (PromptResponse, $$PromptResponsesTableReferences),
      PromptResponse,
      PrefetchHooks Function({bool promptId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SupplementsTableTableManager get supplements =>
      $$SupplementsTableTableManager(_db, _db.supplements);
  $$ExperimentsTableTableManager get experiments =>
      $$ExperimentsTableTableManager(_db, _db.experiments);
  $$ExperimentLogsTableTableManager get experimentLogs =>
      $$ExperimentLogsTableTableManager(_db, _db.experimentLogs);
  $$ExperimentCorrelationsTableTableManager get experimentCorrelations =>
      $$ExperimentCorrelationsTableTableManager(
        _db,
        _db.experimentCorrelations,
      );
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$HealthSyncsTableTableManager get healthSyncs =>
      $$HealthSyncsTableTableManager(_db, _db.healthSyncs);
  $$DailyStepsTableTableManager get dailySteps =>
      $$DailyStepsTableTableManager(_db, _db.dailySteps);
  $$ActiveEnergyDailyTableTableManager get activeEnergyDaily =>
      $$ActiveEnergyDailyTableTableManager(_db, _db.activeEnergyDaily);
  $$DistanceDailyTableTableManager get distanceDaily =>
      $$DistanceDailyTableTableManager(_db, _db.distanceDaily);
  $$HrSamplesTableTableManager get hrSamples =>
      $$HrSamplesTableTableManager(_db, _db.hrSamples);
  $$SleepSessionsTableTableManager get sleepSessions =>
      $$SleepSessionsTableTableManager(_db, _db.sleepSessions);
  $$BodyMetricsTableTableManager get bodyMetrics =>
      $$BodyMetricsTableTableManager(_db, _db.bodyMetrics);
  $$BloodPressureTableTableManager get bloodPressure =>
      $$BloodPressureTableTableManager(_db, _db.bloodPressure);
  $$BloodGlucoseTableTableManager get bloodGlucose =>
      $$BloodGlucoseTableTableManager(_db, _db.bloodGlucose);
  $$RespiratoryMetricsTableTableManager get respiratoryMetrics =>
      $$RespiratoryMetricsTableTableManager(_db, _db.respiratoryMetrics);
  $$BodyTemperatureTableTableManager get bodyTemperature =>
      $$BodyTemperatureTableTableManager(_db, _db.bodyTemperature);
  $$HrvMetricsTableTableManager get hrvMetrics =>
      $$HrvMetricsTableTableManager(_db, _db.hrvMetrics);
  $$FitnessMetricsTableTableManager get fitnessMetrics =>
      $$FitnessMetricsTableTableManager(_db, _db.fitnessMetrics);
  $$NutritionMetricsTableTableManager get nutritionMetrics =>
      $$NutritionMetricsTableTableManager(_db, _db.nutritionMetrics);
  $$MindfulnessMetricsTableTableManager get mindfulnessMetrics =>
      $$MindfulnessMetricsTableTableManager(_db, _db.mindfulnessMetrics);
  $$WorkoutSessionsTableTableManager get workoutSessions =>
      $$WorkoutSessionsTableTableManager(_db, _db.workoutSessions);
  $$HealthReportsTableTableManager get healthReports =>
      $$HealthReportsTableTableManager(_db, _db.healthReports);
  $$AdvancedFeatureConfigsTableTableManager get advancedFeatureConfigs =>
      $$AdvancedFeatureConfigsTableTableManager(
        _db,
        _db.advancedFeatureConfigs,
      );
  $$HealthGoalsTableTableManager get healthGoals =>
      $$HealthGoalsTableTableManager(_db, _db.healthGoals);
  $$GoalProgressEntriesTableTableManager get goalProgressEntries =>
      $$GoalProgressEntriesTableTableManager(_db, _db.goalProgressEntries);
  $$DataCollectionPromptsTableTableManager get dataCollectionPrompts =>
      $$DataCollectionPromptsTableTableManager(_db, _db.dataCollectionPrompts);
  $$PromptResponsesTableTableManager get promptResponses =>
      $$PromptResponsesTableTableManager(_db, _db.promptResponses);
}

mixin _$SupplementDaoMixin on DatabaseAccessor<AppDatabase> {
  $SupplementsTable get supplements => attachedDatabase.supplements;
}
mixin _$ExperimentLogDaoMixin on DatabaseAccessor<AppDatabase> {
  $ExperimentsTable get experiments => attachedDatabase.experiments;
  $ExperimentLogsTable get experimentLogs => attachedDatabase.experimentLogs;
}
mixin _$UserProfileDaoMixin on DatabaseAccessor<AppDatabase> {
  $UserProfilesTable get userProfiles => attachedDatabase.userProfiles;
}
mixin _$HealthDaoMixin on DatabaseAccessor<AppDatabase> {
  $HealthSyncsTable get healthSyncs => attachedDatabase.healthSyncs;
  $DailyStepsTable get dailySteps => attachedDatabase.dailySteps;
  $ActiveEnergyDailyTable get activeEnergyDaily =>
      attachedDatabase.activeEnergyDaily;
  $DistanceDailyTable get distanceDaily => attachedDatabase.distanceDaily;
  $HrSamplesTable get hrSamples => attachedDatabase.hrSamples;
  $SleepSessionsTable get sleepSessions => attachedDatabase.sleepSessions;
  $BodyMetricsTable get bodyMetrics => attachedDatabase.bodyMetrics;
  $BloodPressureTable get bloodPressure => attachedDatabase.bloodPressure;
  $BloodGlucoseTable get bloodGlucose => attachedDatabase.bloodGlucose;
  $RespiratoryMetricsTable get respiratoryMetrics =>
      attachedDatabase.respiratoryMetrics;
  $BodyTemperatureTable get bodyTemperature => attachedDatabase.bodyTemperature;
  $HrvMetricsTable get hrvMetrics => attachedDatabase.hrvMetrics;
  $FitnessMetricsTable get fitnessMetrics => attachedDatabase.fitnessMetrics;
  $NutritionMetricsTable get nutritionMetrics =>
      attachedDatabase.nutritionMetrics;
  $MindfulnessMetricsTable get mindfulnessMetrics =>
      attachedDatabase.mindfulnessMetrics;
  $WorkoutSessionsTable get workoutSessions => attachedDatabase.workoutSessions;
}
