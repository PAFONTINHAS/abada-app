import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/features/member_validation/domain/entities/membership_request.dart';
import 'package:sistema_abada_capoeira/features/member_validation/presentation/controllers/membership_validation_controller.dart';
import 'package:sistema_abada_capoeira/features/member_validation/presentation/widgets/membership_request_item_widget.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/profile_change_request_entity.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/widgets/profile_change_request_item_widget.dart';
import 'package:sistema_abada_capoeira/shared/widgets/requests_empty_state_widget.dart';

class DashboardRequestsSectionWidget extends StatelessWidget {
  final List<MembershipRequest> memberEntryRequests;
  final List<ProfileChangeRequestEntity> profileChangeRequests;
  final String professorId;

  const DashboardRequestsSectionWidget({
    super.key,
    required this.memberEntryRequests,
    required this.profileChangeRequests,
    required this.professorId,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<MembershipValidationController>(
      builder: (context, controller, child) {

        final requestsList = controller.requests;
        final totalRequests = requestsList.length + profileChangeRequests.length;
        final visibleRequests = totalRequests > 3 ? 3 : totalRequests;

        return Container(
          clipBehavior: Clip.antiAlias,
          height: 250,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200, width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: totalRequests == 0
              ? const RequestEmptyStateWidget()
              : ListView.builder(
                  itemCount: visibleRequests,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) => _buildRequestCard(index, requestsList),
                ),
        );
      },
    );
  }

  Widget _buildRequestCard(int index, List<MembershipRequest> requestsList) {
    if (index < requestsList.length) {
      return MembershipRequestItemWidget(
        request: requestsList[index],
        professorId: professorId,
      );
    }

    final profileIndex = index - requestsList.length;
    return ProfileChangeRequestItemWidget(
      request: profileChangeRequests[profileIndex],
    );
  }
}
