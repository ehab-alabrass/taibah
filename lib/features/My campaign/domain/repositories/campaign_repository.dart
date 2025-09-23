import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/My%20campaign/domain/entities/guide_campaign_entity.dart';
import 'package:taibah/features/My%20campaign/domain/entities/is_guide_entity.dart';

abstract class CampaignRepository{
  Future<Either<Failure,IsGuideEntity>> isGuide();
  Future<Either<Failure,GuideCampaignEntity>> getGuideCampaign();
}