import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/My%20campaign/domain/entities/is_guide_entity.dart';
import 'package:taibah/features/My%20campaign/domain/repositories/campaign_repository.dart';

class IsGuideUseCase {
  final CampaignRepository repository;

  IsGuideUseCase({required this.repository});

  Future<Either<Failure,IsGuideEntity>> call()async=>await repository.isGuide();
}