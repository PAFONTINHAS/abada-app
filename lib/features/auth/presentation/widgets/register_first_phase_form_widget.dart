import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/controllers/register_form_controller.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/widgets/cpf_usage_reason_dialog_widget.dart';
import 'package:sistema_abada_capoeira/shared/inputs/custom_text_input/custom_text_input.dart';

class RegisterFirstPhaseFormWidget extends StatelessWidget {
  const RegisterFirstPhaseFormWidget({super.key});

  void _showCpfInfoModal(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => const CpfUsageReasonDialogWidget()
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final phoneMaskFormatter = MaskTextInputFormatter(
      mask: '(##) #####-####',
      filter: {'#': RegExp(r'[0-9]')},
      type: MaskAutoCompletionType.lazy,
    );

    final cpfMaskFormatter = MaskTextInputFormatter(
      mask: '###.###.###-##',
      filter: {'#': RegExp(r'[0-9]')},
      type: MaskAutoCompletionType.lazy,
    );

    final formController = context.read<RegisterFormController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Align(
          alignment: Alignment.center,
          child: Text(
            'Dados Pessoais',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        const Align(
          alignment: Alignment.center,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'Preencha suas informações para criar sua conta',
              style: TextStyle(fontSize: 17),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        const SizedBox(height: 15),
        CustomTextInput(
          label: 'Nome Completo',
          prefixIcon: const Icon(Icons.person_2_outlined),
          hintText: 'Digite seu nome',
          controller: formController.fullNameController,
        ),
        const SizedBox(height: 15),
        CustomTextInput(
          label: 'Email',
          prefixIcon: const Icon(Icons.email_outlined),
          hintText: 'seu@email.com',
          controller: formController.emailController,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 15),
        CustomTextInput(
          label: 'CPF',
          prefixIcon: const Icon(Icons.badge_outlined),
          hintText: '123.456.789-10',
          controller: formController.cpfController,
          keyboardType: TextInputType.number,
          hasMask: true,
          mask: cpfMaskFormatter,
        ),
        const SizedBox(height: 6),
        Align(
          alignment: Alignment.centerLeft,
          child: InkWell(
            onTap: () => _showCpfInfoModal(context),
            borderRadius: BorderRadius.circular(4),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 2),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 16,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Por que precisamos do seu CPF?',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: theme.colorScheme.primary,
                      decoration: TextDecoration.underline,
                      decorationColor: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 15),
        CustomTextInput(
          label: 'Telefone',
          prefixIcon: const Icon(Icons.phone_outlined),
          hintText: '(11) 999999-9999',
          controller: formController.phoneController,
          mask: phoneMaskFormatter,
          keyboardType: TextInputType.number,
          hasMask: true,
        ),
        const SizedBox(height: 15),
        CustomTextInput(
          label: 'Senha',
          prefixIcon: const Icon(Icons.password),
          isPasswordField: true,
          hintText: 'Digite sua senha',
          controller: formController.passwordController,
          keyboardType: TextInputType.visiblePassword,
        ),
        const SizedBox(height: 15),
        CustomTextInput(
          label: 'Confirmar Senha',
          prefixIcon: const Icon(Icons.password),
          isPasswordField: true,
          hintText: 'Confirme sua senha',
          controller: formController.confirmPasswordController,
          keyboardType: TextInputType.visiblePassword,
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}
