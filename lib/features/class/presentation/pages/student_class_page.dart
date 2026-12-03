import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';
import 'package:sistema_abada_capoeira/core/services/logging_service.dart';
import 'package:sistema_abada_capoeira/core/utils/app_message_handler.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/user_profile_entity.dart';
import 'package:sistema_abada_capoeira/shared/appBar/custom_app_bar_widget.dart';
import 'package:sistema_abada_capoeira/shared/body/standard_scaffold_body_widget.dart';
import 'package:sistema_abada_capoeira/shared/section_widgets/section_title_widget.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_entity.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_member_entity.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/controllers/class_controller.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/profile_controller.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/widgets/class_members_list_widget.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/widgets/student_page_button_widget.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/widgets/student_page_belt_info_card_widget.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/widgets/student_page_class_info_card_widget.dart';

class StudentClassPage extends StatefulWidget {
  const StudentClassPage({super.key, this.selectedClass});

  final ClassEntity? selectedClass;

  @override
  State<StudentClassPage> createState() => StudentClassPageState();
}

class StudentClassPageState extends State<StudentClassPage> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async{

      final classController = context.read<ClassController>();
      final profileController = context.read<ProfileController>();

      UserProfileEntity userProfileEntity = profileController.userProfile;

      final selectedClass = widget.selectedClass ?? classController.attendedClasses.first;

      classController.setSelectedClass(selectedClass);

      if(selectedClass.members.isEmpty && selectedClass.membersQuantity > 0){
        LoggingService.displayInfo("Lista de membros vazia, pegando do servidor");

        await classController.getClassMembers(widget.selectedClass!.classId, userProfileEntity.uid);
      }else{
        LoggingService.displayInfo("Lista de membros encontrada localmente");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final profileController = context.read<ProfileController>();
    final classController = context.read<ClassController>();
    final userProfile = profileController.userProfile;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: CustomAppBarWidget(
        pageTitle: "Minha Turma",
        onNotificationTap: (){} ,
      ),
      body: StandardScaffoldBodyWidget(
        padding: EdgeInsets.all(16),
        child: Consumer<ClassController>(
          builder: (context, controller, child) {

            if (controller.isLoading) {
              return Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(),

                    Text("Carregando os dados da sua turma..."),
                  ],
                ),
              );
            }

            if(controller.errorMessage != null || controller.selectedClass == null){
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),

                  Text("Houve um erro ao carregar sua turma: ${controller.errorMessage}"),
                ],
              );
            }

            ClassEntity selectedClass = classController.selectedClass!;

            final userIsProfessor = userProfile.uid == selectedClass.professor.professorId;

            final classMetrics = controller.getClassMetrics(
              selectedClass,
              currentUserId: userProfile.uid,
            );

            Future<void> removeStudent(ClassMemberEntity student) async {
              final shouldRemove = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Remover aluno?'),
                  content: Text(
                    'O aluno ${student.name ?? "selecionado"} será removido desta turma.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, false),
                      child: const Text('Cancelar'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.pop(dialogContext, true),
                      child: const Text('Remover'),
                    ),
                  ],
                ),
              );

              if (shouldRemove != true || !context.mounted) return;

              final success = await controller.removeStudentFromClass(
                studentId: student.studentId,
                classId: selectedClass.classId,
              );

              if (!context.mounted) return;
              if (success) {
                AppMessageHandler.showSuccess(context, 'Aluno removido da turma.');
              } else {
                AppMessageHandler.showError(
                  context,
                  controller.errorMessage ??
                      'Não foi possível remover o aluno.',
                );
              }
            }

            return Column(
              children: [
                StudentPageClassInfoCardWidget(
                  classEntity: selectedClass,
                  totalStudents: classMetrics.totalStudents,
                ),

                if (!userIsProfessor) ...[
                  const SizedBox(height: 12),
                  StudentPageBeltInfoCardWidget(
                    currentBelt: userProfile.currentBelt,
                  ),
                ],

                const SizedBox(height: 24),

                const SectionTitleWidget(sectionTitle: "Alunos"),
                const SizedBox(height: 8),

                // O Container agora estica para caber todos os alunos
                ClassMembersListWidget(
                  orderedStudents: classMetrics.orderedStudentsByBelt,
                  visibleStudentNameIds: classMetrics.visibleStudentNameIds,
                  onRemoveStudent: userIsProfessor ? removeStudent : null,
                ),

                if (userIsProfessor)
                  StudentPageButtonWidget(
                    icon: Icons.delete_outline,
                    buttonTitle: "Deletar turma",
                    buttonColor: Colors.red,
                    onPressed: () {},
                  )
                else ...[
                  StudentPageButtonWidget(
                    icon: Icons.cached_outlined,
                    buttonTitle: "Solicitar entrada em outra turma",
                    buttonColor: ColorConstants.indigoColor,
                    onPressed: () => RouteController.redirectToMigrateClassPage(
                      context: context,
                      classEntity: selectedClass,
                    ),
                  ),

                  StudentPageButtonWidget(
                    icon: Icons.logout,
                    buttonTitle: "Solicitar saída da turma",
                    buttonColor: Colors.red,
                    onPressed: () {},
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

