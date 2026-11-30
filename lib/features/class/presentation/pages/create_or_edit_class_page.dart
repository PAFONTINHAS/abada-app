import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:sistema_abada_capoeira/core/router/redirection_method.dart';
import 'package:sistema_abada_capoeira/core/services/logging_service.dart';
import 'package:sistema_abada_capoeira/core/utils/app_message_handler.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';
import 'package:sistema_abada_capoeira/shared/buttons/custom_text_button.dart';
import 'package:sistema_abada_capoeira/shared/body/standard_scaffold_body_widget.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_entity.dart';
import 'package:sistema_abada_capoeira/shared/inputs/custom_text_input/custom_text_input.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/controllers/class_controller.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/widgets/header_unit_name_widget.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/controllers/schedule_controller.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/profile_controller.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/controllers/class_form_controller.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/widgets/create_or_edit_schedule_widget.dart';
import 'package:sistema_abada_capoeira/features/location/presentation/controllers/create_location_controller.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/widgets/class_form_page_address_field_widget.dart';

class CreateOrEditClassPage extends StatefulWidget {
  const CreateOrEditClassPage({super.key, this.classEntity});

  final ClassEntity? classEntity;

  @override
  State<CreateOrEditClassPage> createState() => _CreateOrEditClassPageState();
}

class _CreateOrEditClassPageState extends State<CreateOrEditClassPage> {

  @override
  void initState(){

    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_){

      final formController = context.read<ClassFormController>();
      final scheduleController = context.read<ScheduleController>();
      final locationController = context.read<CreateLocationController>();

      formController.clearControllers();
      scheduleController.clearFields();
      locationController.cleanController();

      if(widget.classEntity == null) return;

      formController.beginEditing(widget.classEntity!);
      scheduleController.beginEditing(widget.classEntity!.schedule);
      locationController.setFullAddress(widget.classEntity!.locationAddress);
    });
  }

  @override
  Widget build(BuildContext context) {

    final classController = context.read<ClassController>();
    final profileController = context.read<ProfileController>();
    final scheduleController = context.read<ScheduleController>();
    final formController = context.watch<ClassFormController>(); 
    final createLocationController = context.watch<CreateLocationController>();
    final user = profileController.userProfile;

    final bool isEditing = formController.isEditing;

    final pageTitle = !isEditing ? "Criar Turma" : "Editar Turma";

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          pageTitle,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),
      body: StandardScaffoldBodyWidget(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            const HeaderUnitNameWidget(),

            const SizedBox(height: 20),
          
            CustomTextInput(
              label: "Nome da Turma / Unidade",
              controller: formController.classUnitController,
              hintText: "Turma Santo Amaro / Unidade Batel",
              onChanged: (value) => formController.setClassUnitController(value),
            ),

            const SizedBox(height: 20),

            ClassFormPageAddressFieldWidget(
              formController: formController,
              createLocationController: createLocationController,
            ),

            SizedBox(height: 20),

            const CreateOrEditScheduleWidget(),

            SizedBox(height: 30,),

            CustomTextButton(
              text: pageTitle,
              onPressed: () async{

                LoggingService.displayInfo("Processando requisição");

                String? selectedLocationId;
                String? selectedLocationAddress;

                ClassEntity? classForEdit = formController.classForEdit;

                if(isEditing && classForEdit != null && classForEdit.locationAddress == formController.locationController.text){

                  LoggingService.displayInfo("Edição de turma. Endereço não alterado");

                  selectedLocationId = classForEdit.locationId;
                  selectedLocationAddress = classForEdit.locationAddress;

                } else{

                  LoggingService.displayInfo("Endereço alterado ou nova turma sendo criada");


                  final locationSaved = await createLocationController.saveLocation(
                    name: formController.classUnitController.text,
                    userId: user.uid,
                  );

                  LoggingService.displayInfo("Location Saved: $locationSaved");

                  selectedLocationId = createLocationController.selectedLocationId;
                  selectedLocationAddress = createLocationController.selectedLocationAddress;


                  if(!context.mounted || !locationSaved || selectedLocationId == null || selectedLocationAddress == null) return;
                }

                final scheduleList = scheduleController.scheduleList;

                if (scheduleList.isEmpty){
                  return AppMessageHandler.showWarning(
                    context,
                    "Adicione ao menos um dia de aula com seu respectivo horário",
                  );
                }

                final classEntity = !isEditing
                    ? formController.buildClassEntity(scheduleList, user, selectedLocationId, createLocationController.fullAddress.text)
                    : formController.buildUpdatedClassEntity(scheduleList, selectedLocationId, selectedLocationAddress);

                if(classEntity == null) return;
                
                final success = !isEditing
                    ? await classController.createClass(classEntity)
                    : await classController.updateClass(classEntity);

                if(!context.mounted) return;

                if(success){

                  final successMessage = !isEditing
                      ? "Turma criada com sucesso!"
                      : "Turma atualizada com sucesso!";

                  AppMessageHandler.showSuccess(context, successMessage);

                  formController.clearControllers();
                  scheduleController.clearFields();
                  !isEditing
                      ? context.pop()
                      : RouteController.redirectToStudentClassPage(
                          context: context,
                          classEntity: classEntity,
                          redirectionMethod: RedirectionMethod.PUSH_REPLACEMENT,
                        );

                  return;
                }

                AppMessageHandler.showError(context, "Erro: ${classController.errorMessage}");
              },
              color: ColorConstants.indigoColor,
              textColor: ColorConstants.whiteColor,
              alignment: Alignment.center
            )
          ]
        ),
      ),
    );
  }
}
