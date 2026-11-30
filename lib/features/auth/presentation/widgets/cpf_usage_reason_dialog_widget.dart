import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/widgets/lgpd_bullet_item_widget.dart';
class CpfUsageReasonDialogWidget extends StatelessWidget {
  const CpfUsageReasonDialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Icon(
                Icons.shield_outlined,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Por que precisamos do seu CPF?',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  'Em conformidade com a Lei Geral de Proteção de Dados '
                  '(LGPD — Lei nº 13.709/2018), solicitamos o seu CPF para '
                  'finalidades legítimas, específicas e transparentes:',
                  style: TextStyle(fontSize: 14, height: 1.4),
                ),
                SizedBox(height: 12),
                LgpdBulletItemWidget(
                  title: 'Identificação unívoca do usuário',
                  description:
                      'Evita cadastros duplicados e vincula com segurança o '
                      'seu perfil às suas atividades e registros na plataforma.',
                ),
                SizedBox(height: 8),
                LgpdBulletItemWidget(
                  title: 'Rastreabilidade e auditoria',
                  description:
                      'Permite o registro de logs de segurança, prevenção a '
                      'fraudes e auditoria de ações críticas ou eventos '
                      'vinculados à conta.',
                ),
                SizedBox(height: 8),
                LgpdBulletItemWidget(
                  title: 'Desativação ou inativação de conta',
                  description:
                      'Garante a correta identificação do titular em '
                      'solicitações de bloqueio, desativação, suspensão ou '
                      'exclusão, bem como o cumprimento de obrigações legais '
                      'e regulatórias.',
                ),
                SizedBox(height: 12),
                Text(
                  'Seus dados são tratados com medidas de segurança '
                  'adequadas e você pode exercer seus direitos previstos na '
                  'LGPD (como confirmação de tratamento, acesso, correção ou '
                  'eliminação, quando aplicável) pelos canais oficiais da '
                  'plataforma.',
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(),
              child: const Text('Entendi'),
            ),
          ],
        );
  }
}