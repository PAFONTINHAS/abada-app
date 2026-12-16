import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/core/utils/app_message_handler.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/widgets/request_class_entry_page_confirm_request_widget.dart';
import 'package:sistema_abada_capoeira/features/member_validation/presentation/controllers/membership_follow_up_controller.dart';
import 'package:sistema_abada_capoeira/shared/body/standard_scaffold_body_widget.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/models/auth_status.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/controllers/auth_controller.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/profile_controller.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/controllers/class_entry_controller.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/widgets/migrate_page_confirm_request_widget.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/widgets/request_class_entry_page_app_bar_widget.dart';
import 'package:sistema_abada_capoeira/features/location/presentation/controllers/student_class_selection_controller.dart';
import 'package:sistema_abada_capoeira/features/waiting_layer/presentation/widgets/class_entry_selection_section_title_widget.dart';

class RequestClassEntryPage extends StatefulWidget {
  const RequestClassEntryPage({super.key});


  @override
  State<RequestClassEntryPage> createState() => _RequestClassEntryPageState();
}

class _RequestClassEntryPageState extends State<RequestClassEntryPage> {
  @override
  void initState() {
    super.initState();

    final locationController = context.read<StudentClassSelectionController>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      locationController.initNearbyLocations();
    });
  }

  @override
  Widget build(BuildContext context) {

    final authController = context.read<AuthController>();
    final profileController = context.read<ProfileController>();
    final classEntryController = context.read<ClassEntryController>();
    final locationController = context.read<StudentClassSelectionController>();
    final membershipFollowUpController = context.read<MembershipFollowUpController>();

    final user = profileController.userProfile;

    return Scaffold(
      backgroundColor: const Color(0xFFAFAFA), // Fundo levemente acinzentado/limpo estilo abadá
      appBar: const RequestClassEntryPageAppBarWidget(),
      body: StandardScaffoldBodyWidget(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              const SizedBox(height: 24),

              ClassEntrySelectionSectionTitleWidget(),

              const SizedBox(height: 24),

              RequestClassEntryPageConfirmRequestWidget(
                onConfirm: () async {
                  if (locationController.classRequestEntryEntity == null) {
                    context.pop();
                    return AppMessageHandler.showWarning(
                      context,
                      "Selecione uma turma primeiro",
                    );
                  }

                  final success = await classEntryController.createEntryRequest(
                    locationController.classRequestEntryEntity!,
                    user,
                  );

                  if (!context.mounted) return;

                  context.pop();

                  if (!success && classEntryController.errorMessage != null) {
                    return AppMessageHandler.showError(
                      context,
                      "Erro ao criar solicitação: ${classEntryController.errorMessage}",
                    );
                  }

                  AppMessageHandler.showSuccess(
                    context,
                    "Solicitação concluída. Redirecionando...",
                  );

                  membershipFollowUpController.getRequest(user.uid);

                  context.pop();
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
    );
  }
}