import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/core/services/logging_service.dart';
import 'package:sistema_abada_capoeira/core/utils/app_message_handler.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/profile_controller.dart';
import 'package:sistema_abada_capoeira/features/bottom_navigation/presentation/widgets/privacy_setting_bottom_sheet_widget.dart';

class BottomNavigationPageController extends ChangeNotifier {
  Future<void> checkForPrivacySetting(BuildContext context) async {
    final profileController = context.read<ProfileController>();
    final user = profileController.userProfile;

    bool? displaySensitiveData = user.displaySensitiveData;

    if (displaySensitiveData == null) {
      LoggingService.displayInfo("Precisa setar a privacidade");
      if (!context.mounted) return;

      await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        isDismissible: false, // Bloqueia para obrigar o aceite
        enableDrag: false,
        backgroundColor: Colors.transparent,
        builder: (context) => PrivacySettingBottomSheetWidget(
          onAccept: (bool accepted) async {
            final profileController = context.read<ProfileController>();

            LoggingService.displayInfo("user accepted: $accepted");

            final success = await profileController.updateDisplaySensitiveData(
              accepted,
            );

            if (!context.mounted) return;

            if (!success) {
              AppMessageHandler.showError(
                context,
                "Houve um erro ao armazenar a decisão, tente novamente",
              );
              return;
            }

            context.pop();

            AppMessageHandler.showSuccess(
              context,
              "Decisão armazenada com sucesso!",
            );
          },
        ),
      );
    }
  }
}
