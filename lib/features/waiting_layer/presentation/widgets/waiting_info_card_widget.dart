import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/features/member_validation/domain/entities/membership_request_status.dart';

class WaitingInfoCard extends StatelessWidget {
  final MembershipRequestStatus status;
  final String? className;

  const WaitingInfoCard({
    super.key,
    required this.status,
    this.className,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 18,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _getBorderColor(status),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            _getPrimaryMessage(status, className),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              height: 1.45,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFE2E8F0)),
          const SizedBox(height: 12),
          Text(
            _getSecondaryMessage(status),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              height: 1.4,
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  Color _getBorderColor(MembershipRequestStatus status) {
    switch (status) {
      case MembershipRequestStatus.changesRequested:
        return const Color(0xFFFDE68A);
      case MembershipRequestStatus.rejected:
        return const Color(0xFFFECACA);
      case MembershipRequestStatus.approved:
        return const Color(0xFFBBF7D0);
      case MembershipRequestStatus.requested:
      case MembershipRequestStatus.updated:
        return const Color(0xFFE2E8F0);
    }
  }

  String _getPrimaryMessage(MembershipRequestStatus status, String? className) {
    final classText = className != null ? ' na turma "$className"' : '';

    switch (status) {
      case MembershipRequestStatus.requested:
        return 'Sua solicitação de entrada$classText foi enviada e está aguardando a validação do professor responsável.';
      case MembershipRequestStatus.updated:
        return 'Suas informações foram atualizadas e a solicitação$classText voltou para a fila de análise do professor.';
      case MembershipRequestStatus.changesRequested:
        return 'O professor analisou seu perfil e solicitou alguns ajustes antes de aprovar sua entrada$classText.';
      case MembershipRequestStatus.rejected:
        return 'Sua solicitação de entrada$classText não foi aprovada pelo professor responsável neste momento.';
      case MembershipRequestStatus.approved:
        return 'Parabéns! Sua entrada$classText foi aprovada e seu acesso ao sistema está liberado.';
    }
  }

  String _getSecondaryMessage(MembershipRequestStatus status) {
    switch (status) {
      case MembershipRequestStatus.requested:
      case MembershipRequestStatus.updated:
        return 'Assim que seu vínculo for aprovado, você terá acesso total às turmas, graduações e eventos do aplicativo.';
      case MembershipRequestStatus.changesRequested:
        return 'Verifique as orientações do professor abaixo, atualize seu perfil e a solicitação será reavaliada automaticamente.';
      case MembershipRequestStatus.rejected:
        return 'Você pode verificar o motivo abaixo e tentar uma nova solicitação em outra turma ou na mesma turma novamente.';
      case MembershipRequestStatus.approved:
        return 'Aproveite todos os recursos do aplicativo e bons treinos!';
    }
  }
}