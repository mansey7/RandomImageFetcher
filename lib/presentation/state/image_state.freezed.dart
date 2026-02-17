// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImageState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ImageState()';
}


}

/// @nodoc
class $ImageStateCopyWith<$Res>  {
$ImageStateCopyWith(ImageState _, $Res Function(ImageState) __);
}


/// Adds pattern-matching-related methods to [ImageState].
extension ImageStatePatterns on ImageState {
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
return error(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( RandomImage? previousImage,  Color? previousColor)?  loading,TResult Function( RandomImage image,  Color dominantColor)?  loaded,TResult Function( String message,  RandomImage? previousImage,  Color? previousColor)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading(_that.previousImage,_that.previousColor);case _Loaded() when loaded != null:
return loaded(_that.image,_that.dominantColor);case _Error() when error != null:
return error(_that.message,_that.previousImage,_that.previousColor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( RandomImage? previousImage,  Color? previousColor)  loading,required TResult Function( RandomImage image,  Color dominantColor)  loaded,required TResult Function( String message,  RandomImage? previousImage,  Color? previousColor)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading(_that.previousImage,_that.previousColor);case _Loaded():
return loaded(_that.image,_that.dominantColor);case _Error():
return error(_that.message,_that.previousImage,_that.previousColor);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( RandomImage? previousImage,  Color? previousColor)?  loading,TResult? Function( RandomImage image,  Color dominantColor)?  loaded,TResult? Function( String message,  RandomImage? previousImage,  Color? previousColor)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading(_that.previousImage,_that.previousColor);case _Loaded() when loaded != null:
return loaded(_that.image,_that.dominantColor);case _Error() when error != null:
return error(_that.message,_that.previousImage,_that.previousColor);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ImageState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ImageState.initial()';
}


}




/// @nodoc


class _Loading implements ImageState {
  const _Loading({this.previousImage, this.previousColor});
  

 final  RandomImage? previousImage;
 final  Color? previousColor;

/// Create a copy of ImageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadingCopyWith<_Loading> get copyWith => __$LoadingCopyWithImpl<_Loading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading&&(identical(other.previousImage, previousImage) || other.previousImage == previousImage)&&(identical(other.previousColor, previousColor) || other.previousColor == previousColor));
}


@override
int get hashCode => Object.hash(runtimeType,previousImage,previousColor);

@override
String toString() {
  return 'ImageState.loading(previousImage: $previousImage, previousColor: $previousColor)';
}


}

/// @nodoc
abstract mixin class _$LoadingCopyWith<$Res> implements $ImageStateCopyWith<$Res> {
  factory _$LoadingCopyWith(_Loading value, $Res Function(_Loading) _then) = __$LoadingCopyWithImpl;
@useResult
$Res call({
 RandomImage? previousImage, Color? previousColor
});




}
/// @nodoc
class __$LoadingCopyWithImpl<$Res>
    implements _$LoadingCopyWith<$Res> {
  __$LoadingCopyWithImpl(this._self, this._then);

  final _Loading _self;
  final $Res Function(_Loading) _then;

/// Create a copy of ImageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? previousImage = freezed,Object? previousColor = freezed,}) {
  return _then(_Loading(
previousImage: freezed == previousImage ? _self.previousImage : previousImage // ignore: cast_nullable_to_non_nullable
as RandomImage?,previousColor: freezed == previousColor ? _self.previousColor : previousColor // ignore: cast_nullable_to_non_nullable
as Color?,
  ));
}


}

/// @nodoc


class _Loaded implements ImageState {
  const _Loaded({required this.image, required this.dominantColor});
  

 final  RandomImage image;
 final  Color dominantColor;

/// Create a copy of ImageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&(identical(other.image, image) || other.image == image)&&(identical(other.dominantColor, dominantColor) || other.dominantColor == dominantColor));
}


@override
int get hashCode => Object.hash(runtimeType,image,dominantColor);

@override
String toString() {
  return 'ImageState.loaded(image: $image, dominantColor: $dominantColor)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $ImageStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@useResult
$Res call({
 RandomImage image, Color dominantColor
});




}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of ImageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? image = null,Object? dominantColor = null,}) {
  return _then(_Loaded(
image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as RandomImage,dominantColor: null == dominantColor ? _self.dominantColor : dominantColor // ignore: cast_nullable_to_non_nullable
as Color,
  ));
}


}

/// @nodoc


class _Error implements ImageState {
  const _Error({required this.message, this.previousImage, this.previousColor});
  

 final  String message;
 final  RandomImage? previousImage;
 final  Color? previousColor;

/// Create a copy of ImageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message)&&(identical(other.previousImage, previousImage) || other.previousImage == previousImage)&&(identical(other.previousColor, previousColor) || other.previousColor == previousColor));
}


@override
int get hashCode => Object.hash(runtimeType,message,previousImage,previousColor);

@override
String toString() {
  return 'ImageState.error(message: $message, previousImage: $previousImage, previousColor: $previousColor)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $ImageStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message, RandomImage? previousImage, Color? previousColor
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of ImageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? previousImage = freezed,Object? previousColor = freezed,}) {
  return _then(_Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,previousImage: freezed == previousImage ? _self.previousImage : previousImage // ignore: cast_nullable_to_non_nullable
as RandomImage?,previousColor: freezed == previousColor ? _self.previousColor : previousColor // ignore: cast_nullable_to_non_nullable
as Color?,
  ));
}


}

// dart format on
