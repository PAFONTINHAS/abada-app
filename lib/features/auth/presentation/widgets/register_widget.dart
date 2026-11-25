import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/core/utils/app_message_handler.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/controllers/home_page_controller.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/models/auth_status.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/models/register_phase.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/widgets/form_button_widget.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/controllers/auth_controller.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/widgets/register_phase_based_button.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/controllers/register_form_controller.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/widgets/register_phase_progress_widget.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/widgets/register_first_phase_form_widget.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/widgets/register_second_phase_form_widget.dart';
import 'package:sistema_abada_capoeira/features/location/presentation/controllers/student_class_selection_controller.dart';


class RegisterWidget extends StatefulWidget {
  const RegisterWidget({super.key});

  @override
  State<RegisterWidget> createState() => _RegisterWidgetState();
}

class _RegisterWidgetState extends State<RegisterWidget> {
  
  @override
  void initState(){
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_){

      final controller = context.read<StudentClassSelectionController>();

      controller.initNearbyLocations();
    });
  }

  @override
  Widget build(BuildContext context) {

    final authController = context.read<AuthController>();
    final formController = context.read<RegisterFormController>();
    final locationController = context.read<StudentClassSelectionController>();
    return Selector<RegisterFormController, RegisterPhase>(
      selector: (_, controller) => controller.registerPhase,
      builder: (context, registerPhase, child){

        return Padding(
          padding: EdgeInsetsGeometry.all(25),
          child: Column(
            children: [
              
              RegisterPhaseProgressWidget(registerPhase: registerPhase),

              SizedBox(height: 15),
              
              if(registerPhase == RegisterPhase.firstPhase) RegisterFirstPhaseFormWidget(),

              if(registerPhase == RegisterPhase.secondPhase) RegisterSecondPhaseFormWidget(),
              
              SizedBox(height: 20),

              if(registerPhase == RegisterPhase.secondPhase) SizedBox(height: 40),

              RegisterPhaseBasedButton(
                registerPhase: registerPhase,
                onFirstPhasePressed: () => formController.moveToTheNextPhase(),
                onSecondPhasePressed: () async{

                  AppMessageHandler.showInfo(context, "Criando sua conta");

                  if(locationController.classRequestEntryEntity == null) return;

                  final success = await formController.registerUser(locationController.classRequestEntryEntity!);

                  if(!context.mounted) return;

                  if(success){


                    authController.setAuthStatus(AuthStatus.initializing);

                    AppMessageHandler.showSuccess(context, "Conta criada com sucesso! Redirecionando...");

                    context.read<HomePageController>().setIsLogin(true);
                    return;
                  }

                  AppMessageHandler.showError(context, formController.errorMessage ?? "Erro");

                },
              ),

              SizedBox(height: 20),

              if(registerPhase == RegisterPhase.secondPhase)

                FormButtonWidget(
                  height: 52,
                  text: "Voltar",
                  buttonCollor: ColorConstants.indigoColor,
                  onPressed: () {
                    formController.returnToPreviousPhase();
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}

