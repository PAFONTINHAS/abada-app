import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/shared/widgets/requests_empty_state_widget.dart';
import 'package:sistema_abada_capoeira/shared/section_widgets/section_title_widget.dart';
import 'package:sistema_abada_capoeira/features/events/domain/entities/event_request_entity.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/widgets/event_status_card_widget.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/event_requests_controller.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/view_more_requests_button_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/controllers/dashboard_request_modal_controller.dart';

class EventRequestsSectionWidget extends StatelessWidget {
  const EventRequestsSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final eventRequestsController = context.read<EventRequestsController>();

    final eventRequests = eventRequestsController.eventRequests;
    final eventRequestsQuantity = eventRequests.length;

    void navigateToEventDetails(String eventId, EventRequestEntity request) {
      RouteController.redirectToEventDetailsPage(
        context: context,
        eventId: eventId,
        analyseEventDetails: true,
        request: request,
      );
    }

    return Column(
      children: [
        SectionTitleWidget(
          sectionTitle: "Solicitações de evento",
          itemsQuantity: eventRequestsQuantity > 3 ? 3 : eventRequestsQuantity,
        ),

        Container(
          clipBehavior: Clip.antiAlias,
          height:
              500, // Mantido como solicitado originalmente para rolagem do container
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200, width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: eventRequests.isEmpty
              ? const RequestEmptyStateWidget()
              : ListView.separated(
                  itemCount: eventRequestsQuantity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 16,
                  ),
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    if (index > 2) return const SizedBox.shrink();

                    final item = eventRequests[index];

                    final card = EventStatusCardWidget(
                      item: item,
                      onViewEventDetails: () =>
                          navigateToEventDetails(item.eventId, item),
                      onViewRequestDetails: () =>
                          DashboardRequestModalController.showRequestDetailsModal(
                            context,
                            item,
                          ),
                    );

                    if (index == eventRequestsQuantity - 1 || index == 2) {
                      return Column(
                        children: [
                          card,
                          const SizedBox(height: 12),
                          if (eventRequestsQuantity > 3 ||
                              index == eventRequestsQuantity - 1)
                            ViewMoreRequestsButtonWidget(
                              onPressed: () =>
                                  RouteController.redirectToPendingEventRequestsPage(
                                    context: context,
                                  ),
                            ),
                        ],
                      );
                    }

                    return card;
                  },
                ),
        ),
      ],
    );
  }
}
