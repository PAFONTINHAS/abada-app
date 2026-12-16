import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/core/utils/generator.dart';
import 'package:sistema_abada_capoeira/features/events/domain/entities/event_entity.dart';
import 'package:sistema_abada_capoeira/features/events/domain/usecases/standard_event_usecase.dart';
import 'package:sistema_abada_capoeira/features/events/domain/validators/create_event_usecase_validator.dart';

class CreateEventWithoutRequestUsecase extends StandardEventUsecase{

  CreateEventWithoutRequestUsecase(super.eventRepository);

  Future<Either<Failure, EventEntity>> call(EventEntity eventEntity, File? eventImage, List<EventEntity> createdEvents) async{

    EventEntity updatedEvent = eventEntity;

    if(eventImage != null){

      final String fileName = Generator.generateImageFileName(eventEntity.eventCreatorId);

      final uploadImageEvent = await eventRepository.uploadEventImage(eventImage, fileName);

      if (uploadImageEvent.isLeft()) {
        return uploadImageEvent.fold(
          (failure) => Left(failure),
          (_) => throw StateError('Expected an image upload failure.'),
        );
      }

      uploadImageEvent.fold((_){}, (imagePath){

        updatedEvent = eventEntity.copyWith(eventImagePath: imagePath);
      });
    }

    String? validationMessage = CreateEventUsecaseValidator.validate(updatedEvent);
    String? dateAvailabilityValidation = CreateEventUsecaseValidator.validateDateAvailability(updatedEvent, createdEvents);

    if(validationMessage != null) return Left(ValidationFailure(validationMessage));

    if(dateAvailabilityValidation != null) return Left(ValidationFailure(dateAvailabilityValidation));

    updatedEvent = updatedEvent.copyWith(eventActive: true);

    return await eventRepository.createEvent(updatedEvent);
  }
}