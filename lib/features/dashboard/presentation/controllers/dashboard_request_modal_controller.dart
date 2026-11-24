import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';
import 'package:sistema_abada_capoeira/features/events/domain/entities/event_request_entity.dart';
import 'package:sistema_abada_capoeira/core/requests/domain/entities/generic_request_status.dart';

class DashboardRequestModalController {
  DashboardRequestModalController._();

  static void showRequestDetailsModal(
    BuildContext context,
    EventRequestEntity request,
  ) {
    String title = "Detalhes da Solicitação";
    String? reason;

    if (request.status == GenericRequestStatus.changesRequested) {
      title = "Solicitação de Alterações";
      reason = request.changeReason.isEmpty
          ? request.changeReason
          : "Nenhum motivo informado.";
    } else if (request.status == GenericRequestStatus.rejected) {
      title = "Motivo da Recusa";
      reason = request.rejectionReason.isEmpty
          ? request.changeReason
          : "Nenhum motivo informado.";
    }

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: ColorConstants.surfaceColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: ColorConstants.textPrimary,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Observação:",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: ColorConstants.textSecondary,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: ColorConstants.backgroundColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: ColorConstants.borderColor),
              ),
              child: Text(
                reason ?? "Sem observações detalhadas.",
                style: const TextStyle(
                  color: ColorConstants.textPrimary,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("Fechar"),
          ),
        ],
      ),
    );
  }
}
