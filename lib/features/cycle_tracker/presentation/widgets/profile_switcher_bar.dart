import 'package:material_ui/material_ui.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_profile.dart';

/// Maps persisted avatar keys to crisp Material icons.
IconData iconForCycleAvatar(String avatarKey) {
  return switch (avatarKey) {
    'favorite' => Icons.favorite_rounded,
    'spa' => Icons.spa_rounded,
    'face' => Icons.face_3_rounded,
    'star' => Icons.star_rounded,
    'sparkle' => Icons.auto_awesome_rounded,
    _ => Icons.person_rounded,
  };
}

/// Horizontal profile switcher bar supporting 1+ tracked individuals.
class ProfileSwitcherBar extends StatelessWidget {
  const ProfileSwitcherBar({
    super.key,
    required this.profiles,
    required this.activeProfileId,
    required this.onSelect,
    required this.onAddProfile,
    required this.onEditProfile,
  });

  final List<CycleProfile> profiles;
  final String? activeProfileId;
  final ValueChanged<CycleProfile> onSelect;
  final VoidCallback onAddProfile;
  final ValueChanged<CycleProfile> onEditProfile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final profile in profiles) ...[
            Builder(
              builder: (context) {
                final isSelected = profile.id == activeProfileId;
                final accent = Color(profile.colorValue);

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: InputChip(
                    selected: isSelected,
                    showCheckmark: false,
                    selectedColor: accent.withValues(alpha: 0.18),
                    side: BorderSide(
                      color: isSelected
                          ? accent
                          : colorScheme.outlineVariant.withValues(alpha: 0.6),
                      width: isSelected ? 1.5 : 1,
                    ),
                    avatar: CircleAvatar(
                      backgroundColor: accent,
                      child: Icon(
                        iconForCycleAvatar(profile.avatarKey),
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                    label: Text(
                      '${profile.name} (${profile.relationshipLabel})',
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                    onPressed: () => onSelect(profile),
                    onDeleted: isSelected ? () => onEditProfile(profile) : null,
                    deleteIcon: const Icon(Icons.edit_outlined, size: 16),
                    deleteButtonTooltipMessage: 'Edit profile',
                  ),
                );
              },
            ),
          ],
          ActionChip(
            avatar: const Icon(Icons.person_add_alt_1_rounded, size: 18),
            label: const Text('Add Profile'),
            onPressed: onAddProfile,
          ),
        ],
      ),
    );
  }
}
