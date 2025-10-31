import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../video_library/domain/entities/video.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';

class CompressionSettingsCard extends ConsumerWidget {
  const CompressionSettingsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsState = ref.watch(settingsControllerProvider);
    final settingsController = ref.read(settingsControllerProvider.notifier);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Compression Settings',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            
            // Quality Preset
            DropdownButtonFormField<String>(
              value: settingsState.compressionQuality,
              decoration: const InputDecoration(
                labelText: 'Quality Preset',
                border: OutlineInputBorder(),
              ),
              items: CompressionQuality.values.map((quality) {
                return DropdownMenuItem(
                  value: quality.name,
                  child: Text(quality.displayName),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  settingsController.setCompressionQuality(value);
                }
              },
            ),
            
            const SizedBox(height: 16),
            
            // Auto Compress Toggle
            SwitchListTile(
              title: const Text('Auto Compress'),
              subtitle: const Text('Automatically compress new videos'),
              value: settingsState.autoCompress,
              onChanged: settingsController.setAutoCompress,
            ),
            
            // WiFi Only Toggle
            SwitchListTile(
              title: const Text('WiFi Only'),
              subtitle: const Text('Only compress when connected to WiFi'),
              value: settingsState.wifiOnly,
              onChanged: settingsController.setWifiOnly,
            ),
            
            // Charging Only Toggle
            SwitchListTile(
              title: const Text('Charging Only'),
              subtitle: const Text('Only compress when device is charging'),
              value: settingsState.chargingOnly,
              onChanged: settingsController.setChargingOnly,
            ),
            
            // Keep Original Toggle
            SwitchListTile(
              title: const Text('Keep Original'),
              subtitle: const Text('Keep original files after compression'),
              value: settingsState.keepOriginal,
              onChanged: settingsController.setKeepOriginal,
            ),
          ],
        ),
      ),
    );
  }
}
