// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dog_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$DogStore on _DogStore, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading => (_$isLoadingComputed ??= Computed<bool>(
    () => super.isLoading,
    name: '_DogStore.isLoading',
  )).value;
  Computed<bool>? _$hasErrorComputed;

  @override
  bool get hasError => (_$hasErrorComputed ??= Computed<bool>(
    () => super.hasError,
    name: '_DogStore.hasError',
  )).value;
  Computed<bool>? _$hasDataComputed;

  @override
  bool get hasData => (_$hasDataComputed ??= Computed<bool>(
    () => super.hasData,
    name: '_DogStore.hasData',
  )).value;

  late final _$fetchStateAtom = Atom(
    name: '_DogStore.fetchState',
    context: context,
  );

  @override
  FetchState get fetchState {
    _$fetchStateAtom.reportRead();
    return super.fetchState;
  }

  @override
  set fetchState(FetchState value) {
    _$fetchStateAtom.reportWrite(value, super.fetchState, () {
      super.fetchState = value;
    });
  }

  late final _$dogImageAtom = Atom(
    name: '_DogStore.dogImage',
    context: context,
  );

  @override
  DogImageResponse? get dogImage {
    _$dogImageAtom.reportRead();
    return super.dogImage;
  }

  @override
  set dogImage(DogImageResponse? value) {
    _$dogImageAtom.reportWrite(value, super.dogImage, () {
      super.dogImage = value;
    });
  }

  late final _$errorMessageAtom = Atom(
    name: '_DogStore.errorMessage',
    context: context,
  );

  @override
  String? get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String? value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$fetchRandomDogAsyncAction = AsyncAction(
    '_DogStore.fetchRandomDog',
    context: context,
  );

  @override
  Future<void> fetchRandomDog() {
    return _$fetchRandomDogAsyncAction.run(() => super.fetchRandomDog());
  }

  @override
  String toString() {
    return '''
fetchState: ${fetchState},
dogImage: ${dogImage},
errorMessage: ${errorMessage},
isLoading: ${isLoading},
hasError: ${hasError},
hasData: ${hasData}
    ''';
  }
}
