import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/features/member_validation/domain/entities/membership_request.dart';
import 'package:sistema_abada_capoeira/features/member_validation/domain/entities/membership_request_status.dart';
import 'package:sistema_abada_capoeira/features/member_validation/presentation/controllers/membership_follow_up_controller.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/profile_controller.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:sistema_abada_capoeira/features/waiting_layer/presentation/widgets/classes_search_widget.dart';
import 'package:sistema_abada_capoeira/features/waiting_layer/presentation/widgets/request_status_badge.dart';
import 'package:sistema_abada_capoeira/features/waiting_layer/presentation/widgets/waiting_info_card_widget.dart';
import 'package:sistema_abada_capoeira/shared/appBar/custom_app_bar_widget.dart';
import 'package:sistema_abada_capoeira/shared/body/standard_scaffold_body_widget.dart';
import 'package:sistema_abada_capoeira/shared/buttons/custom_text_button.dart';

class WaitingPage extends StatefulWidget {
  const WaitingPage({super.key});

  @override
  State<WaitingPage> createState() => _WaitingPageState();
}

class _WaitingPageState extends State<WaitingPage> {
  bool _isSelectingNewClass = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final profileController = context.read<ProfileController>();
      final requestController = context.read<MembershipFollowUpController>();
      await requestController.getRequest(profileController.userProfile.uid);
    });
  }

  @override
  Widget build(BuildContext context) {
    final profileController = context.read<ProfileController>();
    final userId = profileController.userProfile.uid;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBarWidget(pageTitle: "Página de Espera", onNotificationTap: (){}),
      body: StandardScaffoldBodyWidget(
        child: Consumer<MembershipFollowUpController>(
          builder: (context, controller, child) {
            if (controller.isLoading) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 12),
                    Text("Procurando por solicitações..."),
                  ],
                ),
              );
            }

            if (controller.errorMessage != null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Houve um erro ao procurar sua solicitação."),
                    const SizedBox(height: 12),
                    CustomTextButton(
                      text: "Tentar novamente",
                      onPressed: () => controller.getRequest(userId),
                    ),
                  ],
                ),
              );
            }

            final request = controller.currentMembershiptRequest;

            if (request == null || _isSelectingNewClass) {
              return ClassesSearchWidget();
            }

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Logo ABADÁ
                  Align(
                    alignment: Alignment.topRight,
                    child: Image.asset('assets/images/logo.png', width: 100),
                  ),
                  const SizedBox(height: 16),

                  // Ilustração
                  Align(
                    alignment: Alignment.center,
                    child: Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _getHeaderBgColor(request.status),
                      ),
                      child: Center(
                        child: Image.asset(
                          'assets/images/waiting_icon.png',
                          width: 200,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Título principal
                  Text(
                    _getTitleByStatus(request.status),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF17152F),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Badge com o Status
                  Center(
                    child: RequestStatusBadge(status: request.status),
                  ),
                  const SizedBox(height: 20),

                  // Card de detalhes / orientações
                  WaitingInfoCard(
                    status: request.status,
                    className: request.className,
                  ),                  
                  
                  const SizedBox(height: 16),

                  // Box de Motivo (Rejeição ou Alteração)
                  if (request.status == MembershipRequestStatus.rejected &&
                      (request.rejectionReason?.isNotEmpty ?? false)) ...[
                    _buildReasonBox(
                      title: "Motivo da Rejeição",
                      reason: request.rejectionReason!,
                      color: const Color(0xFFDC2626),
                      bgColor: const Color(0xFFFEF2F2),
                      borderColor: const Color(0xFFFECACA),
                    ),
                    const SizedBox(height: 16),
                  ],

                  if ((request.status == MembershipRequestStatus.changesRequested ||
                          request.status == MembershipRequestStatus.updated) &&
                      (request.changeReason?.isNotEmpty ?? false)) ...[
                    _buildReasonBox(
                      title: "Ajuste Solicitado pelo Professor",
                      reason: request.changeReason!,
                      color: const Color(0xFFD97706),
                      bgColor: const Color(0xFFFFFBEB),
                      borderColor: const Color(0xFFFDE68A),
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Botões e mensagens de instrução de acordo com o status
                  if (request.status == MembershipRequestStatus.rejected) ...[
                    SizedBox(
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: () => RouteController.redirectToRequestClassEntryPage(context: context),
                        icon: const Icon(Icons.search, color: Colors.white),
                        label: const Text(
                          'Solicitar entrada em uma nova turma',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF5424D6),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Caso queira tentar a mesma turma novamente, basta selecioná-la na busca.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                        height: 1.3,
                      ),
                    ),
                  ] else ...[
                    SizedBox(
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const EditProfilePage(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.person_outline, color: Colors.white),
                        label: Text(
                          request.status == MembershipRequestStatus.changesRequested
                              ? 'Corrigir meu perfil'
                              : 'Editar meu perfil',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF5424D6),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  String _getTitleByStatus(MembershipRequestStatus status) {
    switch (status) {
      case MembershipRequestStatus.requested:
      case MembershipRequestStatus.updated:
        return 'Cadastro em análise';
      case MembershipRequestStatus.changesRequested:
        return 'Ajustes necessários';
      case MembershipRequestStatus.rejected:
        return 'Solicitação Recusada';
      case MembershipRequestStatus.approved:
        return 'Solicitação Aprovada!';
    }
  }

  Color _getHeaderBgColor(MembershipRequestStatus status) {
    switch (status) {
      case MembershipRequestStatus.rejected:
        return const Color(0xFFFEF2F2);
      case MembershipRequestStatus.changesRequested:
        return const Color(0xFFFFFBEB);
      default:
        return const Color(0xFFF3EFFF);
    }
  }

  Widget _buildReasonBox({
    required String title,
    required String reason,
    required Color color,
    required Color bgColor,
    required Color borderColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, size: 18, color: color),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            reason,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF334155),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}