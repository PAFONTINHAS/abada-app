import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/features/events/domain/entities/event_entity.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/widgets/event_card_widget.dart';
import 'package:sistema_abada_capoeira/features/events/domain/entities/event_subscription_entity.dart';

class SingleEventMapCardWidget extends StatelessWidget {
  const SingleEventMapCardWidget({
    super.key,
    required this.event,
    required this.subscriptions,
  });

  final EventEntity event;
  final List<EventSubscriptionEntity> subscriptions;

  @override
  Widget build(BuildContext context) {
    final subscription = subscriptions.firstWhereOrNull(
      (sub) => sub.eventId == event.eventId,
    );
    final bool alreadySubscribed = subscription != null;

    return EventCardWidget(
      event: event,
      showEventAdress: true,
      alreadySubscribed: alreadySubscribed,
      onTap: () {
        Navigator.pop(context);
        if (alreadySubscribed) {
          return RouteController.redirectToEventReceiptPage(
            context: context,
            event: event,
            subscription: subscription,
          );
        }
        RouteController.redirectToEventDetailsPage(
          context: context,
          eventId: event.eventId,
        );
      },
    );
  }
}
