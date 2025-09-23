import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  const Failure([List properties = const <dynamic>[]]) : super();
}

class ServerFailure extends Failure {
  @override
  List<Object?> get props => [];
}

class InternetFailure extends Failure {
  @override
  List<Object?> get props => [];
}

class CacheFailure extends Failure {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class WrongInputFailure extends Failure {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class LoginFailure extends Failure {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class UnExpectedFailure extends Failure {
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}

class UthrizedFailure extends Failure {
  @override
  // TODO: implement props
  List<Object?> get props => throw [];
}

class FailedDeleteFailure extends Failure {
  @override
  // TODO: implement props
  List<Object?> get props => throw [];
}

class EmailIsNotVerifiedFailure extends Failure {
  @override
  // TODO: implement props
  List<Object?> get props => throw [];
}

class ImageSizeFailure extends Failure {
  @override
  // TODO: implement props
  List<Object?> get props => throw [];
}
class LocalStoreFailure extends Failure{
  @override
  // TODO: implement props
  List<Object?> get props => throw [];

}