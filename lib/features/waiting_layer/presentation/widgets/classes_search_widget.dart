import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/shared/clickable/clickable_widget.dart';

class ClassesSearchWidget extends StatelessWidget {
  const ClassesSearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Logo ABADÁ
              Align(
                alignment: Alignment.topRight,
                child: Image.asset('assets/images/logo.png', width: 90),
              ),
              const SizedBox(height: 32),

              // Ícone / Ilustração de Busca
              Center(
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: ColorConstants.indigoLight,
                  ),
                  child: const Icon(
                    Icons.search_off_rounded,
                    size: 56,
                    color: ColorConstants.indigoColor,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Título
              const Text(
                'Nenhuma solicitação encontrada',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: ColorConstants.textPrimary,
                ),
              ),
              const SizedBox(height: 8),

              // Subtítulo / Descrição
              const Text(
                'Você ainda não possui uma solicitação vinculada a uma turma. Escolha uma turma para enviar seu pedido de entrada.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: ColorConstants.textSecondary,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 32),

              // Botão Principal utilizando ClickableWidget
              ClickableWidget(
                padding: EdgeInsets.zero,
                color: ColorConstants.indigoColor,
                onTap: () => RouteController.redirectToRequestClassEntryPage(
                  context: context,
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_circle_outline,
                        color: ColorConstants.whiteColor,
                        size: 20,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Buscar / Entrar em uma Turma',
                        style: TextStyle(
                          color: ColorConstants.whiteColor,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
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