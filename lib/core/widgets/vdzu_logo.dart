import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/constants/app_constants.dart';

/// Displays the bundled VDZU brand logo asset with rounded Material 3 framing.
class VdzuLogo extends StatelessWidget {
  const VdzuLogo({
    super.key,
    this.size = 40,
    this.borderRadius = 12,
    this.showShadow = false,
  });

  final double size;
  final double borderRadius;
  final bool showShadow;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final assetPath = size <= 48
        ? AppConstants.logoSmallAssetPath
        : AppConstants.logoAssetPath;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: colorScheme.primary.withValues(alpha: 0.28),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ]
            : null,
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        assetPath,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(
          color: colorScheme.primaryContainer,
          alignment: Alignment.center,
          child: Text(
            'V',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}
