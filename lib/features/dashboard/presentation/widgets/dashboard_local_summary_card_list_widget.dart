import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/controllers/class_controller.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/summary_card_widget.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/created_events_controller.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/events_controller.dart';

class DashboardLocalMetricSummaryCardListWidget extends StatelessWidget {
  const DashboardLocalMetricSummaryCardListWidget({super.key});

  @override
  Widget build(BuildContext context) {

    final createdEventsController = context.watch<CreatedEventsController>();
    final classController = context.watch<ClassController>();
    final eventsController = context.read<EventsController>();
    final userEvents = createdEventsController.userEvents;
    final generalEvents = eventsController.events;

    return LayoutBuilder(
      builder: (context, constraints) {
        // Se a tela for muito estreita (menos de 340px), permite rolar horizontalmente
        final bool isSmallScreen = constraints.maxWidth < 340;

        Widget content = Row(
          children: [
            Expanded(
              flex: isSmallScreen ? 0 : 1,
              child: SizedBox(
                width: isSmallScreen ? 110 : null,
                child: SummaryCardWidget(
                  metricIcon: Icons.group_outlined,
                  iconColor: const Color(0xFF1F18AB),
                  metricValue: "${classController.lecturedClasses.length}",
                  metricDescription: "Turmas ativas",
                  backgroundIconColor: const Color(0xFFE7E3FA),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: isSmallScreen ? 0 : 1,
              child: SizedBox(
                width: isSmallScreen ? 110 : null,
                child: SummaryCardWidget(
                  metricIcon: Icons.calendar_month,
                  metricValue: '${userEvents.length}',
                  iconColor: const Color(0xFF1F18AB),
                  metricDescription: "Seus Eventos",
                  backgroundIconColor: const Color(0xFFE7E3FA),
                  onPressed: () => RouteController.redirectToCreatedEventsPage(context: context), // Seta de clique vai aparecer automaticamente
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: isSmallScreen ? 0 : 1,
              child: SizedBox(
                width: isSmallScreen ? 110 : null,
                child: SummaryCardWidget(
                  metricIcon: Icons.calendar_month_outlined,
                  iconColor: const Color(0xFFED9925),
                  metricValue: '${generalEvents.length}',
                  metricDescription: "Eventos próximos",
                  backgroundIconColor: const Color(0xFFFFF0CB),
                  onPressed: () => RouteController.redirectToEventsPage(context: context),
                ),
              ),
            ),
          ],
        );

        if (isSmallScreen) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: content,
          );
        }

        return IntrinsicHeight(child: content);
      },
    );
  }
}