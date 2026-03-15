import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/player_bloc.dart';
import '../blocs/player_load_events.dart';
import '../theme/app_colors.dart';

class MenuDrawer extends StatelessWidget {
  final double currentPitch;
  final double currentVolume;

  const MenuDrawer({
    Key? key,
    required this.currentPitch,
    required this.currentVolume,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<PlayerBloc>();
    final pitch = currentPitch;
    final volume = currentVolume;

    final pitchValues = [0.25, 0.5, 0.75, 1.0, 2.0];

    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.backgroundGradient,
      ),
      child: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isSmallScreen = constraints.maxHeight < 600;
            return Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.fromLTRB(
                    24,
                    isSmallScreen ? 32 : 60,
                    24,
                    isSmallScreen ? 24 : 40,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle('Ajustes'),
                      const SizedBox(height: 8),
                      Text(
                        'Controla la reproducción',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: isSmallScreen ? 14 : 16,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSectionTitle('Velocidad (Pitch)'),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 12.0,
                          runSpacing: 12.0,
                          children: pitchValues.map((value) {
                            return _buildPitchButton(
                              value: value,
                              isSelected: pitch == value,
                              onPressed: () {
                                bloc.add(ChangePitchEvent(value));
                              },
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 32),
                        _buildSectionTitle('Volumen'),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Row(
                            children: [
                              const Icon(
                                CupertinoIcons.volume_down,
                                color: AppColors.textSecondary,
                                size: 20,
                              ),
                              Expanded(
                                child: Slider(
                                  min: 0.0,
                                  max: 1.0,
                                  value: volume,
                                  onChanged: (newVolume) {
                                    bloc.add(ChangeVolumeEvent(newVolume));
                                  },
                                ),
                              ),
                              const Icon(
                                CupertinoIcons.volume_up,
                                color: AppColors.textSecondary,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 16,
        fontWeight: FontWeight.w300,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildPitchButton({
    required double value,
    required bool isSelected,
    required VoidCallback onPressed,
  }) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minSize: 0,
      onPressed: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: isSelected ? AppColors.accentGold : AppColors.surface,
          border: Border.all(
            color: isSelected
                ? AppColors.accentGold
                : AppColors.controlInactive,
            width: 1,
          ),
          boxShadow: isSelected
              ? [BoxShadow(color: AppColors.accentGold.withOpacity(0.4), blurRadius: 8, spreadRadius: 1)]
              : null,
        ),
        child: Text(
          "${value}x",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: isSelected ? AppColors.backgroundDark : AppColors.textPrimary,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}
