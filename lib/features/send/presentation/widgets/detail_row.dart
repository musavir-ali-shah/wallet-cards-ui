import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';

/// "Label ........ value" line used in the transfer summary and the receipt.
class DetailRow extends StatelessWidget {
  const DetailRow({required this.label, required this.value, super.key});

  /// Plain text value, for the common case.
  factory DetailRow.text({
    required String label,
    required String value,
    TextDirection? valueDirection,
    Key? key,
  }) => DetailRow(
    key: key,
    label: label,
    value: Builder(
      builder: (context) => Text(
        value,
        textAlign: TextAlign.end,
        textDirection: valueDirection,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: context.textStyles.labelMedium,
      ),
    ),
  );

  final String label;
  final Widget value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Spacing.xs),
      child: Row(
        // Space the label doesn't use goes between the two, so the value
        // always sits flush against the end edge.
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // On very narrow screens both sides shrink instead of overflowing;
          // the value gets more room because it carries the information.
          Flexible(
            flex: 2,
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.textStyles.bodySmall,
            ),
          ),
          const SizedBox(width: Spacing.md),
          Flexible(
            flex: 3,
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: value,
            ),
          ),
        ],
      ),
    );
  }
}
