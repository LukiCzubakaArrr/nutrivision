// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SettingsTableTable extends SettingsTable
    with TableInfo<$SettingsTableTable, SettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localeMeta = const VerificationMeta('locale');
  @override
  late final GeneratedColumn<String> locale = GeneratedColumn<String>(
    'locale',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _themeMeta = const VerificationMeta('theme');
  @override
  late final GeneratedColumn<String> theme = GeneratedColumn<String>(
    'theme',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _onboardingDoneMeta = const VerificationMeta(
    'onboardingDone',
  );
  @override
  late final GeneratedColumn<bool> onboardingDone = GeneratedColumn<bool>(
    'onboarding_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _kcalGoalMeta = const VerificationMeta(
    'kcalGoal',
  );
  @override
  late final GeneratedColumn<double> kcalGoal = GeneratedColumn<double>(
    'kcal_goal',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proteinGoalGMeta = const VerificationMeta(
    'proteinGoalG',
  );
  @override
  late final GeneratedColumn<double> proteinGoalG = GeneratedColumn<double>(
    'protein_goal_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fatGoalGMeta = const VerificationMeta(
    'fatGoalG',
  );
  @override
  late final GeneratedColumn<double> fatGoalG = GeneratedColumn<double>(
    'fat_goal_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _carbsGoalGMeta = const VerificationMeta(
    'carbsGoalG',
  );
  @override
  late final GeneratedColumn<double> carbsGoalG = GeneratedColumn<double>(
    'carbs_goal_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _waterGoalMlMeta = const VerificationMeta(
    'waterGoalMl',
  );
  @override
  late final GeneratedColumn<int> waterGoalMl = GeneratedColumn<int>(
    'water_goal_ml',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _aiConsentGrantedMeta = const VerificationMeta(
    'aiConsentGranted',
  );
  @override
  late final GeneratedColumn<bool> aiConsentGranted = GeneratedColumn<bool>(
    'ai_consent_granted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ai_consent_granted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _aiAttemptDayMeta = const VerificationMeta(
    'aiAttemptDay',
  );
  @override
  late final GeneratedColumn<String> aiAttemptDay = GeneratedColumn<String>(
    'ai_attempt_day',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _aiAttemptCountMeta = const VerificationMeta(
    'aiAttemptCount',
  );
  @override
  late final GeneratedColumn<int> aiAttemptCount = GeneratedColumn<int>(
    'ai_attempt_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _crashlyticsConsentGrantedMeta =
      const VerificationMeta('crashlyticsConsentGranted');
  @override
  late final GeneratedColumn<bool> crashlyticsConsentGranted =
      GeneratedColumn<bool>(
        'crashlytics_consent_granted',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("crashlytics_consent_granted" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    locale,
    theme,
    onboardingDone,
    kcalGoal,
    proteinGoalG,
    fatGoalG,
    carbsGoalG,
    waterGoalMl,
    aiConsentGranted,
    aiAttemptDay,
    aiAttemptCount,
    crashlyticsConsentGranted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('locale')) {
      context.handle(
        _localeMeta,
        locale.isAcceptableOrUnknown(data['locale']!, _localeMeta),
      );
    }
    if (data.containsKey('theme')) {
      context.handle(
        _themeMeta,
        theme.isAcceptableOrUnknown(data['theme']!, _themeMeta),
      );
    }
    if (data.containsKey('onboarding_done')) {
      context.handle(
        _onboardingDoneMeta,
        onboardingDone.isAcceptableOrUnknown(
          data['onboarding_done']!,
          _onboardingDoneMeta,
        ),
      );
    }
    if (data.containsKey('kcal_goal')) {
      context.handle(
        _kcalGoalMeta,
        kcalGoal.isAcceptableOrUnknown(data['kcal_goal']!, _kcalGoalMeta),
      );
    }
    if (data.containsKey('protein_goal_g')) {
      context.handle(
        _proteinGoalGMeta,
        proteinGoalG.isAcceptableOrUnknown(
          data['protein_goal_g']!,
          _proteinGoalGMeta,
        ),
      );
    }
    if (data.containsKey('fat_goal_g')) {
      context.handle(
        _fatGoalGMeta,
        fatGoalG.isAcceptableOrUnknown(data['fat_goal_g']!, _fatGoalGMeta),
      );
    }
    if (data.containsKey('carbs_goal_g')) {
      context.handle(
        _carbsGoalGMeta,
        carbsGoalG.isAcceptableOrUnknown(
          data['carbs_goal_g']!,
          _carbsGoalGMeta,
        ),
      );
    }
    if (data.containsKey('water_goal_ml')) {
      context.handle(
        _waterGoalMlMeta,
        waterGoalMl.isAcceptableOrUnknown(
          data['water_goal_ml']!,
          _waterGoalMlMeta,
        ),
      );
    }
    if (data.containsKey('ai_consent_granted')) {
      context.handle(
        _aiConsentGrantedMeta,
        aiConsentGranted.isAcceptableOrUnknown(
          data['ai_consent_granted']!,
          _aiConsentGrantedMeta,
        ),
      );
    }
    if (data.containsKey('ai_attempt_day')) {
      context.handle(
        _aiAttemptDayMeta,
        aiAttemptDay.isAcceptableOrUnknown(
          data['ai_attempt_day']!,
          _aiAttemptDayMeta,
        ),
      );
    }
    if (data.containsKey('ai_attempt_count')) {
      context.handle(
        _aiAttemptCountMeta,
        aiAttemptCount.isAcceptableOrUnknown(
          data['ai_attempt_count']!,
          _aiAttemptCountMeta,
        ),
      );
    }
    if (data.containsKey('crashlytics_consent_granted')) {
      context.handle(
        _crashlyticsConsentGrantedMeta,
        crashlyticsConsentGranted.isAcceptableOrUnknown(
          data['crashlytics_consent_granted']!,
          _crashlyticsConsentGrantedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingsRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      locale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}locale'],
      ),
      theme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme'],
      )!,
      onboardingDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_done'],
      )!,
      kcalGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal_goal'],
      ),
      proteinGoalG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_goal_g'],
      ),
      fatGoalG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_goal_g'],
      ),
      carbsGoalG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs_goal_g'],
      ),
      waterGoalMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}water_goal_ml'],
      ),
      aiConsentGranted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ai_consent_granted'],
      )!,
      aiAttemptDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ai_attempt_day'],
      ),
      aiAttemptCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ai_attempt_count'],
      )!,
      crashlyticsConsentGranted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}crashlytics_consent_granted'],
      )!,
    );
  }

  @override
  $SettingsTableTable createAlias(String alias) {
    return $SettingsTableTable(attachedDatabase, alias);
  }
}

class SettingsRow extends DataClass implements Insertable<SettingsRow> {
  final String id;
  final String? locale;
  final String theme;
  final bool onboardingDone;
  final double? kcalGoal;
  final double? proteinGoalG;
  final double? fatGoalG;
  final double? carbsGoalG;
  final int? waterGoalMl;
  final bool aiConsentGranted;
  final String? aiAttemptDay;
  final int aiAttemptCount;
  final bool crashlyticsConsentGranted;
  const SettingsRow({
    required this.id,
    this.locale,
    required this.theme,
    required this.onboardingDone,
    this.kcalGoal,
    this.proteinGoalG,
    this.fatGoalG,
    this.carbsGoalG,
    this.waterGoalMl,
    required this.aiConsentGranted,
    this.aiAttemptDay,
    required this.aiAttemptCount,
    required this.crashlyticsConsentGranted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || locale != null) {
      map['locale'] = Variable<String>(locale);
    }
    map['theme'] = Variable<String>(theme);
    map['onboarding_done'] = Variable<bool>(onboardingDone);
    if (!nullToAbsent || kcalGoal != null) {
      map['kcal_goal'] = Variable<double>(kcalGoal);
    }
    if (!nullToAbsent || proteinGoalG != null) {
      map['protein_goal_g'] = Variable<double>(proteinGoalG);
    }
    if (!nullToAbsent || fatGoalG != null) {
      map['fat_goal_g'] = Variable<double>(fatGoalG);
    }
    if (!nullToAbsent || carbsGoalG != null) {
      map['carbs_goal_g'] = Variable<double>(carbsGoalG);
    }
    if (!nullToAbsent || waterGoalMl != null) {
      map['water_goal_ml'] = Variable<int>(waterGoalMl);
    }
    map['ai_consent_granted'] = Variable<bool>(aiConsentGranted);
    if (!nullToAbsent || aiAttemptDay != null) {
      map['ai_attempt_day'] = Variable<String>(aiAttemptDay);
    }
    map['ai_attempt_count'] = Variable<int>(aiAttemptCount);
    map['crashlytics_consent_granted'] = Variable<bool>(
      crashlyticsConsentGranted,
    );
    return map;
  }

  SettingsTableCompanion toCompanion(bool nullToAbsent) {
    return SettingsTableCompanion(
      id: Value(id),
      locale: locale == null && nullToAbsent
          ? const Value.absent()
          : Value(locale),
      theme: Value(theme),
      onboardingDone: Value(onboardingDone),
      kcalGoal: kcalGoal == null && nullToAbsent
          ? const Value.absent()
          : Value(kcalGoal),
      proteinGoalG: proteinGoalG == null && nullToAbsent
          ? const Value.absent()
          : Value(proteinGoalG),
      fatGoalG: fatGoalG == null && nullToAbsent
          ? const Value.absent()
          : Value(fatGoalG),
      carbsGoalG: carbsGoalG == null && nullToAbsent
          ? const Value.absent()
          : Value(carbsGoalG),
      waterGoalMl: waterGoalMl == null && nullToAbsent
          ? const Value.absent()
          : Value(waterGoalMl),
      aiConsentGranted: Value(aiConsentGranted),
      aiAttemptDay: aiAttemptDay == null && nullToAbsent
          ? const Value.absent()
          : Value(aiAttemptDay),
      aiAttemptCount: Value(aiAttemptCount),
      crashlyticsConsentGranted: Value(crashlyticsConsentGranted),
    );
  }

  factory SettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingsRow(
      id: serializer.fromJson<String>(json['id']),
      locale: serializer.fromJson<String?>(json['locale']),
      theme: serializer.fromJson<String>(json['theme']),
      onboardingDone: serializer.fromJson<bool>(json['onboardingDone']),
      kcalGoal: serializer.fromJson<double?>(json['kcalGoal']),
      proteinGoalG: serializer.fromJson<double?>(json['proteinGoalG']),
      fatGoalG: serializer.fromJson<double?>(json['fatGoalG']),
      carbsGoalG: serializer.fromJson<double?>(json['carbsGoalG']),
      waterGoalMl: serializer.fromJson<int?>(json['waterGoalMl']),
      aiConsentGranted: serializer.fromJson<bool>(json['aiConsentGranted']),
      aiAttemptDay: serializer.fromJson<String?>(json['aiAttemptDay']),
      aiAttemptCount: serializer.fromJson<int>(json['aiAttemptCount']),
      crashlyticsConsentGranted: serializer.fromJson<bool>(
        json['crashlyticsConsentGranted'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'locale': serializer.toJson<String?>(locale),
      'theme': serializer.toJson<String>(theme),
      'onboardingDone': serializer.toJson<bool>(onboardingDone),
      'kcalGoal': serializer.toJson<double?>(kcalGoal),
      'proteinGoalG': serializer.toJson<double?>(proteinGoalG),
      'fatGoalG': serializer.toJson<double?>(fatGoalG),
      'carbsGoalG': serializer.toJson<double?>(carbsGoalG),
      'waterGoalMl': serializer.toJson<int?>(waterGoalMl),
      'aiConsentGranted': serializer.toJson<bool>(aiConsentGranted),
      'aiAttemptDay': serializer.toJson<String?>(aiAttemptDay),
      'aiAttemptCount': serializer.toJson<int>(aiAttemptCount),
      'crashlyticsConsentGranted': serializer.toJson<bool>(
        crashlyticsConsentGranted,
      ),
    };
  }

  SettingsRow copyWith({
    String? id,
    Value<String?> locale = const Value.absent(),
    String? theme,
    bool? onboardingDone,
    Value<double?> kcalGoal = const Value.absent(),
    Value<double?> proteinGoalG = const Value.absent(),
    Value<double?> fatGoalG = const Value.absent(),
    Value<double?> carbsGoalG = const Value.absent(),
    Value<int?> waterGoalMl = const Value.absent(),
    bool? aiConsentGranted,
    Value<String?> aiAttemptDay = const Value.absent(),
    int? aiAttemptCount,
    bool? crashlyticsConsentGranted,
  }) => SettingsRow(
    id: id ?? this.id,
    locale: locale.present ? locale.value : this.locale,
    theme: theme ?? this.theme,
    onboardingDone: onboardingDone ?? this.onboardingDone,
    kcalGoal: kcalGoal.present ? kcalGoal.value : this.kcalGoal,
    proteinGoalG: proteinGoalG.present ? proteinGoalG.value : this.proteinGoalG,
    fatGoalG: fatGoalG.present ? fatGoalG.value : this.fatGoalG,
    carbsGoalG: carbsGoalG.present ? carbsGoalG.value : this.carbsGoalG,
    waterGoalMl: waterGoalMl.present ? waterGoalMl.value : this.waterGoalMl,
    aiConsentGranted: aiConsentGranted ?? this.aiConsentGranted,
    aiAttemptDay: aiAttemptDay.present ? aiAttemptDay.value : this.aiAttemptDay,
    aiAttemptCount: aiAttemptCount ?? this.aiAttemptCount,
    crashlyticsConsentGranted:
        crashlyticsConsentGranted ?? this.crashlyticsConsentGranted,
  );
  SettingsRow copyWithCompanion(SettingsTableCompanion data) {
    return SettingsRow(
      id: data.id.present ? data.id.value : this.id,
      locale: data.locale.present ? data.locale.value : this.locale,
      theme: data.theme.present ? data.theme.value : this.theme,
      onboardingDone: data.onboardingDone.present
          ? data.onboardingDone.value
          : this.onboardingDone,
      kcalGoal: data.kcalGoal.present ? data.kcalGoal.value : this.kcalGoal,
      proteinGoalG: data.proteinGoalG.present
          ? data.proteinGoalG.value
          : this.proteinGoalG,
      fatGoalG: data.fatGoalG.present ? data.fatGoalG.value : this.fatGoalG,
      carbsGoalG: data.carbsGoalG.present
          ? data.carbsGoalG.value
          : this.carbsGoalG,
      waterGoalMl: data.waterGoalMl.present
          ? data.waterGoalMl.value
          : this.waterGoalMl,
      aiConsentGranted: data.aiConsentGranted.present
          ? data.aiConsentGranted.value
          : this.aiConsentGranted,
      aiAttemptDay: data.aiAttemptDay.present
          ? data.aiAttemptDay.value
          : this.aiAttemptDay,
      aiAttemptCount: data.aiAttemptCount.present
          ? data.aiAttemptCount.value
          : this.aiAttemptCount,
      crashlyticsConsentGranted: data.crashlyticsConsentGranted.present
          ? data.crashlyticsConsentGranted.value
          : this.crashlyticsConsentGranted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingsRow(')
          ..write('id: $id, ')
          ..write('locale: $locale, ')
          ..write('theme: $theme, ')
          ..write('onboardingDone: $onboardingDone, ')
          ..write('kcalGoal: $kcalGoal, ')
          ..write('proteinGoalG: $proteinGoalG, ')
          ..write('fatGoalG: $fatGoalG, ')
          ..write('carbsGoalG: $carbsGoalG, ')
          ..write('waterGoalMl: $waterGoalMl, ')
          ..write('aiConsentGranted: $aiConsentGranted, ')
          ..write('aiAttemptDay: $aiAttemptDay, ')
          ..write('aiAttemptCount: $aiAttemptCount, ')
          ..write('crashlyticsConsentGranted: $crashlyticsConsentGranted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    locale,
    theme,
    onboardingDone,
    kcalGoal,
    proteinGoalG,
    fatGoalG,
    carbsGoalG,
    waterGoalMl,
    aiConsentGranted,
    aiAttemptDay,
    aiAttemptCount,
    crashlyticsConsentGranted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingsRow &&
          other.id == this.id &&
          other.locale == this.locale &&
          other.theme == this.theme &&
          other.onboardingDone == this.onboardingDone &&
          other.kcalGoal == this.kcalGoal &&
          other.proteinGoalG == this.proteinGoalG &&
          other.fatGoalG == this.fatGoalG &&
          other.carbsGoalG == this.carbsGoalG &&
          other.waterGoalMl == this.waterGoalMl &&
          other.aiConsentGranted == this.aiConsentGranted &&
          other.aiAttemptDay == this.aiAttemptDay &&
          other.aiAttemptCount == this.aiAttemptCount &&
          other.crashlyticsConsentGranted == this.crashlyticsConsentGranted);
}

class SettingsTableCompanion extends UpdateCompanion<SettingsRow> {
  final Value<String> id;
  final Value<String?> locale;
  final Value<String> theme;
  final Value<bool> onboardingDone;
  final Value<double?> kcalGoal;
  final Value<double?> proteinGoalG;
  final Value<double?> fatGoalG;
  final Value<double?> carbsGoalG;
  final Value<int?> waterGoalMl;
  final Value<bool> aiConsentGranted;
  final Value<String?> aiAttemptDay;
  final Value<int> aiAttemptCount;
  final Value<bool> crashlyticsConsentGranted;
  final Value<int> rowid;
  const SettingsTableCompanion({
    this.id = const Value.absent(),
    this.locale = const Value.absent(),
    this.theme = const Value.absent(),
    this.onboardingDone = const Value.absent(),
    this.kcalGoal = const Value.absent(),
    this.proteinGoalG = const Value.absent(),
    this.fatGoalG = const Value.absent(),
    this.carbsGoalG = const Value.absent(),
    this.waterGoalMl = const Value.absent(),
    this.aiConsentGranted = const Value.absent(),
    this.aiAttemptDay = const Value.absent(),
    this.aiAttemptCount = const Value.absent(),
    this.crashlyticsConsentGranted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsTableCompanion.insert({
    required String id,
    this.locale = const Value.absent(),
    this.theme = const Value.absent(),
    this.onboardingDone = const Value.absent(),
    this.kcalGoal = const Value.absent(),
    this.proteinGoalG = const Value.absent(),
    this.fatGoalG = const Value.absent(),
    this.carbsGoalG = const Value.absent(),
    this.waterGoalMl = const Value.absent(),
    this.aiConsentGranted = const Value.absent(),
    this.aiAttemptDay = const Value.absent(),
    this.aiAttemptCount = const Value.absent(),
    this.crashlyticsConsentGranted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<SettingsRow> custom({
    Expression<String>? id,
    Expression<String>? locale,
    Expression<String>? theme,
    Expression<bool>? onboardingDone,
    Expression<double>? kcalGoal,
    Expression<double>? proteinGoalG,
    Expression<double>? fatGoalG,
    Expression<double>? carbsGoalG,
    Expression<int>? waterGoalMl,
    Expression<bool>? aiConsentGranted,
    Expression<String>? aiAttemptDay,
    Expression<int>? aiAttemptCount,
    Expression<bool>? crashlyticsConsentGranted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (locale != null) 'locale': locale,
      if (theme != null) 'theme': theme,
      if (onboardingDone != null) 'onboarding_done': onboardingDone,
      if (kcalGoal != null) 'kcal_goal': kcalGoal,
      if (proteinGoalG != null) 'protein_goal_g': proteinGoalG,
      if (fatGoalG != null) 'fat_goal_g': fatGoalG,
      if (carbsGoalG != null) 'carbs_goal_g': carbsGoalG,
      if (waterGoalMl != null) 'water_goal_ml': waterGoalMl,
      if (aiConsentGranted != null) 'ai_consent_granted': aiConsentGranted,
      if (aiAttemptDay != null) 'ai_attempt_day': aiAttemptDay,
      if (aiAttemptCount != null) 'ai_attempt_count': aiAttemptCount,
      if (crashlyticsConsentGranted != null)
        'crashlytics_consent_granted': crashlyticsConsentGranted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsTableCompanion copyWith({
    Value<String>? id,
    Value<String?>? locale,
    Value<String>? theme,
    Value<bool>? onboardingDone,
    Value<double?>? kcalGoal,
    Value<double?>? proteinGoalG,
    Value<double?>? fatGoalG,
    Value<double?>? carbsGoalG,
    Value<int?>? waterGoalMl,
    Value<bool>? aiConsentGranted,
    Value<String?>? aiAttemptDay,
    Value<int>? aiAttemptCount,
    Value<bool>? crashlyticsConsentGranted,
    Value<int>? rowid,
  }) {
    return SettingsTableCompanion(
      id: id ?? this.id,
      locale: locale ?? this.locale,
      theme: theme ?? this.theme,
      onboardingDone: onboardingDone ?? this.onboardingDone,
      kcalGoal: kcalGoal ?? this.kcalGoal,
      proteinGoalG: proteinGoalG ?? this.proteinGoalG,
      fatGoalG: fatGoalG ?? this.fatGoalG,
      carbsGoalG: carbsGoalG ?? this.carbsGoalG,
      waterGoalMl: waterGoalMl ?? this.waterGoalMl,
      aiConsentGranted: aiConsentGranted ?? this.aiConsentGranted,
      aiAttemptDay: aiAttemptDay ?? this.aiAttemptDay,
      aiAttemptCount: aiAttemptCount ?? this.aiAttemptCount,
      crashlyticsConsentGranted:
          crashlyticsConsentGranted ?? this.crashlyticsConsentGranted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (locale.present) {
      map['locale'] = Variable<String>(locale.value);
    }
    if (theme.present) {
      map['theme'] = Variable<String>(theme.value);
    }
    if (onboardingDone.present) {
      map['onboarding_done'] = Variable<bool>(onboardingDone.value);
    }
    if (kcalGoal.present) {
      map['kcal_goal'] = Variable<double>(kcalGoal.value);
    }
    if (proteinGoalG.present) {
      map['protein_goal_g'] = Variable<double>(proteinGoalG.value);
    }
    if (fatGoalG.present) {
      map['fat_goal_g'] = Variable<double>(fatGoalG.value);
    }
    if (carbsGoalG.present) {
      map['carbs_goal_g'] = Variable<double>(carbsGoalG.value);
    }
    if (waterGoalMl.present) {
      map['water_goal_ml'] = Variable<int>(waterGoalMl.value);
    }
    if (aiConsentGranted.present) {
      map['ai_consent_granted'] = Variable<bool>(aiConsentGranted.value);
    }
    if (aiAttemptDay.present) {
      map['ai_attempt_day'] = Variable<String>(aiAttemptDay.value);
    }
    if (aiAttemptCount.present) {
      map['ai_attempt_count'] = Variable<int>(aiAttemptCount.value);
    }
    if (crashlyticsConsentGranted.present) {
      map['crashlytics_consent_granted'] = Variable<bool>(
        crashlyticsConsentGranted.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('locale: $locale, ')
          ..write('theme: $theme, ')
          ..write('onboardingDone: $onboardingDone, ')
          ..write('kcalGoal: $kcalGoal, ')
          ..write('proteinGoalG: $proteinGoalG, ')
          ..write('fatGoalG: $fatGoalG, ')
          ..write('carbsGoalG: $carbsGoalG, ')
          ..write('waterGoalMl: $waterGoalMl, ')
          ..write('aiConsentGranted: $aiConsentGranted, ')
          ..write('aiAttemptDay: $aiAttemptDay, ')
          ..write('aiAttemptCount: $aiAttemptCount, ')
          ..write('crashlyticsConsentGranted: $crashlyticsConsentGranted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealsTableTable extends MealsTable
    with TableInfo<$MealsTableTable, MealRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _eatenAtUtcMeta = const VerificationMeta(
    'eatenAtUtc',
  );
  @override
  late final GeneratedColumn<String> eatenAtUtc = GeneratedColumn<String>(
    'eaten_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localDayMeta = const VerificationMeta(
    'localDay',
  );
  @override
  late final GeneratedColumn<String> localDay = GeneratedColumn<String>(
    'local_day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    category,
    eatenAtUtc,
    localDay,
    source,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meals';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('eaten_at_utc')) {
      context.handle(
        _eatenAtUtcMeta,
        eatenAtUtc.isAcceptableOrUnknown(
          data['eaten_at_utc']!,
          _eatenAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_eatenAtUtcMeta);
    }
    if (data.containsKey('local_day')) {
      context.handle(
        _localDayMeta,
        localDay.isAcceptableOrUnknown(data['local_day']!, _localDayMeta),
      );
    } else if (isInserting) {
      context.missing(_localDayMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      eatenAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eaten_at_utc'],
      )!,
      localDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_day'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MealsTableTable createAlias(String alias) {
    return $MealsTableTable(attachedDatabase, alias);
  }
}

class MealRow extends DataClass implements Insertable<MealRow> {
  final String id;
  final String title;
  final String category;
  final String eatenAtUtc;
  final String localDay;
  final String source;
  final String createdAt;
  final String updatedAt;
  const MealRow({
    required this.id,
    required this.title,
    required this.category,
    required this.eatenAtUtc,
    required this.localDay,
    required this.source,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    map['eaten_at_utc'] = Variable<String>(eatenAtUtc);
    map['local_day'] = Variable<String>(localDay);
    map['source'] = Variable<String>(source);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  MealsTableCompanion toCompanion(bool nullToAbsent) {
    return MealsTableCompanion(
      id: Value(id),
      title: Value(title),
      category: Value(category),
      eatenAtUtc: Value(eatenAtUtc),
      localDay: Value(localDay),
      source: Value(source),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MealRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      eatenAtUtc: serializer.fromJson<String>(json['eatenAtUtc']),
      localDay: serializer.fromJson<String>(json['localDay']),
      source: serializer.fromJson<String>(json['source']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'eatenAtUtc': serializer.toJson<String>(eatenAtUtc),
      'localDay': serializer.toJson<String>(localDay),
      'source': serializer.toJson<String>(source),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  MealRow copyWith({
    String? id,
    String? title,
    String? category,
    String? eatenAtUtc,
    String? localDay,
    String? source,
    String? createdAt,
    String? updatedAt,
  }) => MealRow(
    id: id ?? this.id,
    title: title ?? this.title,
    category: category ?? this.category,
    eatenAtUtc: eatenAtUtc ?? this.eatenAtUtc,
    localDay: localDay ?? this.localDay,
    source: source ?? this.source,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MealRow copyWithCompanion(MealsTableCompanion data) {
    return MealRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      eatenAtUtc: data.eatenAtUtc.present
          ? data.eatenAtUtc.value
          : this.eatenAtUtc,
      localDay: data.localDay.present ? data.localDay.value : this.localDay,
      source: data.source.present ? data.source.value : this.source,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('eatenAtUtc: $eatenAtUtc, ')
          ..write('localDay: $localDay, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    category,
    eatenAtUtc,
    localDay,
    source,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.category == this.category &&
          other.eatenAtUtc == this.eatenAtUtc &&
          other.localDay == this.localDay &&
          other.source == this.source &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MealsTableCompanion extends UpdateCompanion<MealRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> category;
  final Value<String> eatenAtUtc;
  final Value<String> localDay;
  final Value<String> source;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const MealsTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.eatenAtUtc = const Value.absent(),
    this.localDay = const Value.absent(),
    this.source = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealsTableCompanion.insert({
    required String id,
    required String title,
    required String category,
    required String eatenAtUtc,
    required String localDay,
    required String source,
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       category = Value(category),
       eatenAtUtc = Value(eatenAtUtc),
       localDay = Value(localDay),
       source = Value(source),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<MealRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? eatenAtUtc,
    Expression<String>? localDay,
    Expression<String>? source,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (eatenAtUtc != null) 'eaten_at_utc': eatenAtUtc,
      if (localDay != null) 'local_day': localDay,
      if (source != null) 'source': source,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? category,
    Value<String>? eatenAtUtc,
    Value<String>? localDay,
    Value<String>? source,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return MealsTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      eatenAtUtc: eatenAtUtc ?? this.eatenAtUtc,
      localDay: localDay ?? this.localDay,
      source: source ?? this.source,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (eatenAtUtc.present) {
      map['eaten_at_utc'] = Variable<String>(eatenAtUtc.value);
    }
    if (localDay.present) {
      map['local_day'] = Variable<String>(localDay.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealsTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('eatenAtUtc: $eatenAtUtc, ')
          ..write('localDay: $localDay, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealItemsTableTable extends MealItemsTable
    with TableInfo<$MealItemsTableTable, MealItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealItemsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealIdMeta = const VerificationMeta('mealId');
  @override
  late final GeneratedColumn<String> mealId = GeneratedColumn<String>(
    'meal_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meals (id) ON DELETE CASCADE',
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
  static const VerificationMeta _gramsMeta = const VerificationMeta('grams');
  @override
  late final GeneratedColumn<double> grams = GeneratedColumn<double>(
    'grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kcal100gMeta = const VerificationMeta(
    'kcal100g',
  );
  @override
  late final GeneratedColumn<double> kcal100g = GeneratedColumn<double>(
    'kcal100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _protein100gMeta = const VerificationMeta(
    'protein100g',
  );
  @override
  late final GeneratedColumn<double> protein100g = GeneratedColumn<double>(
    'protein100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fat100gMeta = const VerificationMeta(
    'fat100g',
  );
  @override
  late final GeneratedColumn<double> fat100g = GeneratedColumn<double>(
    'fat100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carbs100gMeta = const VerificationMeta(
    'carbs100g',
  );
  @override
  late final GeneratedColumn<double> carbs100g = GeneratedColumn<double>(
    'carbs100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<String> foodId = GeneratedColumn<String>(
    'food_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nutritionSourceMeta = const VerificationMeta(
    'nutritionSource',
  );
  @override
  late final GeneratedColumn<String> nutritionSource = GeneratedColumn<String>(
    'nutrition_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    mealId,
    name,
    grams,
    kcal100g,
    protein100g,
    fat100g,
    carbs100g,
    foodId,
    nutritionSource,
    position,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('meal_id')) {
      context.handle(
        _mealIdMeta,
        mealId.isAcceptableOrUnknown(data['meal_id']!, _mealIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mealIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('grams')) {
      context.handle(
        _gramsMeta,
        grams.isAcceptableOrUnknown(data['grams']!, _gramsMeta),
      );
    } else if (isInserting) {
      context.missing(_gramsMeta);
    }
    if (data.containsKey('kcal100g')) {
      context.handle(
        _kcal100gMeta,
        kcal100g.isAcceptableOrUnknown(data['kcal100g']!, _kcal100gMeta),
      );
    } else if (isInserting) {
      context.missing(_kcal100gMeta);
    }
    if (data.containsKey('protein100g')) {
      context.handle(
        _protein100gMeta,
        protein100g.isAcceptableOrUnknown(
          data['protein100g']!,
          _protein100gMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_protein100gMeta);
    }
    if (data.containsKey('fat100g')) {
      context.handle(
        _fat100gMeta,
        fat100g.isAcceptableOrUnknown(data['fat100g']!, _fat100gMeta),
      );
    } else if (isInserting) {
      context.missing(_fat100gMeta);
    }
    if (data.containsKey('carbs100g')) {
      context.handle(
        _carbs100gMeta,
        carbs100g.isAcceptableOrUnknown(data['carbs100g']!, _carbs100gMeta),
      );
    } else if (isInserting) {
      context.missing(_carbs100gMeta);
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    }
    if (data.containsKey('nutrition_source')) {
      context.handle(
        _nutritionSourceMeta,
        nutritionSource.isAcceptableOrUnknown(
          data['nutrition_source']!,
          _nutritionSourceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nutritionSourceMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      mealId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      grams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grams'],
      )!,
      kcal100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal100g'],
      )!,
      protein100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein100g'],
      )!,
      fat100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat100g'],
      )!,
      carbs100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs100g'],
      )!,
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_id'],
      ),
      nutritionSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nutrition_source'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  $MealItemsTableTable createAlias(String alias) {
    return $MealItemsTableTable(attachedDatabase, alias);
  }
}

class MealItemRow extends DataClass implements Insertable<MealItemRow> {
  final String id;
  final String mealId;
  final String name;
  final double grams;
  final double kcal100g;
  final double protein100g;
  final double fat100g;
  final double carbs100g;
  final String? foodId;
  final String nutritionSource;
  final int position;
  const MealItemRow({
    required this.id,
    required this.mealId,
    required this.name,
    required this.grams,
    required this.kcal100g,
    required this.protein100g,
    required this.fat100g,
    required this.carbs100g,
    this.foodId,
    required this.nutritionSource,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['meal_id'] = Variable<String>(mealId);
    map['name'] = Variable<String>(name);
    map['grams'] = Variable<double>(grams);
    map['kcal100g'] = Variable<double>(kcal100g);
    map['protein100g'] = Variable<double>(protein100g);
    map['fat100g'] = Variable<double>(fat100g);
    map['carbs100g'] = Variable<double>(carbs100g);
    if (!nullToAbsent || foodId != null) {
      map['food_id'] = Variable<String>(foodId);
    }
    map['nutrition_source'] = Variable<String>(nutritionSource);
    map['position'] = Variable<int>(position);
    return map;
  }

  MealItemsTableCompanion toCompanion(bool nullToAbsent) {
    return MealItemsTableCompanion(
      id: Value(id),
      mealId: Value(mealId),
      name: Value(name),
      grams: Value(grams),
      kcal100g: Value(kcal100g),
      protein100g: Value(protein100g),
      fat100g: Value(fat100g),
      carbs100g: Value(carbs100g),
      foodId: foodId == null && nullToAbsent
          ? const Value.absent()
          : Value(foodId),
      nutritionSource: Value(nutritionSource),
      position: Value(position),
    );
  }

  factory MealItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealItemRow(
      id: serializer.fromJson<String>(json['id']),
      mealId: serializer.fromJson<String>(json['mealId']),
      name: serializer.fromJson<String>(json['name']),
      grams: serializer.fromJson<double>(json['grams']),
      kcal100g: serializer.fromJson<double>(json['kcal100g']),
      protein100g: serializer.fromJson<double>(json['protein100g']),
      fat100g: serializer.fromJson<double>(json['fat100g']),
      carbs100g: serializer.fromJson<double>(json['carbs100g']),
      foodId: serializer.fromJson<String?>(json['foodId']),
      nutritionSource: serializer.fromJson<String>(json['nutritionSource']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'mealId': serializer.toJson<String>(mealId),
      'name': serializer.toJson<String>(name),
      'grams': serializer.toJson<double>(grams),
      'kcal100g': serializer.toJson<double>(kcal100g),
      'protein100g': serializer.toJson<double>(protein100g),
      'fat100g': serializer.toJson<double>(fat100g),
      'carbs100g': serializer.toJson<double>(carbs100g),
      'foodId': serializer.toJson<String?>(foodId),
      'nutritionSource': serializer.toJson<String>(nutritionSource),
      'position': serializer.toJson<int>(position),
    };
  }

  MealItemRow copyWith({
    String? id,
    String? mealId,
    String? name,
    double? grams,
    double? kcal100g,
    double? protein100g,
    double? fat100g,
    double? carbs100g,
    Value<String?> foodId = const Value.absent(),
    String? nutritionSource,
    int? position,
  }) => MealItemRow(
    id: id ?? this.id,
    mealId: mealId ?? this.mealId,
    name: name ?? this.name,
    grams: grams ?? this.grams,
    kcal100g: kcal100g ?? this.kcal100g,
    protein100g: protein100g ?? this.protein100g,
    fat100g: fat100g ?? this.fat100g,
    carbs100g: carbs100g ?? this.carbs100g,
    foodId: foodId.present ? foodId.value : this.foodId,
    nutritionSource: nutritionSource ?? this.nutritionSource,
    position: position ?? this.position,
  );
  MealItemRow copyWithCompanion(MealItemsTableCompanion data) {
    return MealItemRow(
      id: data.id.present ? data.id.value : this.id,
      mealId: data.mealId.present ? data.mealId.value : this.mealId,
      name: data.name.present ? data.name.value : this.name,
      grams: data.grams.present ? data.grams.value : this.grams,
      kcal100g: data.kcal100g.present ? data.kcal100g.value : this.kcal100g,
      protein100g: data.protein100g.present
          ? data.protein100g.value
          : this.protein100g,
      fat100g: data.fat100g.present ? data.fat100g.value : this.fat100g,
      carbs100g: data.carbs100g.present ? data.carbs100g.value : this.carbs100g,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      nutritionSource: data.nutritionSource.present
          ? data.nutritionSource.value
          : this.nutritionSource,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealItemRow(')
          ..write('id: $id, ')
          ..write('mealId: $mealId, ')
          ..write('name: $name, ')
          ..write('grams: $grams, ')
          ..write('kcal100g: $kcal100g, ')
          ..write('protein100g: $protein100g, ')
          ..write('fat100g: $fat100g, ')
          ..write('carbs100g: $carbs100g, ')
          ..write('foodId: $foodId, ')
          ..write('nutritionSource: $nutritionSource, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    mealId,
    name,
    grams,
    kcal100g,
    protein100g,
    fat100g,
    carbs100g,
    foodId,
    nutritionSource,
    position,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealItemRow &&
          other.id == this.id &&
          other.mealId == this.mealId &&
          other.name == this.name &&
          other.grams == this.grams &&
          other.kcal100g == this.kcal100g &&
          other.protein100g == this.protein100g &&
          other.fat100g == this.fat100g &&
          other.carbs100g == this.carbs100g &&
          other.foodId == this.foodId &&
          other.nutritionSource == this.nutritionSource &&
          other.position == this.position);
}

class MealItemsTableCompanion extends UpdateCompanion<MealItemRow> {
  final Value<String> id;
  final Value<String> mealId;
  final Value<String> name;
  final Value<double> grams;
  final Value<double> kcal100g;
  final Value<double> protein100g;
  final Value<double> fat100g;
  final Value<double> carbs100g;
  final Value<String?> foodId;
  final Value<String> nutritionSource;
  final Value<int> position;
  final Value<int> rowid;
  const MealItemsTableCompanion({
    this.id = const Value.absent(),
    this.mealId = const Value.absent(),
    this.name = const Value.absent(),
    this.grams = const Value.absent(),
    this.kcal100g = const Value.absent(),
    this.protein100g = const Value.absent(),
    this.fat100g = const Value.absent(),
    this.carbs100g = const Value.absent(),
    this.foodId = const Value.absent(),
    this.nutritionSource = const Value.absent(),
    this.position = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealItemsTableCompanion.insert({
    required String id,
    required String mealId,
    required String name,
    required double grams,
    required double kcal100g,
    required double protein100g,
    required double fat100g,
    required double carbs100g,
    this.foodId = const Value.absent(),
    required String nutritionSource,
    required int position,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       mealId = Value(mealId),
       name = Value(name),
       grams = Value(grams),
       kcal100g = Value(kcal100g),
       protein100g = Value(protein100g),
       fat100g = Value(fat100g),
       carbs100g = Value(carbs100g),
       nutritionSource = Value(nutritionSource),
       position = Value(position);
  static Insertable<MealItemRow> custom({
    Expression<String>? id,
    Expression<String>? mealId,
    Expression<String>? name,
    Expression<double>? grams,
    Expression<double>? kcal100g,
    Expression<double>? protein100g,
    Expression<double>? fat100g,
    Expression<double>? carbs100g,
    Expression<String>? foodId,
    Expression<String>? nutritionSource,
    Expression<int>? position,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mealId != null) 'meal_id': mealId,
      if (name != null) 'name': name,
      if (grams != null) 'grams': grams,
      if (kcal100g != null) 'kcal100g': kcal100g,
      if (protein100g != null) 'protein100g': protein100g,
      if (fat100g != null) 'fat100g': fat100g,
      if (carbs100g != null) 'carbs100g': carbs100g,
      if (foodId != null) 'food_id': foodId,
      if (nutritionSource != null) 'nutrition_source': nutritionSource,
      if (position != null) 'position': position,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealItemsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? mealId,
    Value<String>? name,
    Value<double>? grams,
    Value<double>? kcal100g,
    Value<double>? protein100g,
    Value<double>? fat100g,
    Value<double>? carbs100g,
    Value<String?>? foodId,
    Value<String>? nutritionSource,
    Value<int>? position,
    Value<int>? rowid,
  }) {
    return MealItemsTableCompanion(
      id: id ?? this.id,
      mealId: mealId ?? this.mealId,
      name: name ?? this.name,
      grams: grams ?? this.grams,
      kcal100g: kcal100g ?? this.kcal100g,
      protein100g: protein100g ?? this.protein100g,
      fat100g: fat100g ?? this.fat100g,
      carbs100g: carbs100g ?? this.carbs100g,
      foodId: foodId ?? this.foodId,
      nutritionSource: nutritionSource ?? this.nutritionSource,
      position: position ?? this.position,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mealId.present) {
      map['meal_id'] = Variable<String>(mealId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (grams.present) {
      map['grams'] = Variable<double>(grams.value);
    }
    if (kcal100g.present) {
      map['kcal100g'] = Variable<double>(kcal100g.value);
    }
    if (protein100g.present) {
      map['protein100g'] = Variable<double>(protein100g.value);
    }
    if (fat100g.present) {
      map['fat100g'] = Variable<double>(fat100g.value);
    }
    if (carbs100g.present) {
      map['carbs100g'] = Variable<double>(carbs100g.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<String>(foodId.value);
    }
    if (nutritionSource.present) {
      map['nutrition_source'] = Variable<String>(nutritionSource.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealItemsTableCompanion(')
          ..write('id: $id, ')
          ..write('mealId: $mealId, ')
          ..write('name: $name, ')
          ..write('grams: $grams, ')
          ..write('kcal100g: $kcal100g, ')
          ..write('protein100g: $protein100g, ')
          ..write('fat100g: $fat100g, ')
          ..write('carbs100g: $carbs100g, ')
          ..write('foodId: $foodId, ')
          ..write('nutritionSource: $nutritionSource, ')
          ..write('position: $position, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FoodsTableTable extends FoodsTable
    with TableInfo<$FoodsTableTable, FoodRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namePlMeta = const VerificationMeta('namePl');
  @override
  late final GeneratedColumn<String> namePl = GeneratedColumn<String>(
    'name_pl',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kcal100gMeta = const VerificationMeta(
    'kcal100g',
  );
  @override
  late final GeneratedColumn<double> kcal100g = GeneratedColumn<double>(
    'kcal100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _protein100gMeta = const VerificationMeta(
    'protein100g',
  );
  @override
  late final GeneratedColumn<double> protein100g = GeneratedColumn<double>(
    'protein100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fat100gMeta = const VerificationMeta(
    'fat100g',
  );
  @override
  late final GeneratedColumn<double> fat100g = GeneratedColumn<double>(
    'fat100g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carbs100gMeta = const VerificationMeta(
    'carbs100g',
  );
  @override
  late final GeneratedColumn<double> carbs100g = GeneratedColumn<double>(
    'carbs100g',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _externalIdMeta = const VerificationMeta(
    'externalId',
  );
  @override
  late final GeneratedColumn<String> externalId = GeneratedColumn<String>(
    'external_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _provenanceMeta = const VerificationMeta(
    'provenance',
  );
  @override
  late final GeneratedColumn<String> provenance = GeneratedColumn<String>(
    'provenance',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    namePl,
    nameEn,
    kcal100g,
    protein100g,
    fat100g,
    carbs100g,
    source,
    externalId,
    provenance,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'foods';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name_pl')) {
      context.handle(
        _namePlMeta,
        namePl.isAcceptableOrUnknown(data['name_pl']!, _namePlMeta),
      );
    } else if (isInserting) {
      context.missing(_namePlMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('kcal100g')) {
      context.handle(
        _kcal100gMeta,
        kcal100g.isAcceptableOrUnknown(data['kcal100g']!, _kcal100gMeta),
      );
    } else if (isInserting) {
      context.missing(_kcal100gMeta);
    }
    if (data.containsKey('protein100g')) {
      context.handle(
        _protein100gMeta,
        protein100g.isAcceptableOrUnknown(
          data['protein100g']!,
          _protein100gMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_protein100gMeta);
    }
    if (data.containsKey('fat100g')) {
      context.handle(
        _fat100gMeta,
        fat100g.isAcceptableOrUnknown(data['fat100g']!, _fat100gMeta),
      );
    } else if (isInserting) {
      context.missing(_fat100gMeta);
    }
    if (data.containsKey('carbs100g')) {
      context.handle(
        _carbs100gMeta,
        carbs100g.isAcceptableOrUnknown(data['carbs100g']!, _carbs100gMeta),
      );
    } else if (isInserting) {
      context.missing(_carbs100gMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('external_id')) {
      context.handle(
        _externalIdMeta,
        externalId.isAcceptableOrUnknown(data['external_id']!, _externalIdMeta),
      );
    }
    if (data.containsKey('provenance')) {
      context.handle(
        _provenanceMeta,
        provenance.isAcceptableOrUnknown(data['provenance']!, _provenanceMeta),
      );
    } else if (isInserting) {
      context.missing(_provenanceMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      namePl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_pl'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      kcal100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal100g'],
      )!,
      protein100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein100g'],
      )!,
      fat100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat100g'],
      )!,
      carbs100g: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs100g'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      externalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}external_id'],
      ),
      provenance: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provenance'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $FoodsTableTable createAlias(String alias) {
    return $FoodsTableTable(attachedDatabase, alias);
  }
}

class FoodRow extends DataClass implements Insertable<FoodRow> {
  final String id;
  final String namePl;
  final String nameEn;
  final double kcal100g;
  final double protein100g;
  final double fat100g;
  final double carbs100g;
  final String source;
  final String? externalId;
  final String provenance;
  final String updatedAt;
  const FoodRow({
    required this.id,
    required this.namePl,
    required this.nameEn,
    required this.kcal100g,
    required this.protein100g,
    required this.fat100g,
    required this.carbs100g,
    required this.source,
    this.externalId,
    required this.provenance,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name_pl'] = Variable<String>(namePl);
    map['name_en'] = Variable<String>(nameEn);
    map['kcal100g'] = Variable<double>(kcal100g);
    map['protein100g'] = Variable<double>(protein100g);
    map['fat100g'] = Variable<double>(fat100g);
    map['carbs100g'] = Variable<double>(carbs100g);
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || externalId != null) {
      map['external_id'] = Variable<String>(externalId);
    }
    map['provenance'] = Variable<String>(provenance);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  FoodsTableCompanion toCompanion(bool nullToAbsent) {
    return FoodsTableCompanion(
      id: Value(id),
      namePl: Value(namePl),
      nameEn: Value(nameEn),
      kcal100g: Value(kcal100g),
      protein100g: Value(protein100g),
      fat100g: Value(fat100g),
      carbs100g: Value(carbs100g),
      source: Value(source),
      externalId: externalId == null && nullToAbsent
          ? const Value.absent()
          : Value(externalId),
      provenance: Value(provenance),
      updatedAt: Value(updatedAt),
    );
  }

  factory FoodRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodRow(
      id: serializer.fromJson<String>(json['id']),
      namePl: serializer.fromJson<String>(json['namePl']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      kcal100g: serializer.fromJson<double>(json['kcal100g']),
      protein100g: serializer.fromJson<double>(json['protein100g']),
      fat100g: serializer.fromJson<double>(json['fat100g']),
      carbs100g: serializer.fromJson<double>(json['carbs100g']),
      source: serializer.fromJson<String>(json['source']),
      externalId: serializer.fromJson<String?>(json['externalId']),
      provenance: serializer.fromJson<String>(json['provenance']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'namePl': serializer.toJson<String>(namePl),
      'nameEn': serializer.toJson<String>(nameEn),
      'kcal100g': serializer.toJson<double>(kcal100g),
      'protein100g': serializer.toJson<double>(protein100g),
      'fat100g': serializer.toJson<double>(fat100g),
      'carbs100g': serializer.toJson<double>(carbs100g),
      'source': serializer.toJson<String>(source),
      'externalId': serializer.toJson<String?>(externalId),
      'provenance': serializer.toJson<String>(provenance),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  FoodRow copyWith({
    String? id,
    String? namePl,
    String? nameEn,
    double? kcal100g,
    double? protein100g,
    double? fat100g,
    double? carbs100g,
    String? source,
    Value<String?> externalId = const Value.absent(),
    String? provenance,
    String? updatedAt,
  }) => FoodRow(
    id: id ?? this.id,
    namePl: namePl ?? this.namePl,
    nameEn: nameEn ?? this.nameEn,
    kcal100g: kcal100g ?? this.kcal100g,
    protein100g: protein100g ?? this.protein100g,
    fat100g: fat100g ?? this.fat100g,
    carbs100g: carbs100g ?? this.carbs100g,
    source: source ?? this.source,
    externalId: externalId.present ? externalId.value : this.externalId,
    provenance: provenance ?? this.provenance,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FoodRow copyWithCompanion(FoodsTableCompanion data) {
    return FoodRow(
      id: data.id.present ? data.id.value : this.id,
      namePl: data.namePl.present ? data.namePl.value : this.namePl,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      kcal100g: data.kcal100g.present ? data.kcal100g.value : this.kcal100g,
      protein100g: data.protein100g.present
          ? data.protein100g.value
          : this.protein100g,
      fat100g: data.fat100g.present ? data.fat100g.value : this.fat100g,
      carbs100g: data.carbs100g.present ? data.carbs100g.value : this.carbs100g,
      source: data.source.present ? data.source.value : this.source,
      externalId: data.externalId.present
          ? data.externalId.value
          : this.externalId,
      provenance: data.provenance.present
          ? data.provenance.value
          : this.provenance,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodRow(')
          ..write('id: $id, ')
          ..write('namePl: $namePl, ')
          ..write('nameEn: $nameEn, ')
          ..write('kcal100g: $kcal100g, ')
          ..write('protein100g: $protein100g, ')
          ..write('fat100g: $fat100g, ')
          ..write('carbs100g: $carbs100g, ')
          ..write('source: $source, ')
          ..write('externalId: $externalId, ')
          ..write('provenance: $provenance, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    namePl,
    nameEn,
    kcal100g,
    protein100g,
    fat100g,
    carbs100g,
    source,
    externalId,
    provenance,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodRow &&
          other.id == this.id &&
          other.namePl == this.namePl &&
          other.nameEn == this.nameEn &&
          other.kcal100g == this.kcal100g &&
          other.protein100g == this.protein100g &&
          other.fat100g == this.fat100g &&
          other.carbs100g == this.carbs100g &&
          other.source == this.source &&
          other.externalId == this.externalId &&
          other.provenance == this.provenance &&
          other.updatedAt == this.updatedAt);
}

class FoodsTableCompanion extends UpdateCompanion<FoodRow> {
  final Value<String> id;
  final Value<String> namePl;
  final Value<String> nameEn;
  final Value<double> kcal100g;
  final Value<double> protein100g;
  final Value<double> fat100g;
  final Value<double> carbs100g;
  final Value<String> source;
  final Value<String?> externalId;
  final Value<String> provenance;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const FoodsTableCompanion({
    this.id = const Value.absent(),
    this.namePl = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.kcal100g = const Value.absent(),
    this.protein100g = const Value.absent(),
    this.fat100g = const Value.absent(),
    this.carbs100g = const Value.absent(),
    this.source = const Value.absent(),
    this.externalId = const Value.absent(),
    this.provenance = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FoodsTableCompanion.insert({
    required String id,
    required String namePl,
    required String nameEn,
    required double kcal100g,
    required double protein100g,
    required double fat100g,
    required double carbs100g,
    required String source,
    this.externalId = const Value.absent(),
    required String provenance,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       namePl = Value(namePl),
       nameEn = Value(nameEn),
       kcal100g = Value(kcal100g),
       protein100g = Value(protein100g),
       fat100g = Value(fat100g),
       carbs100g = Value(carbs100g),
       source = Value(source),
       provenance = Value(provenance),
       updatedAt = Value(updatedAt);
  static Insertable<FoodRow> custom({
    Expression<String>? id,
    Expression<String>? namePl,
    Expression<String>? nameEn,
    Expression<double>? kcal100g,
    Expression<double>? protein100g,
    Expression<double>? fat100g,
    Expression<double>? carbs100g,
    Expression<String>? source,
    Expression<String>? externalId,
    Expression<String>? provenance,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (namePl != null) 'name_pl': namePl,
      if (nameEn != null) 'name_en': nameEn,
      if (kcal100g != null) 'kcal100g': kcal100g,
      if (protein100g != null) 'protein100g': protein100g,
      if (fat100g != null) 'fat100g': fat100g,
      if (carbs100g != null) 'carbs100g': carbs100g,
      if (source != null) 'source': source,
      if (externalId != null) 'external_id': externalId,
      if (provenance != null) 'provenance': provenance,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FoodsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? namePl,
    Value<String>? nameEn,
    Value<double>? kcal100g,
    Value<double>? protein100g,
    Value<double>? fat100g,
    Value<double>? carbs100g,
    Value<String>? source,
    Value<String?>? externalId,
    Value<String>? provenance,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return FoodsTableCompanion(
      id: id ?? this.id,
      namePl: namePl ?? this.namePl,
      nameEn: nameEn ?? this.nameEn,
      kcal100g: kcal100g ?? this.kcal100g,
      protein100g: protein100g ?? this.protein100g,
      fat100g: fat100g ?? this.fat100g,
      carbs100g: carbs100g ?? this.carbs100g,
      source: source ?? this.source,
      externalId: externalId ?? this.externalId,
      provenance: provenance ?? this.provenance,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (namePl.present) {
      map['name_pl'] = Variable<String>(namePl.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (kcal100g.present) {
      map['kcal100g'] = Variable<double>(kcal100g.value);
    }
    if (protein100g.present) {
      map['protein100g'] = Variable<double>(protein100g.value);
    }
    if (fat100g.present) {
      map['fat100g'] = Variable<double>(fat100g.value);
    }
    if (carbs100g.present) {
      map['carbs100g'] = Variable<double>(carbs100g.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (externalId.present) {
      map['external_id'] = Variable<String>(externalId.value);
    }
    if (provenance.present) {
      map['provenance'] = Variable<String>(provenance.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodsTableCompanion(')
          ..write('id: $id, ')
          ..write('namePl: $namePl, ')
          ..write('nameEn: $nameEn, ')
          ..write('kcal100g: $kcal100g, ')
          ..write('protein100g: $protein100g, ')
          ..write('fat100g: $fat100g, ')
          ..write('carbs100g: $carbs100g, ')
          ..write('source: $source, ')
          ..write('externalId: $externalId, ')
          ..write('provenance: $provenance, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WeightEntriesTableTable extends WeightEntriesTable
    with TableInfo<$WeightEntriesTableTable, WeightEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeightEntriesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _measuredAtUtcMeta = const VerificationMeta(
    'measuredAtUtc',
  );
  @override
  late final GeneratedColumn<String> measuredAtUtc = GeneratedColumn<String>(
    'measured_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localDayMeta = const VerificationMeta(
    'localDay',
  );
  @override
  late final GeneratedColumn<String> localDay = GeneratedColumn<String>(
    'local_day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kgMeta = const VerificationMeta('kg');
  @override
  late final GeneratedColumn<double> kg = GeneratedColumn<double>(
    'kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, measuredAtUtc, localDay, kg];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weight_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeightEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('measured_at_utc')) {
      context.handle(
        _measuredAtUtcMeta,
        measuredAtUtc.isAcceptableOrUnknown(
          data['measured_at_utc']!,
          _measuredAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_measuredAtUtcMeta);
    }
    if (data.containsKey('local_day')) {
      context.handle(
        _localDayMeta,
        localDay.isAcceptableOrUnknown(data['local_day']!, _localDayMeta),
      );
    } else if (isInserting) {
      context.missing(_localDayMeta);
    }
    if (data.containsKey('kg')) {
      context.handle(_kgMeta, kg.isAcceptableOrUnknown(data['kg']!, _kgMeta));
    } else if (isInserting) {
      context.missing(_kgMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeightEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeightEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      measuredAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}measured_at_utc'],
      )!,
      localDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_day'],
      )!,
      kg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kg'],
      )!,
    );
  }

  @override
  $WeightEntriesTableTable createAlias(String alias) {
    return $WeightEntriesTableTable(attachedDatabase, alias);
  }
}

class WeightEntryRow extends DataClass implements Insertable<WeightEntryRow> {
  final String id;
  final String measuredAtUtc;
  final String localDay;
  final double kg;
  const WeightEntryRow({
    required this.id,
    required this.measuredAtUtc,
    required this.localDay,
    required this.kg,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['measured_at_utc'] = Variable<String>(measuredAtUtc);
    map['local_day'] = Variable<String>(localDay);
    map['kg'] = Variable<double>(kg);
    return map;
  }

  WeightEntriesTableCompanion toCompanion(bool nullToAbsent) {
    return WeightEntriesTableCompanion(
      id: Value(id),
      measuredAtUtc: Value(measuredAtUtc),
      localDay: Value(localDay),
      kg: Value(kg),
    );
  }

  factory WeightEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeightEntryRow(
      id: serializer.fromJson<String>(json['id']),
      measuredAtUtc: serializer.fromJson<String>(json['measuredAtUtc']),
      localDay: serializer.fromJson<String>(json['localDay']),
      kg: serializer.fromJson<double>(json['kg']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'measuredAtUtc': serializer.toJson<String>(measuredAtUtc),
      'localDay': serializer.toJson<String>(localDay),
      'kg': serializer.toJson<double>(kg),
    };
  }

  WeightEntryRow copyWith({
    String? id,
    String? measuredAtUtc,
    String? localDay,
    double? kg,
  }) => WeightEntryRow(
    id: id ?? this.id,
    measuredAtUtc: measuredAtUtc ?? this.measuredAtUtc,
    localDay: localDay ?? this.localDay,
    kg: kg ?? this.kg,
  );
  WeightEntryRow copyWithCompanion(WeightEntriesTableCompanion data) {
    return WeightEntryRow(
      id: data.id.present ? data.id.value : this.id,
      measuredAtUtc: data.measuredAtUtc.present
          ? data.measuredAtUtc.value
          : this.measuredAtUtc,
      localDay: data.localDay.present ? data.localDay.value : this.localDay,
      kg: data.kg.present ? data.kg.value : this.kg,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeightEntryRow(')
          ..write('id: $id, ')
          ..write('measuredAtUtc: $measuredAtUtc, ')
          ..write('localDay: $localDay, ')
          ..write('kg: $kg')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, measuredAtUtc, localDay, kg);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeightEntryRow &&
          other.id == this.id &&
          other.measuredAtUtc == this.measuredAtUtc &&
          other.localDay == this.localDay &&
          other.kg == this.kg);
}

class WeightEntriesTableCompanion extends UpdateCompanion<WeightEntryRow> {
  final Value<String> id;
  final Value<String> measuredAtUtc;
  final Value<String> localDay;
  final Value<double> kg;
  final Value<int> rowid;
  const WeightEntriesTableCompanion({
    this.id = const Value.absent(),
    this.measuredAtUtc = const Value.absent(),
    this.localDay = const Value.absent(),
    this.kg = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WeightEntriesTableCompanion.insert({
    required String id,
    required String measuredAtUtc,
    required String localDay,
    required double kg,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       measuredAtUtc = Value(measuredAtUtc),
       localDay = Value(localDay),
       kg = Value(kg);
  static Insertable<WeightEntryRow> custom({
    Expression<String>? id,
    Expression<String>? measuredAtUtc,
    Expression<String>? localDay,
    Expression<double>? kg,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (measuredAtUtc != null) 'measured_at_utc': measuredAtUtc,
      if (localDay != null) 'local_day': localDay,
      if (kg != null) 'kg': kg,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WeightEntriesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? measuredAtUtc,
    Value<String>? localDay,
    Value<double>? kg,
    Value<int>? rowid,
  }) {
    return WeightEntriesTableCompanion(
      id: id ?? this.id,
      measuredAtUtc: measuredAtUtc ?? this.measuredAtUtc,
      localDay: localDay ?? this.localDay,
      kg: kg ?? this.kg,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (measuredAtUtc.present) {
      map['measured_at_utc'] = Variable<String>(measuredAtUtc.value);
    }
    if (localDay.present) {
      map['local_day'] = Variable<String>(localDay.value);
    }
    if (kg.present) {
      map['kg'] = Variable<double>(kg.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeightEntriesTableCompanion(')
          ..write('id: $id, ')
          ..write('measuredAtUtc: $measuredAtUtc, ')
          ..write('localDay: $localDay, ')
          ..write('kg: $kg, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WaterEntriesTableTable extends WaterEntriesTable
    with TableInfo<$WaterEntriesTableTable, WaterEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WaterEntriesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _consumedAtUtcMeta = const VerificationMeta(
    'consumedAtUtc',
  );
  @override
  late final GeneratedColumn<String> consumedAtUtc = GeneratedColumn<String>(
    'consumed_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localDayMeta = const VerificationMeta(
    'localDay',
  );
  @override
  late final GeneratedColumn<String> localDay = GeneratedColumn<String>(
    'local_day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mlMeta = const VerificationMeta('ml');
  @override
  late final GeneratedColumn<int> ml = GeneratedColumn<int>(
    'ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, consumedAtUtc, localDay, ml];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'water_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<WaterEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('consumed_at_utc')) {
      context.handle(
        _consumedAtUtcMeta,
        consumedAtUtc.isAcceptableOrUnknown(
          data['consumed_at_utc']!,
          _consumedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_consumedAtUtcMeta);
    }
    if (data.containsKey('local_day')) {
      context.handle(
        _localDayMeta,
        localDay.isAcceptableOrUnknown(data['local_day']!, _localDayMeta),
      );
    } else if (isInserting) {
      context.missing(_localDayMeta);
    }
    if (data.containsKey('ml')) {
      context.handle(_mlMeta, ml.isAcceptableOrUnknown(data['ml']!, _mlMeta));
    } else if (isInserting) {
      context.missing(_mlMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WaterEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WaterEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      consumedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}consumed_at_utc'],
      )!,
      localDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_day'],
      )!,
      ml: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ml'],
      )!,
    );
  }

  @override
  $WaterEntriesTableTable createAlias(String alias) {
    return $WaterEntriesTableTable(attachedDatabase, alias);
  }
}

class WaterEntryRow extends DataClass implements Insertable<WaterEntryRow> {
  final String id;
  final String consumedAtUtc;
  final String localDay;
  final int ml;
  const WaterEntryRow({
    required this.id,
    required this.consumedAtUtc,
    required this.localDay,
    required this.ml,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['consumed_at_utc'] = Variable<String>(consumedAtUtc);
    map['local_day'] = Variable<String>(localDay);
    map['ml'] = Variable<int>(ml);
    return map;
  }

  WaterEntriesTableCompanion toCompanion(bool nullToAbsent) {
    return WaterEntriesTableCompanion(
      id: Value(id),
      consumedAtUtc: Value(consumedAtUtc),
      localDay: Value(localDay),
      ml: Value(ml),
    );
  }

  factory WaterEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WaterEntryRow(
      id: serializer.fromJson<String>(json['id']),
      consumedAtUtc: serializer.fromJson<String>(json['consumedAtUtc']),
      localDay: serializer.fromJson<String>(json['localDay']),
      ml: serializer.fromJson<int>(json['ml']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'consumedAtUtc': serializer.toJson<String>(consumedAtUtc),
      'localDay': serializer.toJson<String>(localDay),
      'ml': serializer.toJson<int>(ml),
    };
  }

  WaterEntryRow copyWith({
    String? id,
    String? consumedAtUtc,
    String? localDay,
    int? ml,
  }) => WaterEntryRow(
    id: id ?? this.id,
    consumedAtUtc: consumedAtUtc ?? this.consumedAtUtc,
    localDay: localDay ?? this.localDay,
    ml: ml ?? this.ml,
  );
  WaterEntryRow copyWithCompanion(WaterEntriesTableCompanion data) {
    return WaterEntryRow(
      id: data.id.present ? data.id.value : this.id,
      consumedAtUtc: data.consumedAtUtc.present
          ? data.consumedAtUtc.value
          : this.consumedAtUtc,
      localDay: data.localDay.present ? data.localDay.value : this.localDay,
      ml: data.ml.present ? data.ml.value : this.ml,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WaterEntryRow(')
          ..write('id: $id, ')
          ..write('consumedAtUtc: $consumedAtUtc, ')
          ..write('localDay: $localDay, ')
          ..write('ml: $ml')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, consumedAtUtc, localDay, ml);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WaterEntryRow &&
          other.id == this.id &&
          other.consumedAtUtc == this.consumedAtUtc &&
          other.localDay == this.localDay &&
          other.ml == this.ml);
}

class WaterEntriesTableCompanion extends UpdateCompanion<WaterEntryRow> {
  final Value<String> id;
  final Value<String> consumedAtUtc;
  final Value<String> localDay;
  final Value<int> ml;
  final Value<int> rowid;
  const WaterEntriesTableCompanion({
    this.id = const Value.absent(),
    this.consumedAtUtc = const Value.absent(),
    this.localDay = const Value.absent(),
    this.ml = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WaterEntriesTableCompanion.insert({
    required String id,
    required String consumedAtUtc,
    required String localDay,
    required int ml,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       consumedAtUtc = Value(consumedAtUtc),
       localDay = Value(localDay),
       ml = Value(ml);
  static Insertable<WaterEntryRow> custom({
    Expression<String>? id,
    Expression<String>? consumedAtUtc,
    Expression<String>? localDay,
    Expression<int>? ml,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (consumedAtUtc != null) 'consumed_at_utc': consumedAtUtc,
      if (localDay != null) 'local_day': localDay,
      if (ml != null) 'ml': ml,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WaterEntriesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? consumedAtUtc,
    Value<String>? localDay,
    Value<int>? ml,
    Value<int>? rowid,
  }) {
    return WaterEntriesTableCompanion(
      id: id ?? this.id,
      consumedAtUtc: consumedAtUtc ?? this.consumedAtUtc,
      localDay: localDay ?? this.localDay,
      ml: ml ?? this.ml,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (consumedAtUtc.present) {
      map['consumed_at_utc'] = Variable<String>(consumedAtUtc.value);
    }
    if (localDay.present) {
      map['local_day'] = Variable<String>(localDay.value);
    }
    if (ml.present) {
      map['ml'] = Variable<int>(ml.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WaterEntriesTableCompanion(')
          ..write('id: $id, ')
          ..write('consumedAtUtc: $consumedAtUtc, ')
          ..write('localDay: $localDay, ')
          ..write('ml: $ml, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SettingsTableTable settingsTable = $SettingsTableTable(this);
  late final $MealsTableTable mealsTable = $MealsTableTable(this);
  late final $MealItemsTableTable mealItemsTable = $MealItemsTableTable(this);
  late final $FoodsTableTable foodsTable = $FoodsTableTable(this);
  late final $WeightEntriesTableTable weightEntriesTable =
      $WeightEntriesTableTable(this);
  late final $WaterEntriesTableTable waterEntriesTable =
      $WaterEntriesTableTable(this);
  late final Index idxMealsLocalDay = Index(
    'idx_meals_local_day',
    'CREATE INDEX idx_meals_local_day ON meals (local_day)',
  );
  late final Index idxMealItemsMealId = Index(
    'idx_meal_items_meal_id',
    'CREATE INDEX idx_meal_items_meal_id ON meal_items (meal_id)',
  );
  late final Index idxFoodsNameEn = Index(
    'idx_foods_name_en',
    'CREATE INDEX idx_foods_name_en ON foods (name_en)',
  );
  late final Index idxFoodsNamePl = Index(
    'idx_foods_name_pl',
    'CREATE INDEX idx_foods_name_pl ON foods (name_pl)',
  );
  late final Index idxWeightEntriesLocalDay = Index(
    'idx_weight_entries_local_day',
    'CREATE INDEX idx_weight_entries_local_day ON weight_entries (local_day)',
  );
  late final Index idxWaterEntriesLocalDay = Index(
    'idx_water_entries_local_day',
    'CREATE INDEX idx_water_entries_local_day ON water_entries (local_day)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    settingsTable,
    mealsTable,
    mealItemsTable,
    foodsTable,
    weightEntriesTable,
    waterEntriesTable,
    idxMealsLocalDay,
    idxMealItemsMealId,
    idxFoodsNameEn,
    idxFoodsNamePl,
    idxWeightEntriesLocalDay,
    idxWaterEntriesLocalDay,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'meals',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('meal_items', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$SettingsTableTableCreateCompanionBuilder =
    SettingsTableCompanion Function({
      required String id,
      Value<String?> locale,
      Value<String> theme,
      Value<bool> onboardingDone,
      Value<double?> kcalGoal,
      Value<double?> proteinGoalG,
      Value<double?> fatGoalG,
      Value<double?> carbsGoalG,
      Value<int?> waterGoalMl,
      Value<bool> aiConsentGranted,
      Value<String?> aiAttemptDay,
      Value<int> aiAttemptCount,
      Value<bool> crashlyticsConsentGranted,
      Value<int> rowid,
    });
typedef $$SettingsTableTableUpdateCompanionBuilder =
    SettingsTableCompanion Function({
      Value<String> id,
      Value<String?> locale,
      Value<String> theme,
      Value<bool> onboardingDone,
      Value<double?> kcalGoal,
      Value<double?> proteinGoalG,
      Value<double?> fatGoalG,
      Value<double?> carbsGoalG,
      Value<int?> waterGoalMl,
      Value<bool> aiConsentGranted,
      Value<String?> aiAttemptDay,
      Value<int> aiAttemptCount,
      Value<bool> crashlyticsConsentGranted,
      Value<int> rowid,
    });

class $$SettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTableTable> {
  $$SettingsTableTableFilterComposer({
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

  ColumnFilters<String> get locale => $composableBuilder(
    column: $table.locale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingDone => $composableBuilder(
    column: $table.onboardingDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcalGoal => $composableBuilder(
    column: $table.kcalGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinGoalG => $composableBuilder(
    column: $table.proteinGoalG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatGoalG => $composableBuilder(
    column: $table.fatGoalG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbsGoalG => $composableBuilder(
    column: $table.carbsGoalG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waterGoalMl => $composableBuilder(
    column: $table.waterGoalMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get aiConsentGranted => $composableBuilder(
    column: $table.aiConsentGranted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aiAttemptDay => $composableBuilder(
    column: $table.aiAttemptDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get aiAttemptCount => $composableBuilder(
    column: $table.aiAttemptCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get crashlyticsConsentGranted => $composableBuilder(
    column: $table.crashlyticsConsentGranted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTableTable> {
  $$SettingsTableTableOrderingComposer({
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

  ColumnOrderings<String> get locale => $composableBuilder(
    column: $table.locale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingDone => $composableBuilder(
    column: $table.onboardingDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcalGoal => $composableBuilder(
    column: $table.kcalGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinGoalG => $composableBuilder(
    column: $table.proteinGoalG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatGoalG => $composableBuilder(
    column: $table.fatGoalG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbsGoalG => $composableBuilder(
    column: $table.carbsGoalG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waterGoalMl => $composableBuilder(
    column: $table.waterGoalMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get aiConsentGranted => $composableBuilder(
    column: $table.aiConsentGranted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aiAttemptDay => $composableBuilder(
    column: $table.aiAttemptDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get aiAttemptCount => $composableBuilder(
    column: $table.aiAttemptCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get crashlyticsConsentGranted => $composableBuilder(
    column: $table.crashlyticsConsentGranted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTableTable> {
  $$SettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get locale =>
      $composableBuilder(column: $table.locale, builder: (column) => column);

  GeneratedColumn<String> get theme =>
      $composableBuilder(column: $table.theme, builder: (column) => column);

  GeneratedColumn<bool> get onboardingDone => $composableBuilder(
    column: $table.onboardingDone,
    builder: (column) => column,
  );

  GeneratedColumn<double> get kcalGoal =>
      $composableBuilder(column: $table.kcalGoal, builder: (column) => column);

  GeneratedColumn<double> get proteinGoalG => $composableBuilder(
    column: $table.proteinGoalG,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fatGoalG =>
      $composableBuilder(column: $table.fatGoalG, builder: (column) => column);

  GeneratedColumn<double> get carbsGoalG => $composableBuilder(
    column: $table.carbsGoalG,
    builder: (column) => column,
  );

  GeneratedColumn<int> get waterGoalMl => $composableBuilder(
    column: $table.waterGoalMl,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get aiConsentGranted => $composableBuilder(
    column: $table.aiConsentGranted,
    builder: (column) => column,
  );

  GeneratedColumn<String> get aiAttemptDay => $composableBuilder(
    column: $table.aiAttemptDay,
    builder: (column) => column,
  );

  GeneratedColumn<int> get aiAttemptCount => $composableBuilder(
    column: $table.aiAttemptCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get crashlyticsConsentGranted => $composableBuilder(
    column: $table.crashlyticsConsentGranted,
    builder: (column) => column,
  );
}

class $$SettingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTableTable,
          SettingsRow,
          $$SettingsTableTableFilterComposer,
          $$SettingsTableTableOrderingComposer,
          $$SettingsTableTableAnnotationComposer,
          $$SettingsTableTableCreateCompanionBuilder,
          $$SettingsTableTableUpdateCompanionBuilder,
          (
            SettingsRow,
            BaseReferences<_$AppDatabase, $SettingsTableTable, SettingsRow>,
          ),
          SettingsRow,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableTableManager(_$AppDatabase db, $SettingsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> locale = const Value.absent(),
                Value<String> theme = const Value.absent(),
                Value<bool> onboardingDone = const Value.absent(),
                Value<double?> kcalGoal = const Value.absent(),
                Value<double?> proteinGoalG = const Value.absent(),
                Value<double?> fatGoalG = const Value.absent(),
                Value<double?> carbsGoalG = const Value.absent(),
                Value<int?> waterGoalMl = const Value.absent(),
                Value<bool> aiConsentGranted = const Value.absent(),
                Value<String?> aiAttemptDay = const Value.absent(),
                Value<int> aiAttemptCount = const Value.absent(),
                Value<bool> crashlyticsConsentGranted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SettingsTableCompanion(
                id: id,
                locale: locale,
                theme: theme,
                onboardingDone: onboardingDone,
                kcalGoal: kcalGoal,
                proteinGoalG: proteinGoalG,
                fatGoalG: fatGoalG,
                carbsGoalG: carbsGoalG,
                waterGoalMl: waterGoalMl,
                aiConsentGranted: aiConsentGranted,
                aiAttemptDay: aiAttemptDay,
                aiAttemptCount: aiAttemptCount,
                crashlyticsConsentGranted: crashlyticsConsentGranted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> locale = const Value.absent(),
                Value<String> theme = const Value.absent(),
                Value<bool> onboardingDone = const Value.absent(),
                Value<double?> kcalGoal = const Value.absent(),
                Value<double?> proteinGoalG = const Value.absent(),
                Value<double?> fatGoalG = const Value.absent(),
                Value<double?> carbsGoalG = const Value.absent(),
                Value<int?> waterGoalMl = const Value.absent(),
                Value<bool> aiConsentGranted = const Value.absent(),
                Value<String?> aiAttemptDay = const Value.absent(),
                Value<int> aiAttemptCount = const Value.absent(),
                Value<bool> crashlyticsConsentGranted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SettingsTableCompanion.insert(
                id: id,
                locale: locale,
                theme: theme,
                onboardingDone: onboardingDone,
                kcalGoal: kcalGoal,
                proteinGoalG: proteinGoalG,
                fatGoalG: fatGoalG,
                carbsGoalG: carbsGoalG,
                waterGoalMl: waterGoalMl,
                aiConsentGranted: aiConsentGranted,
                aiAttemptDay: aiAttemptDay,
                aiAttemptCount: aiAttemptCount,
                crashlyticsConsentGranted: crashlyticsConsentGranted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTableTable, SettingsRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SettingsTableTable,
                    SettingsRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTableTable,
      SettingsRow,
      $$SettingsTableTableFilterComposer,
      $$SettingsTableTableOrderingComposer,
      $$SettingsTableTableAnnotationComposer,
      $$SettingsTableTableCreateCompanionBuilder,
      $$SettingsTableTableUpdateCompanionBuilder,
      (
        SettingsRow,
        BaseReferences<_$AppDatabase, $SettingsTableTable, SettingsRow>,
      ),
      SettingsRow,
      PrefetchHooks Function()
    >;
typedef $$MealsTableTableCreateCompanionBuilder = MealsTableCompanion Function({
  required String id,
  required String title,
  required String category,
  required String eatenAtUtc,
  required String localDay,
  required String source,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$MealsTableTableUpdateCompanionBuilder = MealsTableCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<String> category,
  Value<String> eatenAtUtc,
  Value<String> localDay,
  Value<String> source,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$MealsTableTableReferences
    extends BaseReferences<_$AppDatabase, $MealsTableTable, MealRow> {
  $$MealsTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MealItemsTableTable, List<MealItemRow>>
  _mealItemsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mealItemsTable,
    aliasName: 'meals__id__meal_items__meal_id',
  );

  $$MealItemsTableTableProcessedTableManager get mealItemsTableRefs {
    final manager = $$MealItemsTableTableTableManager(
      $_db,
      $_db.mealItemsTable,
    ).filter((f) => f.mealId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mealItemsTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MealsTableTableFilterComposer
    extends Composer<_$AppDatabase, $MealsTableTable> {
  $$MealsTableTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eatenAtUtc => $composableBuilder(
    column: $table.eatenAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDay => $composableBuilder(
    column: $table.localDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> mealItemsTableRefs(
    Expression<bool> Function($$MealItemsTableTableFilterComposer f) f,
  ) {
    final $$MealItemsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealItemsTable,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealItemsTableTableFilterComposer(
            $db: $db,
            $table: $db.mealItemsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MealsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MealsTableTable> {
  $$MealsTableTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eatenAtUtc => $composableBuilder(
    column: $table.eatenAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDay => $composableBuilder(
    column: $table.localDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MealsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealsTableTable> {
  $$MealsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get eatenAtUtc => $composableBuilder(
    column: $table.eatenAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localDay =>
      $composableBuilder(column: $table.localDay, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> mealItemsTableRefs<T extends Object>(
    Expression<T> Function($$MealItemsTableTableAnnotationComposer a) f,
  ) {
    final $$MealItemsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealItemsTable,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealItemsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.mealItemsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MealsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealsTableTable,
          MealRow,
          $$MealsTableTableFilterComposer,
          $$MealsTableTableOrderingComposer,
          $$MealsTableTableAnnotationComposer,
          $$MealsTableTableCreateCompanionBuilder,
          $$MealsTableTableUpdateCompanionBuilder,
          (MealRow, $$MealsTableTableReferences),
          MealRow,
          PrefetchHooks Function({bool mealItemsTableRefs})
        > {
  $$MealsTableTableTableManager(_$AppDatabase db, $MealsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> eatenAtUtc = const Value.absent(),
                Value<String> localDay = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealsTableCompanion(
                id: id,
                title: title,
                category: category,
                eatenAtUtc: eatenAtUtc,
                localDay: localDay,
                source: source,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String category,
                required String eatenAtUtc,
                required String localDay,
                required String source,
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => MealsTableCompanion.insert(
                id: id,
                title: title,
                category: category,
                eatenAtUtc: eatenAtUtc,
                localDay: localDay,
                source: source,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealsTableTable, MealRow>(table),
                  $$MealsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealItemsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (mealItemsTableRefs) db.mealItemsTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (mealItemsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      MealRow,
                      $MealsTableTable,
                      MealItemRow,
                      $MealItemsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$MealsTableTableReferences
                          ._mealItemsTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MealsTableTableReferences(
                            db,
                            table,
                            p0,
                          ).mealItemsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'meal_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MealsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealsTableTable,
      MealRow,
      $$MealsTableTableFilterComposer,
      $$MealsTableTableOrderingComposer,
      $$MealsTableTableAnnotationComposer,
      $$MealsTableTableCreateCompanionBuilder,
      $$MealsTableTableUpdateCompanionBuilder,
      (MealRow, $$MealsTableTableReferences),
      MealRow,
      PrefetchHooks Function({bool mealItemsTableRefs})
    >;
typedef $$MealItemsTableTableCreateCompanionBuilder =
    MealItemsTableCompanion Function({
      required String id,
      required String mealId,
      required String name,
      required double grams,
      required double kcal100g,
      required double protein100g,
      required double fat100g,
      required double carbs100g,
      Value<String?> foodId,
      required String nutritionSource,
      required int position,
      Value<int> rowid,
    });
typedef $$MealItemsTableTableUpdateCompanionBuilder =
    MealItemsTableCompanion Function({
      Value<String> id,
      Value<String> mealId,
      Value<String> name,
      Value<double> grams,
      Value<double> kcal100g,
      Value<double> protein100g,
      Value<double> fat100g,
      Value<double> carbs100g,
      Value<String?> foodId,
      Value<String> nutritionSource,
      Value<int> position,
      Value<int> rowid,
    });

final class $$MealItemsTableTableReferences
    extends BaseReferences<_$AppDatabase, $MealItemsTableTable, MealItemRow> {
  $$MealItemsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MealsTableTable _mealIdTable(_$AppDatabase db) =>
      db.mealsTable.createAlias('meal_items__meal_id__meals__id');

  $$MealsTableTableProcessedTableManager get mealId {
    final $_column = $_itemColumn<String>('meal_id')!;

    final manager = $$MealsTableTableTableManager(
      $_db,
      $_db.mealsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mealIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MealItemsTableTableFilterComposer
    extends Composer<_$AppDatabase, $MealItemsTableTable> {
  $$MealItemsTableTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal100g => $composableBuilder(
    column: $table.kcal100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get protein100g => $composableBuilder(
    column: $table.protein100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fat100g => $composableBuilder(
    column: $table.fat100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbs100g => $composableBuilder(
    column: $table.carbs100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nutritionSource => $composableBuilder(
    column: $table.nutritionSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  $$MealsTableTableFilterComposer get mealId {
    final $$MealsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.mealsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableTableFilterComposer(
            $db: $db,
            $table: $db.mealsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealItemsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MealItemsTableTable> {
  $$MealItemsTableTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal100g => $composableBuilder(
    column: $table.kcal100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get protein100g => $composableBuilder(
    column: $table.protein100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fat100g => $composableBuilder(
    column: $table.fat100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbs100g => $composableBuilder(
    column: $table.carbs100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nutritionSource => $composableBuilder(
    column: $table.nutritionSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  $$MealsTableTableOrderingComposer get mealId {
    final $$MealsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.mealsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableTableOrderingComposer(
            $db: $db,
            $table: $db.mealsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealItemsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealItemsTableTable> {
  $$MealItemsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get grams =>
      $composableBuilder(column: $table.grams, builder: (column) => column);

  GeneratedColumn<double> get kcal100g =>
      $composableBuilder(column: $table.kcal100g, builder: (column) => column);

  GeneratedColumn<double> get protein100g => $composableBuilder(
    column: $table.protein100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fat100g =>
      $composableBuilder(column: $table.fat100g, builder: (column) => column);

  GeneratedColumn<double> get carbs100g =>
      $composableBuilder(column: $table.carbs100g, builder: (column) => column);

  GeneratedColumn<String> get foodId =>
      $composableBuilder(column: $table.foodId, builder: (column) => column);

  GeneratedColumn<String> get nutritionSource => $composableBuilder(
    column: $table.nutritionSource,
    builder: (column) => column,
  );

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  $$MealsTableTableAnnotationComposer get mealId {
    final $$MealsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.mealsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.mealsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealItemsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealItemsTableTable,
          MealItemRow,
          $$MealItemsTableTableFilterComposer,
          $$MealItemsTableTableOrderingComposer,
          $$MealItemsTableTableAnnotationComposer,
          $$MealItemsTableTableCreateCompanionBuilder,
          $$MealItemsTableTableUpdateCompanionBuilder,
          (MealItemRow, $$MealItemsTableTableReferences),
          MealItemRow,
          PrefetchHooks Function({bool mealId})
        > {
  $$MealItemsTableTableTableManager(
    _$AppDatabase db,
    $MealItemsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealItemsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealItemsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealItemsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> mealId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> grams = const Value.absent(),
                Value<double> kcal100g = const Value.absent(),
                Value<double> protein100g = const Value.absent(),
                Value<double> fat100g = const Value.absent(),
                Value<double> carbs100g = const Value.absent(),
                Value<String?> foodId = const Value.absent(),
                Value<String> nutritionSource = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealItemsTableCompanion(
                id: id,
                mealId: mealId,
                name: name,
                grams: grams,
                kcal100g: kcal100g,
                protein100g: protein100g,
                fat100g: fat100g,
                carbs100g: carbs100g,
                foodId: foodId,
                nutritionSource: nutritionSource,
                position: position,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String mealId,
                required String name,
                required double grams,
                required double kcal100g,
                required double protein100g,
                required double fat100g,
                required double carbs100g,
                Value<String?> foodId = const Value.absent(),
                required String nutritionSource,
                required int position,
                Value<int> rowid = const Value.absent(),
              }) => MealItemsTableCompanion.insert(
                id: id,
                mealId: mealId,
                name: name,
                grams: grams,
                kcal100g: kcal100g,
                protein100g: protein100g,
                fat100g: fat100g,
                carbs100g: carbs100g,
                foodId: foodId,
                nutritionSource: nutritionSource,
                position: position,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealItemsTableTable, MealItemRow>(table),
                  $$MealItemsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealId = false}) {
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
                    if (mealId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.mealId,
                        referencedTable: $$MealItemsTableTableReferences
                            ._mealIdTable(db),
                        referencedColumn: $$MealItemsTableTableReferences
                            ._mealIdTable(db)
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

typedef $$MealItemsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealItemsTableTable,
      MealItemRow,
      $$MealItemsTableTableFilterComposer,
      $$MealItemsTableTableOrderingComposer,
      $$MealItemsTableTableAnnotationComposer,
      $$MealItemsTableTableCreateCompanionBuilder,
      $$MealItemsTableTableUpdateCompanionBuilder,
      (MealItemRow, $$MealItemsTableTableReferences),
      MealItemRow,
      PrefetchHooks Function({bool mealId})
    >;
typedef $$FoodsTableTableCreateCompanionBuilder = FoodsTableCompanion Function({
  required String id,
  required String namePl,
  required String nameEn,
  required double kcal100g,
  required double protein100g,
  required double fat100g,
  required double carbs100g,
  required String source,
  Value<String?> externalId,
  required String provenance,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$FoodsTableTableUpdateCompanionBuilder = FoodsTableCompanion Function({
  Value<String> id,
  Value<String> namePl,
  Value<String> nameEn,
  Value<double> kcal100g,
  Value<double> protein100g,
  Value<double> fat100g,
  Value<double> carbs100g,
  Value<String> source,
  Value<String?> externalId,
  Value<String> provenance,
  Value<String> updatedAt,
  Value<int> rowid,
});

class $$FoodsTableTableFilterComposer
    extends Composer<_$AppDatabase, $FoodsTableTable> {
  $$FoodsTableTableFilterComposer({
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

  ColumnFilters<String> get namePl => $composableBuilder(
    column: $table.namePl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal100g => $composableBuilder(
    column: $table.kcal100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get protein100g => $composableBuilder(
    column: $table.protein100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fat100g => $composableBuilder(
    column: $table.fat100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbs100g => $composableBuilder(
    column: $table.carbs100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get provenance => $composableBuilder(
    column: $table.provenance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FoodsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodsTableTable> {
  $$FoodsTableTableOrderingComposer({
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

  ColumnOrderings<String> get namePl => $composableBuilder(
    column: $table.namePl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal100g => $composableBuilder(
    column: $table.kcal100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get protein100g => $composableBuilder(
    column: $table.protein100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fat100g => $composableBuilder(
    column: $table.fat100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbs100g => $composableBuilder(
    column: $table.carbs100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get provenance => $composableBuilder(
    column: $table.provenance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FoodsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodsTableTable> {
  $$FoodsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get namePl =>
      $composableBuilder(column: $table.namePl, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<double> get kcal100g =>
      $composableBuilder(column: $table.kcal100g, builder: (column) => column);

  GeneratedColumn<double> get protein100g => $composableBuilder(
    column: $table.protein100g,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fat100g =>
      $composableBuilder(column: $table.fat100g, builder: (column) => column);

  GeneratedColumn<double> get carbs100g =>
      $composableBuilder(column: $table.carbs100g, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get provenance => $composableBuilder(
    column: $table.provenance,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$FoodsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodsTableTable,
          FoodRow,
          $$FoodsTableTableFilterComposer,
          $$FoodsTableTableOrderingComposer,
          $$FoodsTableTableAnnotationComposer,
          $$FoodsTableTableCreateCompanionBuilder,
          $$FoodsTableTableUpdateCompanionBuilder,
          (FoodRow, BaseReferences<_$AppDatabase, $FoodsTableTable, FoodRow>),
          FoodRow,
          PrefetchHooks Function()
        > {
  $$FoodsTableTableTableManager(_$AppDatabase db, $FoodsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> namePl = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<double> kcal100g = const Value.absent(),
                Value<double> protein100g = const Value.absent(),
                Value<double> fat100g = const Value.absent(),
                Value<double> carbs100g = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> externalId = const Value.absent(),
                Value<String> provenance = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodsTableCompanion(
                id: id,
                namePl: namePl,
                nameEn: nameEn,
                kcal100g: kcal100g,
                protein100g: protein100g,
                fat100g: fat100g,
                carbs100g: carbs100g,
                source: source,
                externalId: externalId,
                provenance: provenance,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String namePl,
                required String nameEn,
                required double kcal100g,
                required double protein100g,
                required double fat100g,
                required double carbs100g,
                required String source,
                Value<String?> externalId = const Value.absent(),
                required String provenance,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => FoodsTableCompanion.insert(
                id: id,
                namePl: namePl,
                nameEn: nameEn,
                kcal100g: kcal100g,
                protein100g: protein100g,
                fat100g: fat100g,
                carbs100g: carbs100g,
                source: source,
                externalId: externalId,
                provenance: provenance,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FoodsTableTable, FoodRow>(table),
                  BaseReferences<_$AppDatabase, $FoodsTableTable, FoodRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FoodsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodsTableTable,
      FoodRow,
      $$FoodsTableTableFilterComposer,
      $$FoodsTableTableOrderingComposer,
      $$FoodsTableTableAnnotationComposer,
      $$FoodsTableTableCreateCompanionBuilder,
      $$FoodsTableTableUpdateCompanionBuilder,
      (FoodRow, BaseReferences<_$AppDatabase, $FoodsTableTable, FoodRow>),
      FoodRow,
      PrefetchHooks Function()
    >;
typedef $$WeightEntriesTableTableCreateCompanionBuilder =
    WeightEntriesTableCompanion Function({
      required String id,
      required String measuredAtUtc,
      required String localDay,
      required double kg,
      Value<int> rowid,
    });
typedef $$WeightEntriesTableTableUpdateCompanionBuilder =
    WeightEntriesTableCompanion Function({
      Value<String> id,
      Value<String> measuredAtUtc,
      Value<String> localDay,
      Value<double> kg,
      Value<int> rowid,
    });

class $$WeightEntriesTableTableFilterComposer
    extends Composer<_$AppDatabase, $WeightEntriesTableTable> {
  $$WeightEntriesTableTableFilterComposer({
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

  ColumnFilters<String> get measuredAtUtc => $composableBuilder(
    column: $table.measuredAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDay => $composableBuilder(
    column: $table.localDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kg => $composableBuilder(
    column: $table.kg,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WeightEntriesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $WeightEntriesTableTable> {
  $$WeightEntriesTableTableOrderingComposer({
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

  ColumnOrderings<String> get measuredAtUtc => $composableBuilder(
    column: $table.measuredAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDay => $composableBuilder(
    column: $table.localDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kg => $composableBuilder(
    column: $table.kg,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WeightEntriesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeightEntriesTableTable> {
  $$WeightEntriesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get measuredAtUtc => $composableBuilder(
    column: $table.measuredAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localDay =>
      $composableBuilder(column: $table.localDay, builder: (column) => column);

  GeneratedColumn<double> get kg =>
      $composableBuilder(column: $table.kg, builder: (column) => column);
}

class $$WeightEntriesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WeightEntriesTableTable,
          WeightEntryRow,
          $$WeightEntriesTableTableFilterComposer,
          $$WeightEntriesTableTableOrderingComposer,
          $$WeightEntriesTableTableAnnotationComposer,
          $$WeightEntriesTableTableCreateCompanionBuilder,
          $$WeightEntriesTableTableUpdateCompanionBuilder,
          (
            WeightEntryRow,
            BaseReferences<
              _$AppDatabase,
              $WeightEntriesTableTable,
              WeightEntryRow
            >,
          ),
          WeightEntryRow,
          PrefetchHooks Function()
        > {
  $$WeightEntriesTableTableTableManager(
    _$AppDatabase db,
    $WeightEntriesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeightEntriesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeightEntriesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeightEntriesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> measuredAtUtc = const Value.absent(),
                Value<String> localDay = const Value.absent(),
                Value<double> kg = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WeightEntriesTableCompanion(
                id: id,
                measuredAtUtc: measuredAtUtc,
                localDay: localDay,
                kg: kg,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String measuredAtUtc,
                required String localDay,
                required double kg,
                Value<int> rowid = const Value.absent(),
              }) => WeightEntriesTableCompanion.insert(
                id: id,
                measuredAtUtc: measuredAtUtc,
                localDay: localDay,
                kg: kg,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WeightEntriesTableTable, WeightEntryRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $WeightEntriesTableTable,
                    WeightEntryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WeightEntriesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WeightEntriesTableTable,
      WeightEntryRow,
      $$WeightEntriesTableTableFilterComposer,
      $$WeightEntriesTableTableOrderingComposer,
      $$WeightEntriesTableTableAnnotationComposer,
      $$WeightEntriesTableTableCreateCompanionBuilder,
      $$WeightEntriesTableTableUpdateCompanionBuilder,
      (
        WeightEntryRow,
        BaseReferences<_$AppDatabase, $WeightEntriesTableTable, WeightEntryRow>,
      ),
      WeightEntryRow,
      PrefetchHooks Function()
    >;
typedef $$WaterEntriesTableTableCreateCompanionBuilder =
    WaterEntriesTableCompanion Function({
      required String id,
      required String consumedAtUtc,
      required String localDay,
      required int ml,
      Value<int> rowid,
    });
typedef $$WaterEntriesTableTableUpdateCompanionBuilder =
    WaterEntriesTableCompanion Function({
      Value<String> id,
      Value<String> consumedAtUtc,
      Value<String> localDay,
      Value<int> ml,
      Value<int> rowid,
    });

class $$WaterEntriesTableTableFilterComposer
    extends Composer<_$AppDatabase, $WaterEntriesTableTable> {
  $$WaterEntriesTableTableFilterComposer({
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

  ColumnFilters<String> get consumedAtUtc => $composableBuilder(
    column: $table.consumedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDay => $composableBuilder(
    column: $table.localDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ml => $composableBuilder(
    column: $table.ml,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WaterEntriesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $WaterEntriesTableTable> {
  $$WaterEntriesTableTableOrderingComposer({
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

  ColumnOrderings<String> get consumedAtUtc => $composableBuilder(
    column: $table.consumedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDay => $composableBuilder(
    column: $table.localDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ml => $composableBuilder(
    column: $table.ml,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WaterEntriesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $WaterEntriesTableTable> {
  $$WaterEntriesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get consumedAtUtc => $composableBuilder(
    column: $table.consumedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localDay =>
      $composableBuilder(column: $table.localDay, builder: (column) => column);

  GeneratedColumn<int> get ml =>
      $composableBuilder(column: $table.ml, builder: (column) => column);
}

class $$WaterEntriesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WaterEntriesTableTable,
          WaterEntryRow,
          $$WaterEntriesTableTableFilterComposer,
          $$WaterEntriesTableTableOrderingComposer,
          $$WaterEntriesTableTableAnnotationComposer,
          $$WaterEntriesTableTableCreateCompanionBuilder,
          $$WaterEntriesTableTableUpdateCompanionBuilder,
          (
            WaterEntryRow,
            BaseReferences<
              _$AppDatabase,
              $WaterEntriesTableTable,
              WaterEntryRow
            >,
          ),
          WaterEntryRow,
          PrefetchHooks Function()
        > {
  $$WaterEntriesTableTableTableManager(
    _$AppDatabase db,
    $WaterEntriesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WaterEntriesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WaterEntriesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WaterEntriesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> consumedAtUtc = const Value.absent(),
                Value<String> localDay = const Value.absent(),
                Value<int> ml = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WaterEntriesTableCompanion(
                id: id,
                consumedAtUtc: consumedAtUtc,
                localDay: localDay,
                ml: ml,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String consumedAtUtc,
                required String localDay,
                required int ml,
                Value<int> rowid = const Value.absent(),
              }) => WaterEntriesTableCompanion.insert(
                id: id,
                consumedAtUtc: consumedAtUtc,
                localDay: localDay,
                ml: ml,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WaterEntriesTableTable, WaterEntryRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $WaterEntriesTableTable,
                    WaterEntryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WaterEntriesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WaterEntriesTableTable,
      WaterEntryRow,
      $$WaterEntriesTableTableFilterComposer,
      $$WaterEntriesTableTableOrderingComposer,
      $$WaterEntriesTableTableAnnotationComposer,
      $$WaterEntriesTableTableCreateCompanionBuilder,
      $$WaterEntriesTableTableUpdateCompanionBuilder,
      (
        WaterEntryRow,
        BaseReferences<_$AppDatabase, $WaterEntriesTableTable, WaterEntryRow>,
      ),
      WaterEntryRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SettingsTableTableTableManager get settingsTable =>
      $$SettingsTableTableTableManager(_db, _db.settingsTable);
  $$MealsTableTableTableManager get mealsTable =>
      $$MealsTableTableTableManager(_db, _db.mealsTable);
  $$MealItemsTableTableTableManager get mealItemsTable =>
      $$MealItemsTableTableTableManager(_db, _db.mealItemsTable);
  $$FoodsTableTableTableManager get foodsTable =>
      $$FoodsTableTableTableManager(_db, _db.foodsTable);
  $$WeightEntriesTableTableTableManager get weightEntriesTable =>
      $$WeightEntriesTableTableTableManager(_db, _db.weightEntriesTable);
  $$WaterEntriesTableTableTableManager get waterEntriesTable =>
      $$WaterEntriesTableTableTableManager(_db, _db.waterEntriesTable);
}
