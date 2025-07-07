import 'package:flutter/material.dart';

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color background;
  final VoidCallback onTap;

  const ActionButton({
    Key? key,
    required this.icon,
    required this.label,
    required this.color,
    required this.background,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: color,
          textStyle: Theme.of(context).textTheme.labelLarge,
        ),
        icon: Icon(icon, color: color),
        label: Text(label, overflow: TextOverflow.ellipsis, maxLines: 2),
        onPressed: onTap,
      ),
    );
  }
}
