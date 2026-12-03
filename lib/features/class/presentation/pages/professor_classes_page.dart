import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/widgets/class_entry_requests_button_widget.dart';
import 'package:sistema_abada_capoeira/features/member_validation/presentation/controllers/membership_validation_controller.dart';
import 'package:sistema_abada_capoeira/shared/body/standard_scaffold_body_widget.dart';
import 'package:sistema_abada_capoeira/shared/section_widgets/section_title_widget.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_entity.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/widgets/class_card_widget.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/controllers/class_controller.dart';
import 'package:sistema_abada_capoeira/shared/appBar/custom_app_bar_widget.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/widgets/class_local_summary_card_list_widget.dart';

class ProfessorClassesPage extends StatelessWidget {
  const ProfessorClassesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final classController = context.read<ClassController>();
    final currentAttendedClass = classController.attendedClasses.first;

    final membershipController = context.read<MembershipValidationController>();

    final membershipRequests = membershipController.requests;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBarWidget(pageTitle: "Turmas", onNotificationTap: () {}),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (membershipRequests.isNotEmpty)
            ClassEntryRequestsButtonWidget(
              onPressed: () =>
                  RouteController.redirectoToClassesEntryRequestsPage(
                    context: context,
                  ),
            ),
        ],
      ),
      body: StandardScaffoldBodyWidget(
        child: Column(
          children: [
            const ClassLocalMetricSummaryCardListWidget(),

            SectionTitleWidget(sectionTitle: "Turma Atual"),

            ClassCardWidget(classEntity: currentAttendedClass),

            SectionTitleWidget(
              sectionTitle: "Minhas Turmas",
              onPressedTitle: "+ Criar Turma",
              onPressed: () =>
                  RouteController.redirectToCreateClassPage(context: context),
            ),

            Selector<ClassController, List<ClassEntity>>(
              selector: (_, controller) => controller.lecturedClasses,
              builder: (_, lecturedClasses, _) {
                final double maxListSize =
                    500.0 + classController.lecturedClasses.length + 180;

                final double currentListSize =
                    classController.lecturedClasses.length * 180.0;

                final double listSize = (currentListSize > maxListSize)
                    ? maxListSize
                    : currentListSize;

                return SizedBox(
                  height: listSize,
                  child: ListView.builder(
                    physics: const ScrollPhysics(),
                    itemCount: classController.lecturedClasses.length,
                    itemBuilder: (context, index) {
                      final lecturedClass =
                          classController.lecturedClasses[index];

                      return ClassCardWidget(classEntity: lecturedClass);
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
