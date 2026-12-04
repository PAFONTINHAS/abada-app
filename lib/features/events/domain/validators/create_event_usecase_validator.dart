import 'package:sistema_abada_capoeira/core/utils/date_controller.dart';
import 'package:sistema_abada_capoeira/features/events/domain/entities/event_entity.dart';
import 'package:sistema_abada_capoeira/features/events/domain/entities/event_type.dart';

class CreateEventUsecaseValidator {

  CreateEventUsecaseValidator._();

  static String? validate(EventEntity event){

    bool invalidDate = event.eventInitDate.isAtSameMomentAs(event.eventEndingDate);

    bool invalidBeforeDate = event.eventEndingDate.isBefore(event.eventInitDate);

    bool isGraduationEvent = event.eventType.isGraduationEvent;

    bool validGraduationEvent =      
        event.selectedClassId != null &&
        (event.selectedMembersId != null && event.selectedMembersId!.isNotEmpty);

    if(event.eventName.isEmpty) return "Campo de nome não pode ser vazio";
    if(invalidDate) return "Data inválida";
    if(isGraduationEvent && !validGraduationEvent) return "Revise os requisitos para iniciar um evento de graduação";
    if(invalidBeforeDate) return "Data final do evento não pode anterior à Data inicial do evento";

    return null;
  }


  static String? validateDateAvailability(EventEntity currentEvent, List<EventEntity> activeEvents){

    for(final activeEvent in activeEvents){

      final activeInitDate = activeEvent.eventInitDate;
      final currentInitDate = currentEvent.eventInitDate;

      final activeEndingDate = activeEvent.eventEndingDate;
      final currentEndingDate = currentEvent.eventEndingDate;

      if(currentEvent.eventLocation != activeEvent.eventLocation) continue;

      if(DateController.isSameHourAndMinute(activeInitDate, activeInitDate)) return "Já existe um evento que se inicia na mesma hora que o seu evento. Escolha outra data/hora de início";

      if(DateController.isSecondDateEarlierThanFirstDate(activeEndingDate, currentInitDate)) return "Já existe um evento que ocorrerá durante o início do seu evento. Escolha outra data/hora de início";

      if(DateController.isSecondDateEarlierThanFirstDate(currentEndingDate, activeInitDate)) return "Já existe um evento que está programado para iniciar antes do fim do seu evento. Escolha outra data/hora de finalização do evento";
    }

    return null;
  }

}