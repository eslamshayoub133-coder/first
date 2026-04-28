// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weather_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeatherState {

 List<String> get savedCities;
/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeatherStateCopyWith<WeatherState> get copyWith => _$WeatherStateCopyWithImpl<WeatherState>(this as WeatherState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeatherState&&const DeepCollectionEquality().equals(other.savedCities, savedCities));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(savedCities));

@override
String toString() {
  return 'WeatherState(savedCities: $savedCities)';
}


}

/// @nodoc
abstract mixin class $WeatherStateCopyWith<$Res>  {
  factory $WeatherStateCopyWith(WeatherState value, $Res Function(WeatherState) _then) = _$WeatherStateCopyWithImpl;
@useResult
$Res call({
 List<String> savedCities
});




}
/// @nodoc
class _$WeatherStateCopyWithImpl<$Res>
    implements $WeatherStateCopyWith<$Res> {
  _$WeatherStateCopyWithImpl(this._self, this._then);

  final WeatherState _self;
  final $Res Function(WeatherState) _then;

/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? savedCities = null,}) {
  return _then(_self.copyWith(
savedCities: null == savedCities ? _self.savedCities : savedCities // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [WeatherState].
extension WeatherStatePatterns on WeatherState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Loaded value)?  loaded,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Loaded value)  loaded,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Loaded():
return loaded(_that);case _Error():
return error(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Loaded value)?  loaded,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<String> savedCities)?  initial,TResult Function( List<String> savedCities)?  loading,TResult Function( WeatherModel weather,  List<String> savedCities)?  loaded,TResult Function( String message,  List<String> savedCities)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.savedCities);case _Loading() when loading != null:
return loading(_that.savedCities);case _Loaded() when loaded != null:
return loaded(_that.weather,_that.savedCities);case _Error() when error != null:
return error(_that.message,_that.savedCities);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<String> savedCities)  initial,required TResult Function( List<String> savedCities)  loading,required TResult Function( WeatherModel weather,  List<String> savedCities)  loaded,required TResult Function( String message,  List<String> savedCities)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.savedCities);case _Loading():
return loading(_that.savedCities);case _Loaded():
return loaded(_that.weather,_that.savedCities);case _Error():
return error(_that.message,_that.savedCities);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<String> savedCities)?  initial,TResult? Function( List<String> savedCities)?  loading,TResult? Function( WeatherModel weather,  List<String> savedCities)?  loaded,TResult? Function( String message,  List<String> savedCities)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.savedCities);case _Loading() when loading != null:
return loading(_that.savedCities);case _Loaded() when loaded != null:
return loaded(_that.weather,_that.savedCities);case _Error() when error != null:
return error(_that.message,_that.savedCities);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements WeatherState {
  const _Initial({final  List<String> savedCities = const []}): _savedCities = savedCities;
  

 final  List<String> _savedCities;
@override@JsonKey() List<String> get savedCities {
  if (_savedCities is EqualUnmodifiableListView) return _savedCities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_savedCities);
}


/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&const DeepCollectionEquality().equals(other._savedCities, _savedCities));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_savedCities));

@override
String toString() {
  return 'WeatherState.initial(savedCities: $savedCities)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $WeatherStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 List<String> savedCities
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? savedCities = null,}) {
  return _then(_Initial(
savedCities: null == savedCities ? _self._savedCities : savedCities // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class _Loading implements WeatherState {
  const _Loading({final  List<String> savedCities = const []}): _savedCities = savedCities;
  

 final  List<String> _savedCities;
@override@JsonKey() List<String> get savedCities {
  if (_savedCities is EqualUnmodifiableListView) return _savedCities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_savedCities);
}


/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadingCopyWith<_Loading> get copyWith => __$LoadingCopyWithImpl<_Loading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading&&const DeepCollectionEquality().equals(other._savedCities, _savedCities));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_savedCities));

@override
String toString() {
  return 'WeatherState.loading(savedCities: $savedCities)';
}


}

/// @nodoc
abstract mixin class _$LoadingCopyWith<$Res> implements $WeatherStateCopyWith<$Res> {
  factory _$LoadingCopyWith(_Loading value, $Res Function(_Loading) _then) = __$LoadingCopyWithImpl;
@override @useResult
$Res call({
 List<String> savedCities
});




}
/// @nodoc
class __$LoadingCopyWithImpl<$Res>
    implements _$LoadingCopyWith<$Res> {
  __$LoadingCopyWithImpl(this._self, this._then);

  final _Loading _self;
  final $Res Function(_Loading) _then;

/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? savedCities = null,}) {
  return _then(_Loading(
savedCities: null == savedCities ? _self._savedCities : savedCities // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class _Loaded implements WeatherState {
  const _Loaded(this.weather, {final  List<String> savedCities = const []}): _savedCities = savedCities;
  

 final  WeatherModel weather;
 final  List<String> _savedCities;
@override@JsonKey() List<String> get savedCities {
  if (_savedCities is EqualUnmodifiableListView) return _savedCities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_savedCities);
}


/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&(identical(other.weather, weather) || other.weather == weather)&&const DeepCollectionEquality().equals(other._savedCities, _savedCities));
}


@override
int get hashCode => Object.hash(runtimeType,weather,const DeepCollectionEquality().hash(_savedCities));

@override
String toString() {
  return 'WeatherState.loaded(weather: $weather, savedCities: $savedCities)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $WeatherStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@override @useResult
$Res call({
 WeatherModel weather, List<String> savedCities
});


$WeatherModelCopyWith<$Res> get weather;

}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weather = null,Object? savedCities = null,}) {
  return _then(_Loaded(
null == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as WeatherModel,savedCities: null == savedCities ? _self._savedCities : savedCities // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WeatherModelCopyWith<$Res> get weather {
  
  return $WeatherModelCopyWith<$Res>(_self.weather, (value) {
    return _then(_self.copyWith(weather: value));
  });
}
}

/// @nodoc


class _Error implements WeatherState {
  const _Error(this.message, {final  List<String> savedCities = const []}): _savedCities = savedCities;
  

 final  String message;
 final  List<String> _savedCities;
@override@JsonKey() List<String> get savedCities {
  if (_savedCities is EqualUnmodifiableListView) return _savedCities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_savedCities);
}


/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._savedCities, _savedCities));
}


@override
int get hashCode => Object.hash(runtimeType,message,const DeepCollectionEquality().hash(_savedCities));

@override
String toString() {
  return 'WeatherState.error(message: $message, savedCities: $savedCities)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $WeatherStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@override @useResult
$Res call({
 String message, List<String> savedCities
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? savedCities = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,savedCities: null == savedCities ? _self._savedCities : savedCities // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
