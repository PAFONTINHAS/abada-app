import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/core/utils/app_message_handler.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/profile_change_request_entity.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/pending_profile_change_requests_controller.dart';

class ProfileChangeRequestItemWidget extends StatelessWidget {
  final ProfileChangeRequestEntity request;

  const ProfileChangeRequestItemWidget({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<PendingProfileChangeRequestsController>();
    final isProcessing = controller.processingRequestIds.contains(request.id);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              request.userName,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),
            if (request.newNickname != null)
              _ChangeRow(
                label: 'Apelido',
                originalValue: request.originalNickname,
                newValue: request.newNickname!,
              ),
            if (request.newBelt != null) ...[
              const SizedBox(height: 8),
              _ChangeRow(
                label: 'Corda',
                originalValue: request.originalBelt,
                newValue: request.newBelt!,
              ),
            ],
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: isProcessing
                      ? null
                      : () => _decide(context, approve: false),
                  child: const Text('Rejeitar'),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: isProcessing
                      ? null
                      : () => _decide(context, approve: true),
                  child: isProcessing
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Aprovar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _decide(BuildContext context, {required bool approve}) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(approve ? 'Aprovar alteração?' : 'Rejeitar alteração?'),
        content: Text(
          approve
              ? 'Os dados solicitados substituirão os dados atuais.'
              : 'Os dados atuais serão mantidos e a solicitação será descartada.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(approve ? 'Aprovar' : 'Rejeitar'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final controller = context.read<PendingProfileChangeRequestsController>();
    final success = await controller.decide(request: request, approve: approve);
    if (!context.mounted) return;

    if (success) {
      AppMessageHandler.showSuccess(
        context,
        approve ? 'Alteração aprovada.' : 'Alteração rejeitada.',
      );
    } else {
      AppMessageHandler.showError(
        context,
        controller.actionErrorMessage ??
            'Não foi possível concluir a solicitação.',
      );
    }
  }
}

class _ChangeRow extends StatelessWidget {
  final String label;
  final String originalValue;
  final String newValue;

  const _ChangeRow({
    required this.label,
    required this.originalValue,
    required this.newValue,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
        Text('$originalValue -> $newValue'),
      ],
    );
  }
}
