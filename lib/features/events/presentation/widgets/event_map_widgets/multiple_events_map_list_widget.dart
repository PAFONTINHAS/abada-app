import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/features/events/domain/entities/event_entity.dart';
import 'package:sistema_abada_capoeira/features/events/domain/entities/event_subscription_entity.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/widgets/event_card_widget.dart';
class MultipleEventsMapListWidget extends StatelessWidget {
  const MultipleEventsMapListWidget({super.key, required this.locationEvents, required this.subscriptions});

  final List<EventEntity> locationEvents;
  final List<EventSubscriptionEntity> subscriptions;
  @override
  Widget build(BuildContext context) {
        return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.6,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 12),
            child: Text(
              'Eventos neste local (${locationEvents.length})',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: locationEvents.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final event = locationEvents[index];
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
              },
            ),
          ),
        ],
      ),
    );
  }
}