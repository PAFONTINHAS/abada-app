import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/core/services/logging_service.dart';
import 'package:sistema_abada_capoeira/core/utils/controllers_utils.dart';
import 'package:sistema_abada_capoeira/core/utils/app_message_handler.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/tusca_entity.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/acess_profile.dart';
import 'package:sistema_abada_capoeira/features/auth/domain/extensions/user_role_extension.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/controllers/auth_controller.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/user_profile_entity.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/widgets/info_card_widget.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/widgets/personal_info_widget.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/widgets/profile_header_widget.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/profile_controller.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/widgets/settings_page_switch_list_tile.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/widgets/tusca_seal_card_widget.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/widgets/current_belt_card_widget.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/widgets/edit_profile_button_widget.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/widgets/tusca_receipt_dialog_widget.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/widgets/quick_actions_section_widget.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/widgets/change_request_status_widget.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/widgets/profile_action_button_widget.dart';

/// RF04 - Gerenciar Perfil
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = context.watch<ProfileController>();
    final profile = controller.userProfile;

    if (controller.status == ProfileLoadStatus.loading) {
      return Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProfileHeaderWidget(
              userName: profile.displayName,
              roleLabel: UserRoleExtension.convertToUIText(profile.role),
              photoUrl: profile.photoUrl ?? '',
            ),
            const SizedBox(height: 20),
            PersonalInfoCard(
              fullName: profile.displayName,
              email: profile.email,
              phoneNumber: profile.phoneNumber,
            ),
            const SizedBox(height: 16),


            Selector<ProfileController, UserProfileEntity>(
              selector: (_, controller) => controller.userProfile,
              builder: (context, userProfile, child) {

                bool displaySensitiveData = userProfile.displaySensitiveData ?? false;

                return InfoCardWidget(
                  children: [
                    SwitchListTile(
                      title: const Text(
                        'Anonimizar dados na turma',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      subtitle: const Text(
                        'Oculta suas informações pessoais na lista de alunos da turma.',
                        style: TextStyle(fontSize: 12),
                      ),
                      value: !displaySensitiveData, 
                      activeThumbColor: ColorConstants.indigoColor,
                      onChanged: (bool value) async {

                        final success = await controller.updateDisplaySensitiveData(!value);

                        if(!context.mounted) return;

                        if(!success){
                          return AppMessageHandler.showError(context, "Erro ao atualizar privacidade");
                        }

                        AppMessageHandler.showSuccess(context, "Privacidade atualizada com sucesso!");

                      },
                    ),
                  ],
                );
              },
            ),





            const ChangeRequestStatusWidget(),

            const SizedBox(height: 16),

            CurrentBeltCardWidget(
              currentBeltName: profile.currentBelt,
              onViewHistory: () => RouteController.redirectToGraduationHistoryPage(context: context),
            ),
            const SizedBox(height: 16),

            if (profile.role.canViewTusca && profile.tusca.isApplicableTusca)
              TuscaSealCardWidget(
                tuscaEntity: profile.tusca,
                onDownloadReceipt: () {
                  showDialog(
                    context: context,
                    builder: (context) => TuscaReceiptDialog(profile: profile),
                  );
                },
              ),

            if (profile.role.canViewTusca) ...[
              const SizedBox(height: 20),
              QuickActionsSectionWidget(
                onRequestExemption: () {
                  context.push('/fee-exemption/request');
                },
                onPayFee: () {
                  // TODO: Navegar para Pagar taxa (RF14)
                },
              ),
            ],
            const SizedBox(height: 24),
            ProfileActionButtonWidget(
              label: 'Sair da Conta',
              isLoading: false,
              icon: Icons.logout,
              backgroundColor: Colors.red,
              onPressed: () async {
                final authController = context.read<AuthController>();

                ControllersUtils.cleanControllers(context);

                final success = await authController.logoutUser();

                if (success && context.mounted) {
                  AppMessageHandler.showSuccess(
                    context,
                    "Saiu da conta com sucesso!",
                  );
                }
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      title: const Text(
        'Meu Perfil',
        style: TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      actions: const [EditProfileButtonWidget()],
    );
  }
}
