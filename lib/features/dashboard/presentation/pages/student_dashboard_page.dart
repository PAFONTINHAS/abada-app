import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:collection/collection.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/subscriptions_section_widget.dart';
import 'package:sistema_abada_capoeira/shared/appBar/custom_app_bar_widget.dart';
import 'package:sistema_abada_capoeira/shared/body/standard_scaffold_body_widget.dart';
import 'package:sistema_abada_capoeira/shared/section_widgets/section_title_widget.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/events_controller.dart';
import 'package:sistema_abada_capoeira/features/location/presentation/controllers/location_controller.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/dashboard_header_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/empty_section_card_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/news_preview_section_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/nearby_events_section_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/subscription_preview_tile_widget.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/user_event_subscription_controller.dart';

class StudentDashboardPage extends StatelessWidget {
  const StudentDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final locationController = context.watch<LocationController>();

    return Scaffold(
      appBar: CustomAppBarWidget(pageTitle: "Início", onNotificationTap: () {}),
      body: StandardScaffoldBodyWidget(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DashboardHeaderWidget(
                cityLabel: locationController.userLocationEntity?.city,
                isLoadingLocation: locationController.isLoading,
                onRefreshLocation: () => locationController.getUserLocation(),
              ),

              const NearbyEventsSectionWidget(),

              const SizedBox(height: 12),
              
              const SubscriptionsSectionWidget(),

              const SizedBox(height: 14),

              SectionTitleWidget(
                sectionTitle: "Notícias da ABADÁ",
                onPressedTitle: "Ver todas",
                onPressed: () =>
                    RouteController.redirectToNewsPage(context: context),
              ),
              const NewsPreviewSectionWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
