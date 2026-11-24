import 'package:flutter/material.dart';
import 'package:collection/collection.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/core/utils/date_controller.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/dashboard_header_widget.dart';
import 'package:sistema_abada_capoeira/shared/section_widgets/section_title_widget.dart';
import 'package:sistema_abada_capoeira/features/events/domain/entities/event_entity.dart';
import 'package:sistema_abada_capoeira/features/events/domain/entities/event_subscription_entity.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/events_controller.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/profile_controller.dart';
import 'package:sistema_abada_capoeira/features/location/presentation/controllers/location_controller.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/compact_event_card_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/empty_section_card_widget.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/user_event_subscription_controller.dart';

class NearbyEventsSectionWidget extends StatelessWidget {
  const NearbyEventsSectionWidget({super.key});

  double _distanceInMeters(EventEntity event, Position userPosition) {
    return Geolocator.distanceBetween(
      userPosition.latitude,
      userPosition.longitude,
      event.latitude,
      event.longitude,
    );
  }

  List<EventEntity> _sortedNearbyEvents(
    List<EventEntity> events,
    Position? userPosition,
  ) {
    final activeOrUpcoming = events.where((e) => !e.finishedEvent).toList();
    if (userPosition == null) return activeOrUpcoming;

    activeOrUpcoming.sort(
      (a, b) => _distanceInMeters(
        a,
        userPosition,
      ).compareTo(_distanceInMeters(b, userPosition)),
    );
    return activeOrUpcoming;
  }

  String _formatDistance(double meters) {
    if (meters < 1000) return '${meters.round()} m';
    return '${(meters / 1000).toStringAsFixed(1)} km';
  }

  @override
  Widget build(BuildContext context) {
    final eventsController = context.watch<EventsController>();
    final profileController = context.read<ProfileController>();
    final locationController = context.watch<LocationController>();
    final subscriptionController = context.watch<UserEventSubscriptionController>();

    final user = profileController.userProfile;
    final events = eventsController.events;
    final subscriptions = subscriptionController.subscriptions;
    final userPosition = locationController.userLocationEntity?.position;

    final nearbyEvents = _sortedNearbyEvents(
      events,
      userPosition,
    ).take(4).toList();

    EventSubscriptionEntity? findSubscription(EventEntity event) {
      return subscriptions.firstWhereOrNull(
        (sub) => sub.eventId == event.eventId,
      );
    }

    void openEventAction(EventEntity event) {
      final existingSub = findSubscription(event);
      if (existingSub != null) {
        RouteController.redirectToEventReceiptPage(
          context: context,
          event: event,
          subscription: existingSub,
        );
      } else {
        final isSubscriptionAllowed = user.uid != event.eventCreatorId;
        RouteController.redirectToEventDetailsPage(
          context: context,
          eventEntity: event,
          isSubscriptionAllowed: isSubscriptionAllowed,
        );
      }
    }

    return Column(
      children: [

        DashboardHeaderWidget(
          cityLabel: locationController.userLocationEntity?.city,
          isLoadingLocation: locationController.isLoading,
          onRefreshLocation: locationController.getUserLocation,
        ),

        SectionTitleWidget(
          sectionTitle: "Eventos Perto de você",
          onPressedTitle: "Atualizar",
          onPressed: () => locationController.getUserLocation(),
        ),
        if (nearbyEvents.isEmpty)
          const EmptySectionCardWidget(
            message: "Nenhum evento próximo encontrado no momento.",
          )
        else
          ...nearbyEvents.map((event) {
            final subscription = findSubscription(event);
            final meters = userPosition != null
                ? _distanceInMeters(event, userPosition)
                : null;

            final subtitle = meters != null
                ? "${_formatDistance(meters)} • ${event.city} - ${event.state}"
                : "${event.city} - ${event.state} • ${event.eventLocation}";

            final eventDate = DateController.formatEventDate(
              event.eventInitDate,
              event.eventEndingDate,
            );

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CompactEventCardWidget(
                title: event.eventName,
                subtitle: subtitle,
                isSubscribed: subscription != null,
                eventDate: eventDate,
                onTap: () => openEventAction(event),
              ),
            );
          }),
      ],
    );
  }
}
