
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/entities/guide_campaign_entity.dart';
import '../../../../domain/use_cases/get_guide_campaign_use_case.dart';

part 'get_guide_campaign_event.dart';
part 'get_guide_campaign_state.dart';

class GetGuideCampaignBloc extends Bloc<GetGuideCampaignEvent, GetGuideCampaignState> {
  final GetGuideCampaignUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  GetGuideCampaignBloc({required this.useCase}) : super(GetGuideCampaignInitial()) {
    on<GetGuideCampaignEvent>((event, emit) async{
      if(event is GetGuideCampaign){
        emit(GetGuideCampaignLoading());
        final response = await useCase.call();
        response.fold((failure){
          emit(GetGuideCampaignFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(GetGuideCampaignSuccess(entity: success));
        });
      }
    });
  }
}