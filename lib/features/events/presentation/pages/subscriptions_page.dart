import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:collection/collection.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/events_controller.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/profile_controller.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/empty_section_card_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/subscription_preview_tile_widget.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/user_event_subscription_controller.dart';

class SubscriptionsPage extends StatefulWidget {
  const SubscriptionsPage({super.key});

  @override
  State<SubscriptionsPage> createState() => _SubscriptionsPageState();
}

class _SubscriptionsPageState extends State<SubscriptionsPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final profileController = context.read<ProfileController>();
      final eventsController = context.read<EventsController>();
      final subscriptionsController = context
          .read<UserEventSubscriptionController>();
      await eventsController.getEventsAndSubscriptions(
        profileController.userProfile.uid,
      );

      if (!context.mounted) return;

      subscriptionsController.setEventSubscriptions(
        eventsController.temporarySubscriptionsList,
      );

      eventsController.clearTemporarySubscriptionsList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Minhas Inscrições",
          style: TextStyle(
            color: ColorConstants.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: ColorConstants.surfaceColor,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        iconTheme: const IconThemeData(color: ColorConstants.textPrimary),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Consumer2<UserEventSubscriptionController, EventsController>(
          builder: (context, subscriptionController, eventController, child) {
            final isLoading =
                subscriptionController.isLoading || eventController.isLoading;

            final events = eventController.events;
            final subscriptions = subscriptionController.subscriptions;

            if (isLoading) {
              return const Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),

                  Text("Carregando suas inscrições"),
                ],
              );
            }

            if (subscriptionController.errorMessage != null) {
              return Center(
                child: Text(
                  subscriptionController.errorMessage!,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }

            if (eventController.errorMessage != null) {
              return Center(
                child: Text(
                  eventController.errorMessage!,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }

            return Column(
              children: [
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
          },
        ),
      ),
    );
  }
}
