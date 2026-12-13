import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/mk_card.dart';
import '../../core/widgets/mk_image.dart';

/// Experts who have answered in the community, with a follow toggle.
class ExpertsScreen extends StatelessWidget {
  const ExpertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final experts = <String, String>{
      for (final post in state.posts) ...{
        if (post.isExpert) post.author: post.role,
        for (final comment in post.comments)
          if (comment.isExpert) comment.author: comment.role,
      },
    }.entries.toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Wataalamu')),
      body: experts.isEmpty
          ? const Center(
              child: EmptyState(
                icon: Icons.school_outlined,
                title: 'Hakuna wataalamu bado',
                message: 'Wataalamu wataonekana hapa wakijibu maswali.',
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(AppSpacing.page),
              itemCount: experts.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final name = experts[index].key;
                final following = state.isFollowing(name);
                return MkCard(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    children: [
                      FarmerAvatar(initials: initialsOf(name)),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(name, style: AppText.bodyStrong),
                            Text(experts[index].value, style: AppText.small),
                          ],
                        ),
                      ),
                      FilterChip(
                        label: Text(following ? 'Unafuata' : 'Fuata'),
                        selected: following,
                        onSelected: (_) => state.toggleFollow(name),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
