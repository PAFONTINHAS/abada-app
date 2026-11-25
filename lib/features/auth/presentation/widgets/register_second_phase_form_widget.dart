import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/core/utils/abada_belts.dart';
import 'package:sistema_abada_capoeira/shared/inputs/custom_text_input/custom_text_input.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/controllers/register_form_controller.dart';
import 'package:sistema_abada_capoeira/shared/class_location_list_widget/classes_location_list_widget.dart';
import 'package:sistema_abada_capoeira/shared/inputs/dropdown_input_widget.dart';

class RegisterSecondPhaseFormWidget extends StatefulWidget {
  const  RegisterSecondPhaseFormWidget({super.key});

  @override
  State<RegisterSecondPhaseFormWidget> createState() => _RegisterSecondPhaseFormWidgetState();
}

class _RegisterSecondPhaseFormWidgetState extends State<RegisterSecondPhaseFormWidget> {

  final belts = AbadaBelts.belts.map((studentBelt) {
    return DropdownMenuItem<String>(
      value: studentBelt.belt,
      child: Text(studentBelt.belt, overflow: TextOverflow.ellipsis),
    );
  }).toList();

  @override
  Widget build(BuildContext context) {
    final formController = context.watch<RegisterFormController>();

    return Column(
      children: [
        Align(
          alignment: Alignment.center,
          child: Text(
            "Mais Informações",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),

        Align(
          alignment: Alignment.center,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              "Complete seus dados para finalizar o cadastro",
              style: TextStyle(fontSize: 17),
              textAlign: TextAlign.center,
            ),
          ),
        ),

        CustomTextInput(
          label: "Apelido",
          prefixIcon: Icon(Icons.person_2_outlined),
          hintText: "Digite seu apelido",
          controller: formController.nicknameController,
        ),

        SizedBox(height: 20),

        DropdownInputWidget(
          items: belts,
          menuMaxHeight: 500,
          inputHint: "Selecione sua corda",
          initialValue: formController.beltController.text,
          onSelectedItem: (value) => formController.setBelt(value),
        ),

        SizedBox(height: 15),



        const ClassesLocationListWidget(),
      ],
    );
  }
}
