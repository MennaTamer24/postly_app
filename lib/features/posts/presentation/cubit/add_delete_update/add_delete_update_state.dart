abstract class AddDeleteUpdateState {}

class InitialState extends AddDeleteUpdateState {}

class LoadingState extends AddDeleteUpdateState {}

class SuccessState extends AddDeleteUpdateState {
  final String message;
  SuccessState(this.message);
}

class ErrorState extends AddDeleteUpdateState {
  final String message;
  ErrorState(this.message);
}
