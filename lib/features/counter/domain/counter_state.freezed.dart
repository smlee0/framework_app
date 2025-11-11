// coverage:ignore-file
// GENERATED CODE - MANUAL STUB (Freezed replacement)

part of 'counter_state.dart';

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CounterState {
  int get value => throw _privateConstructorUsedError;
  AsyncValue<void> get status => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $CounterStateCopyWith<CounterState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CounterStateCopyWith<$Res> {
  factory $CounterStateCopyWith(
          CounterState value, $Res Function(CounterState) then) =
      _$CounterStateCopyWithImpl<$Res>;
  $Res call({int value, AsyncValue<void> status});
}

/// @nodoc
class _$CounterStateCopyWithImpl<$Res> implements $CounterStateCopyWith<$Res> {
  _$CounterStateCopyWithImpl(this._value, this._then);

  final CounterState _value;
  final $Res Function(CounterState) _then;

  @override
  $Res call({
    Object? value = freezed,
    Object? status = freezed,
  }) {
    return _then(_value.copyWith(
      value: value == freezed
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as int,
      status: status == freezed
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as AsyncValue<void>,
    ));
  }
}

/// @nodoc
abstract class _$$_CounterStateCopyWith<$Res>
    implements $CounterStateCopyWith<$Res> {
  factory _$$_CounterStateCopyWith(
          _$_CounterState value, $Res Function(_$_CounterState) then) =
      __$$_CounterStateCopyWithImpl<$Res>;
  @override
  $Res call({int value, AsyncValue<void> status});
}

/// @nodoc
class __$$_CounterStateCopyWithImpl<$Res>
    extends _$CounterStateCopyWithImpl<$Res>
    implements _$$_CounterStateCopyWith<$Res> {
  __$$_CounterStateCopyWithImpl(
      _$_CounterState _value, $Res Function(_$_CounterState) _then)
      : super(_value, (v) => _then(v as _$_CounterState));

  @override
  _$_CounterState get _value => super._value as _$_CounterState;

  @override
  $Res call({
    Object? value = freezed,
    Object? status = freezed,
  }) {
    return _then(_$_CounterState(
      value: value == freezed
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as int,
      status: status == freezed
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as AsyncValue<void>,
    ));
  }
}

/// @nodoc

class _$_CounterState extends _CounterState {
  const _$_CounterState(
      {this.value = 0, this.status = const AsyncData<void>(null)})
      : super._();

  @override
  @JsonKey()
  final int value;
  @override
  @JsonKey()
  final AsyncValue<void> status;

  @override
  String toString() {
    return 'CounterState(value: $value, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is _$_CounterState &&
        other.value == value &&
        other.status == status;
  }

  @override
  int get hashCode => Object.hash(runtimeType, value, status);

  @JsonKey(ignore: true)
  @override
  _$$_CounterStateCopyWith<_$_CounterState> get copyWith =>
      __$$_CounterStateCopyWithImpl<_$_CounterState>(this, _$identity);
}

/// @nodoc
abstract class _CounterState extends CounterState {
  const factory _CounterState(
      {final int value,
      final AsyncValue<void> status}) = _$_CounterState;
  const _CounterState._() : super._();

  @override
  int get value => throw _privateConstructorUsedError;
  @override
  AsyncValue<void> get status => throw _privateConstructorUsedError;
  @override
  @JsonKey(ignore: true)
  _$$_CounterStateCopyWith<_$_CounterState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
class _privateConstructorUsedError extends UnsupportedError {
  _privateConstructorUsedError()
      : super(
            'It seems like you constructed your class using `MyClass._()`. '
            'This constructor is only meant to be used by Freezed and you are not supposed to need it.\n'
            'Please check the documentation here for more information: https://github.com/rrousselGit/freezed');
}
