import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AboutCard extends StatefulWidget {
  const AboutCard({super.key});

  @override
  State<AboutCard> createState() => _AboutCardState();
}

class _AboutCardState extends State<AboutCard> {
  PackageInfo? _packageInfo;

  @override
  void initState() {
    super.initState();
    _loadPackageInfo();
  }

  Future<void> _loadPackageInfo() async {
    final packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      _packageInfo = packageInfo;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'About',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            
            _buildInfoItem('App Name', _packageInfo?.appName ?? 'YouTube Clone'),
            _buildInfoItem('Version', _packageInfo?.version ?? '1.0.0'),
            _buildInfoItem('Build Number', _packageInfo?.buildNumber ?? '1'),
            _buildInfoItem('Package Name', _packageInfo?.packageName ?? 'com.example.youtube_clone'),
            
            const SizedBox(height: 16),
            
            Text(
              'A parental control video player app that allows curated video viewing without exposure to YouTube\'s algorithm. Videos are stored locally and can be compressed to save space.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            
            const SizedBox(height: 16),
            
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: _showLicenses,
                child: const Text('View Licenses'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  void _showLicenses() {
    showLicensePage(
      context: context,
      applicationName: 'YouTube Clone',
      applicationVersion: _packageInfo?.version ?? '1.0.0',
    );
  }
}
