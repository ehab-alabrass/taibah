import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/My%20campaign/data/data_sources/remote/campaign_remote_data_source.dart';
import 'package:taibah/features/My%20campaign/domain/entities/guide_campaign_entity.dart';
import 'package:taibah/features/My%20campaign/domain/entities/is_guide_entity.dart';
import 'package:taibah/features/My%20campaign/domain/repositories/campaign_repository.dart';

class CampaignRepositoryImpl extends CampaignRepository{
  final CampaignRemoteDataSource remoteDataSource;

  CampaignRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, IsGuideEntity>> isGuide() async{
    try{
      final response = await remoteDataSource.isGuide();
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on UnExpectedException{
      return Left(UnExpectedFailure());
    }

  }

  @override
  Future<Either<Failure, GuideCampaignEntity>> getGuideCampaign()async {
    try{
      final response = await remoteDataSource.getGuideCampaign();
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on UnExpectedException{
      return Left(UnExpectedFailure());
    }
  }

}