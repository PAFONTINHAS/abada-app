import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/shared/appBar/custom_app_bar_widget.dart';
import 'package:sistema_abada_capoeira/shared/body/standard_scaffold_body_widget.dart';
import 'package:sistema_abada_capoeira/shared/section_widgets/section_title_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/news_preview_section_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/nearby_events_section_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/subscriptions_section_widget.dart';

class StudentDashboardPage extends StatelessWidget {
  const StudentDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(pageTitle: "Início", onNotificationTap: () {}),
      body: StandardScaffoldBodyWidget(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
