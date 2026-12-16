import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/shared/inputs/dropdown_input_widget.dart';

class PrivacySettingBottomSheetWidget extends StatefulWidget {
  final Function(bool) onAccept;

  const PrivacySettingBottomSheetWidget({super.key, required this.onAccept});

  @override
  State<PrivacySettingBottomSheetWidget> createState() =>
      _PrivacySettingBottomSheetWidgetState();
}

class _PrivacySettingBottomSheetWidgetState
    extends State<PrivacySettingBottomSheetWidget> {
  String initialValue = "display_data";

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF1C838F);

    return SafeArea(
      child: PopScope(
        canPop: false, // Bloqueia o fechamento sem o aceite
        child: Container(
          padding: const EdgeInsets.all(24.0),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar no topo
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),

              // Ícone Ilustrativo
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.privacy_tip_outlined,
                  color: primaryColor,
                  size: 40,
                ),
              ),
              const SizedBox(height: 16),

              // Título
              const Text(
                'Ajuste sua privacidade',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3142),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // Descrição
              Text(
                'Defina como você quer aparecer para os seus colegas de turma. Ao selecionar "Não desejo me identificar", seu nome e apelido não serão mostrados, e você será identificado apenas pela sua corda, protegendo sua identidade.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              const Divider(),
              const SizedBox(height: 8),

              DropdownInputWidget(
                items: [
                  DropdownMenuItem<String>(
                    value: "display_data",
                    child: Text("Desejo me identificar"),
                  ),

                  DropdownMenuItem<String>(
                    value: "hide_data",
                    child: Text("Não desejo me identificar"),
                  ),
                ],
                inputHint: "Sobre a sua privacidade na turma",
                initialValue: initialValue,
                onSelectedItem: (value) {
                  if (value == null) return;

                  setState(() => initialValue = value);
                },
              ),

              SizedBox(height: 15),
              // Botão de Aceitar e Continuar
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    disabledBackgroundColor: Colors.grey[300],
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    widget.onAccept(initialValue == "display_data");
                  },
                  child: const Text(
                    'Aceitar e Continuar',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
