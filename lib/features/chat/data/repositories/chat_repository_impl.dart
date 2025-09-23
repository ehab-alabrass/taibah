import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/params/message_param.dart';
import 'package:taibah/features/chat/data/data_sources/remote/chat_remote_data_source.dart';
import 'package:taibah/features/chat/domain/entities/chat_room_entity.dart';
import 'package:taibah/features/chat/domain/repositories/chat_repository.dart';

class ChatRepositoryImpl extends ChatRepository{
  final ChatRemoteDataSource remoteDataSource;

  ChatRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, ChatRoomEntity>> getChatRoom()async {
    try{
      final response = await remoteDataSource.getChatRoom();
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on UnExpectedException{
      return Left(UnExpectedFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> sendMessage(MessageParam param) async{
    try{
      final response = await remoteDataSource.sendMessage(param);
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on UnExpectedException{
      return Left(UnExpectedFailure());
    }
  }

}