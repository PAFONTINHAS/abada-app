import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';
import 'package:sistema_abada_capoeira/features/auth/domain/extensions/user_role_extension.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/controllers/auth_controller.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/acess_profile.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/profile_controller.dart';

// Lembre-se de importar o seu arquivo de ColorConstants
// import 'caminho_para/color_constants.dart';

class CustomAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final String pageTitle;
  final VoidCallback? onNotificationTap;

  const CustomAppBarWidget({
    super.key,
    required this.pageTitle,
    required this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    final profileController = context.read<ProfileController>();
    final userProfile = profileController.userProfile;

    final userRole = UserRoleExtension.convertToUIText(userProfile.role);

    return AppBar(
      // automaticallyImplyLeading: false,
      elevation: 0,
      backgroundColor: ColorConstants.whiteColor,
      scrolledUnderElevation: 0,
      titleSpacing: 16,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Nome da Página
          Text(
            pageTitle,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: ColorConstants.textPrimary,
            ),
          ),
          // Subtítulo com os dados do usuário (Apelido, Cargo e Corda)
          Text(
            '${userProfile.nickname} • $userRole • Corda ${userProfile.currentBelt}',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: ColorConstants.textSecondary,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: onNotificationTap,
          icon: const Icon(
            Icons.notifications_none_outlined,
            color: ColorConstants.textPrimary,
          ),
        ),

        IconButton(
          onPressed: () => showDevProfileSwitcher(context),
          icon: const Icon(
            Icons.manage_accounts_outlined,
            color: ColorConstants.textPrimary,
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

void showDevProfileSwitcher(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (modalContext) {
        return Container(
          padding: const EdgeInsets.all(16),
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.6,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '⚡ Dev Switcher - Troca de Perfil (TCC)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: FutureBuilder<DocumentSnapshot>(
                  future: FirebaseFirestore.instance
                      .collection('dev_test')
                      .doc('auth')
                      .get(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (!snapshot.hasData || !snapshot.data!.exists) {
                      return const Center(child: Text('Documento auth não encontrado.'));
                    }

                    final data = snapshot.data!.data() as Map<String, dynamic>?;
                    if (data == null || !data.containsKey('users')) {
                      return const Center(child: Text('Sem perfis dev configurados em "users".'));
                    }

                    // Pega o Map de usuários em "users"
                    final Map<String, dynamic> usersMap =
                        Map<String, dynamic>.from(data['users'] as Map);

                    if (usersMap.isEmpty) {
                      return const Center(child: Text('Nenhum usuário cadastrado.'));
                    }

                    // Transforma os pares chave/valor em uma lista
                    final entries = usersMap.entries.toList();

                    return ListView.separated(
                      shrinkWrap: true,
                      itemCount: entries.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {

                        final userData = Map<String, dynamic>.from(entries[index].value as Map);

                        final String nickname = userData['nickname'] ?? 'Sem nome';
                        final String email = userData['email'] ?? "Sem email";

                        final String roleStr =
                            userData['role'] ?? 'unvalidatedUser';

                        final UserRole role = _mapStringToUserRole(roleStr);

                        return ListTile(
                          leading: CircleAvatar(
                            child: Text(roleStr[0].toUpperCase()),
                          ),
                          title: Text(nickname),
                          subtitle: Text(roleStr),
                          onTap: () async {
                            Navigator.pop(modalContext);

                            // Executa a troca: reseta o status para initializing e força o GoRouter a ir para /splash
                            await context
                                .read<AuthController>()
                                .switchDevProfile(
                                  email: email,
                                  targetRole: role,
                                );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  UserRole _mapStringToUserRole(String roleStr) {
    switch (roleStr) {
      case 'professor':
        return UserRole.professor;
      case 'coordinator':
        return UserRole.coordinator;
      case 'unvalidatedUser':
      default:
        return UserRole.student;
    }
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
