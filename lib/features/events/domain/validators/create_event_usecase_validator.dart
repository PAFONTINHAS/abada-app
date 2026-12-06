import 'package:sistema_abada_capoeira/core/services/logging_service.dart';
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

    LoggingService.displayInfo("Validando disponibilidade de data");

    for(final activeEvent in activeEvents){

      if(currentEvent.eventLocation != activeEvent.eventLocation) continue;

      final activeInit = activeEvent.eventInitDate;
      final activeEnd = activeEvent.eventEndingDate;

      final currentInit = currentEvent.eventInitDate;
      final currentEnd = currentEvent.eventEndingDate;

      // O novo evento começa antes do ativo terminar E termina depois do ativo começar.
      final hasOverlap = currentInit.isBefore(activeEnd) && currentEnd.isAfter(activeInit);

      if (hasOverlap) {
        // Mensagens específicas de acordo com onde está o conflito
        if (currentInit.isAfter(activeInit) || currentInit.isAtSameMomentAs(activeInit)) {
          return "Já existe um evento programado para este local durante o início do seu evento.";
        }
        return "Já existe um evento programado para este local que inicia antes do término do seu evento.";
      }
    }

    return null;
  }

}