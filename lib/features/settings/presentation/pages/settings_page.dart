import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nmaxnav_flutter/core/theme/app_colors.dart';
import 'package:nmaxnav_flutter/core/theme/app_spacing.dart';
import 'package:nmaxnav_flutter/core/theme/app_theme.dart';

/// Settings page - app configuration and preferences
class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: _buildAppBar(),
      body: _buildSettingsList(),
    );
  }

  /// Build app bar
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      elevation: 0,
      automaticallyImplyLeading: true,
      title: Text(
        'Settings',
        style: AppTypography.titleLarge.copyWith(
          color: AppColors.onSurface,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  /// Build settings list
  Widget _buildSettingsList() {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      children: [
        // Navigation settings section
        _buildSettingsSection(
          'Navigation',
          [
            _buildSettingsTile(
              icon: Icons.navigation_outlined,
              title: 'Voice Guidance',
              subtitle: 'Turn-by-turn voice instructions',
              trailing: _buildSwitch(false),
            ),
            _buildSettingsTile(
              icon: Icons.volume_up_outlined,
              title: 'Voice Volume',
              subtitle: 'Adjust volume level',
              trailing: _buildChevron(),
            ),
            _buildSettingsTile(
              icon: Icons.alt_route_outlined,
              title: 'Auto Reroute',
              subtitle: 'Recalculate route when off course',
              trailing: _buildSwitch(true),
            ),
            _buildSettingsTile(
              icon: Icons.speed_outlined,
              title: 'Speed Alerts',
              subtitle: 'Warn when exceeding speed limit',
              trailing: _buildSwitch(false),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.xl),

        // Map settings section
        _buildSettingsSection(
          'Map Display',
          [
            _buildSettingsTile(
              icon: Icons.map_outlined,
              title: 'Map Style',
              subtitle: 'Standard',
              trailing: _buildChevron(),
            ),
            _buildSettingsTile(
              icon: Icons.zoom_out_map,
              title: '3D Buildings',
              subtitle: 'Show 3D building models',
              trailing: _buildSwitch(true),
            ),
            _buildSettingsTile(
              icon: Icons.traffic_outlined,
              title: 'Traffic Layer',
              subtitle: 'Display traffic conditions',
              trailing: _buildSwitch(false),
            ),
            _buildSettingsTile(
              icon: Icons.grid_on_outlined,
              title: 'Map Cache',
              subtitle: 'Manage offline maps',
              trailing: _buildChevron(),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.xl),

        // Device settings section
        _buildSettingsSection(
          'Device & Connectivity',
          [
            _buildSettingsTile(
              icon: Icons.bluetooth_outlined,
              title: 'Bluetooth Devices',
              subtitle: 'Manage paired NMAX dashboards',
              trailing: _buildChevron(),
            ),
            _buildSettingsTile(
              icon: Icons.sync_outlined,
              title: 'Auto Connect',
              subtitle: 'Automatically connect to last device',
              trailing: _buildSwitch(true),
            ),
            _buildSettingsTile(
              icon: Icons.settings_input_antenna_outlined,
              title: 'BLE Settings',
              subtitle: 'Connection timeout, MTU size',
              trailing: _buildChevron(),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.xl),

        // Units and preferences section
        _buildSettingsSection(
          'Preferences',
          [
            _buildSettingsTile(
              icon: Icons.straighten_outlined,
              title: 'Distance Units',
              subtitle: 'Kilometers',
              trailing: _buildChevron(),
            ),
            _buildSettingsTile(
              icon: Icons.language_outlined,
              title: 'Language',
              subtitle: 'English',
              trailing: _buildChevron(),
            ),
            _buildSettingsTile(
              icon: Icons.dark_mode_outlined,
              title: 'Theme',
              subtitle: 'Dark',
              trailing: _buildChevron(),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.xl),

        // Storage and data section
        _buildSettingsSection(
          'Storage & Data',
          [
            _buildSettingsTile(
              icon: Icons.storage_outlined,
              title: 'Storage Usage',
              subtitle: '2.4 GB used',
              trailing: _buildChevron(),
            ),
            _buildSettingsTile(
              icon: Icons.delete_outline,
              title: 'Clear Cache',
              subtitle: 'Free up storage space',
              trailing: _buildChevron(),
            ),
            _buildSettingsTile(
              icon: Icons.backup_outlined,
              title: 'Backup Data',
              subtitle: 'Export settings and history',
              trailing: _buildChevron(),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.xl),

        // About section
        _buildSettingsSection(
          'About',
          [
            _buildSettingsTile(
              icon: Icons.info_outlined,
              title: 'App Version',
              subtitle: '1.0.0',
              trailing: null,
            ),
            _buildSettingsTile(
              icon: Icons.description_outlined,
              title: 'Privacy Policy',
              subtitle: 'View privacy policy',
              trailing: _buildChevron(),
            ),
            _buildSettingsTile(
              icon: Icons.gavel_outlined,
              title: 'Terms of Service',
              subtitle: 'View terms and conditions',
              trailing: _buildChevron(),
            ),
            _buildSettingsTile(
              icon: Icons.bug_report_outlined,
              title: 'Report a Problem',
              subtitle: 'Help us improve the app',
              trailing: _buildChevron(),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }

  /// Build settings section with header
  Widget _buildSettingsSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Padding(
          padding: const EdgeInsets.only(
            left: AppSpacing.sm,
            bottom: AppSpacing.sm,
          ),
          child: Text(
            title,
            style: AppTypography.labelMedium.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        // Section content
        Container(
          decoration: BoxDecoration(
            color: AppColors.glassSurface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: AppElevation.innerGlowBorder(),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  /// Build individual settings tile
  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
  }) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.outlineVariant,
            width: 0.5,
          ),
        ),
      ),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Icon(
            icon,
            color: AppColors.primary,
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.onSurface,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: AppTypography.labelSmall.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
        trailing: trailing ??
            Icon(
              Icons.chevron_right,
              color: AppColors.onSurfaceVariant,
              size: 20,
            ),
        onTap: () {
          // Handle settings tap
        },
      ),
    );
  }

  /// Build switch widget
  Widget _buildSwitch(bool value) {
    return Switch(
      value: value,
      onChanged: (newValue) {
        // Handle switch change
      },
      activeColor: AppColors.primary,
    );
  }

  /// Build chevron icon
  Widget _buildChevron() {
    return Icon(
      Icons.chevron_right,
      color: AppColors.onSurfaceVariant,
      size: 20,
    );
  }
}
