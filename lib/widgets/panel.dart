import 'package:flutter/material.dart';

class Panel extends StatelessWidget {
  final String title;
  final IconData? leadingIcon;
  final Widget child;
  final List<Widget>? actions;

  const Panel({
    super.key,
    required this.title,
    required this.child,
    this.leadingIcon,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                if (leadingIcon != null)
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withOpacity(.08),
                    ),
                    alignment: Alignment.center,
                    margin: const EdgeInsets.only(right: 10),
                    child: Icon(leadingIcon,
                        size: 18, color: Theme.of(context).colorScheme.primary),
                  ),
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const Spacer(),
                if (actions != null) ...actions!,
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}
