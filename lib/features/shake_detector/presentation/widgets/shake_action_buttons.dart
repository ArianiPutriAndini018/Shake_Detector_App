import 'package:flutter/material.dart';

import 'glass_panel.dart';

class ShakeActionButtons extends StatelessWidget {
  const ShakeActionButtons({
    required this.isListening,
    required this.accentColor,
    required this.onToggle,
    required this.onReset,
    super.key,
  });

  final bool isListening;
  final Color accentColor;
  final VoidCallback onToggle;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 52,
            child: FilledButton.icon(
              onPressed: onToggle,
              style: FilledButton.styleFrom(
                backgroundColor: accentColor,
                foregroundColor:
                    const Color(0xFF04111F),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(17),
                ),
                elevation: 0,
              ),
              icon: Icon(
                isListening
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
              ),
              label: Text(
                isListening
                    ? 'Hentikan Sensor'
                    : 'Aktifkan Sensor',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 52,
          height: 52,
          child: GlassPanel(
            padding: EdgeInsets.zero,
            borderRadius: 17,
            child: IconButton(
              tooltip: 'Reset penghitung',
              onPressed: onReset,
              icon: const Icon(
                Icons.refresh_rounded,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}