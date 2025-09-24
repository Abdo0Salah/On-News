part of 'home_cubit.dart';

@immutable
abstract class HomeState {}

class HomeInitState extends HomeState {}

class HomeGetSourcesLodingState extends HomeState {}

class HomeGetSourcesSuccessState extends HomeState {}

class HomeGetSourcesErrorState extends HomeState {}

class HomeGetNewsLodingState extends HomeState {}

class HomeGetNewsSuccessState extends HomeState {}

class HomeGetNewsErrorState extends HomeState {}

class HomeChangeSourceState extends HomeState {}