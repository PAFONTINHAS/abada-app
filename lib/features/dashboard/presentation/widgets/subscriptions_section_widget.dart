import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/empty_section_card_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/subscription_preview_tile_widget.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/events_controller.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/user_event_subscription_controller.dart';
import 'package:sistema_abada_capoeira/shared/section_widgets/section_title_widget.dart';

class SubscriptionsSectionWidget extends StatelessWidget {
  const SubscriptionsSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final eventsController = context.watch<EventsController>();
    final subscriptionController = context.watch<UserEventSubscriptionController>();

    final events = eventsController.events;
    final subscriptions = subscriptionController.subscriptions;
    return Column(
      children: [
        SectionTitleWidget(
          sectionTitle: "Minhas inscrições",
          onPressedTitle: "Ver todas",
          onPressed: () {},
        ),
        if (subscriptions.isEmpty)
          const EmptySectionCardWidget(
            message: "Você ainda não possui inscrições em eventos.",
          )
        else
          ...subscriptions.take(3).map((sub) {
            final matchedEvent = events.firstWhereOrNull(
              (e) => e.eventId == sub.eventId,
            );
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SubscriptionPreviewTileWidget(
                eventName: matchedEvent?.eventName ?? "Evento #${sub.eventId}",
                locationText: matchedEvent != null
                    ? "${matchedEvent.city} - ${matchedEvent.state}"
                    : "Toque para ver o comprovante",
                onTap: matchedEvent != null
                    ? () => RouteController.redirectToEventReceiptPage(
                        context: context,
                        event: matchedEvent,
                        subscription: sub,
                      )
                    : null,
              ),
            );
          }),
      ],
    );
  }
}
