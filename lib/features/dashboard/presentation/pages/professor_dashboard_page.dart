import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/shared/appBar/custom_app_bar_widget.dart';
import 'package:sistema_abada_capoeira/shared/body/standard_scaffold_body_widget.dart';
import 'package:sistema_abada_capoeira/shared/section_widgets/section_title_widget.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/profile_controller.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/subscriptions_section_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/nearby_events_section_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/dashboard_requests_section_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/dashboard_local_summary_card_list_widget.dart';
import 'package:sistema_abada_capoeira/features/member_validation/presentation/controllers/membership_validation_controller.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/pending_profile_change_requests_controller.dart';

class ProfessorDashboardPage extends StatelessWidget {
  const ProfessorDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final membershipController = context.read<MembershipValidationController>();
    final profileController = context.read<ProfileController>();
    final changesController = context.watch<PendingProfileChangeRequestsController>();

    final memberEntryRequests = membershipController.requests;
    final profileChangeRequests = changesController.requests;

    final memberEntryRequestsQuantity = memberEntryRequests.length;
    final profileChangeRequestsQuantity = context
        .watch<PendingProfileChangeRequestsController>()
        .requests
        .length;
    final totalRequestsQuantity =
        memberEntryRequestsQuantity + profileChangeRequestsQuantity;

    final userProfile = profileController.userProfile;

    final userId = userProfile.uid;

    return Scaffold(
      appBar: CustomAppBarWidget(pageTitle: "Início", onNotificationTap: () {}),
      body: StandardScaffoldBodyWidget(
        child: Column(
          children: [
            SectionTitleWidget(sectionTitle: "Resumo"),

            const DashboardLocalMetricSummaryCardListWidget(),

            SizedBox(height: 15),

            const NearbyEventsSectionWidget(),

            const SubscriptionsSectionWidget(),
            // SectionTitleWidget(sectionTitle: "Selo TUSCA"),

            // TuscaBadgeCardWidget(tuscaEntity: userProfile.tusca),
            SectionTitleWidget(
              sectionTitle: "Solicitações",
              itemsQuantity: totalRequestsQuantity,
            ),

            DashboardRequestsSectionWidget(
              memberEntryRequests: memberEntryRequests,
              profileChangeRequests: profileChangeRequests,
              professorId: userId,
            ),
          ],
        ),
      ),
    );
  }
}
