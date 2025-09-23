import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/My%20campaign/domain/entities/guide_campaign_entity.dart';
import 'package:taibah/features/My%20campaign/domain/repositories/campaign_repository.dart';

class GetGuideCampaignUseCase{
  final CampaignRepository repository;

  GetGuideCampaignUseCase({required this.repository});
  Future<Either<Failure,GuideCampaignEntity>>call()async =>await repository.getGuideCampaign();
}