import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../services/shared_preferences_service.dart';
import '../mock/mock_data.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _appearanceMode = 'Zen Garden';
  String _animationLevel = 'Balanced';
  bool _hapticsEnabled = true;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final service = Provider.of<SharedPreferencesService>(context, listen: false);
    final appearance = await service.getAppearanceMode();
    final animation = await service.getAnimationMode();

    setState(() {
      _appearanceMode = appearance;
      _animationLevel = animation;
      _isLoading = false;
    });
  }

  Future<void> _updateAppearance(String value) async {
    setState(() => _appearanceMode = value);
    final service = Provider.of<SharedPreferencesService>(context, listen: false);
    await service.setAppearanceMode(value);
  }

  Future<void> _updateAnimation(String value) async {
    setState(() => _animationLevel = value);
    final service = Provider.of<SharedPreferencesService>(context, listen: false);
    await service.setAnimationMode(value);
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF4F1EA),
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Settings', style: TextStyle(color: Color(0xFF2C2C2E))),
        backgroundColor: Color(0xCCF4F1EA),
        border: null,
      ),
      child: SafeArea(
        child: _isLoading
            ? const Center(child: CupertinoActivityIndicator())
            : ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                children: [
                  _buildSectionTitle('Preferences'),
                  const SizedBox(height: 12),
                  _buildSettingsGroup(
                    children: [
                      _buildPickerRow('Appearance Mode', _appearanceMode, MockData.appearanceModes, _updateAppearance),
                      _buildDivider(),
                      _buildPickerRow('Animation Level', _animationLevel, MockData.animationLevels, _updateAnimation),
                      _buildDivider(),
                      _buildToggleRow('Haptic Feedback', _hapticsEnabled, (val) => setState(() => _hapticsEnabled = val)),
                    ],
                  ),

                  const SizedBox(height: 40),

                  _buildSectionTitle('Data Management'),
                  const SizedBox(height: 12),
                  _buildSettingsGroup(
                    children: [
                      _buildActionRow('Reset All Data', CupertinoColors.destructiveRed, () {
                        _showResetConfirmation(context);
                      }),
                    ],
                  ),

                  const SizedBox(height: 40),

                  _buildSectionTitle('About'),
                  const SizedBox(height: 12),
                  _buildSettingsGroup(
                    children: [
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Bonsai AI', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF2C2C2E))),
                            SizedBox(height: 4),
                            Text('Digital Bonsai Garden Designer', style: TextStyle(fontSize: 14, color: Color(0xFF8B6E54))),
                            SizedBox(height: 16),
                            Text('Version 1.0.0', style: TextStyle(fontSize: 14, color: Color(0xFF2C2C2E))),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(fontSize: 13, color: Color(0xFF8B6E54), fontWeight: FontWeight.w600, letterSpacing: 1.2),
      ),
    );
  }

  Widget _buildSettingsGroup({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xCCFFFFFF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE6E1D8), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Container(
        height: 1,
        color: const Color(0xFFE6E1D8),
      ),
    );
  }

  Widget _buildPickerRow(String title, String currentValue, List<String> options, ValueChanged<String> onChanged) {
    return GestureDetector(
      onTap: () {
        showCupertinoModalPopup(
          context: context,
          builder: (BuildContext context) => Container(
            height: 250,
            color: const Color(0xFFF4F1EA),
            child: CupertinoPicker(
              itemExtent: 32.0,
              onSelectedItemChanged: (int index) {
                onChanged(options[index]);
              },
              children: List<Widget>.generate(options.length, (int index) {
                return Center(child: Text(options[index], style: const TextStyle(color: Color(0xFF2C2C2E), fontSize: 16)));
              }),
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        color: const Color(0x00000000), // make transparent area tappable
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontSize: 16, color: Color(0xFF2C2C2E))),
            Row(
              children: [
                Text(currentValue, style: const TextStyle(fontSize: 16, color: Color(0xFF8B6E54))),
                const SizedBox(width: 8),
                const Icon(CupertinoIcons.chevron_right, size: 16, color: Color(0xFF8B6E54)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleRow(String title, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, color: Color(0xFF2C2C2E))),
          CupertinoSwitch(
            value: value,
            activeColor: const Color(0xFF6F8F72),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildActionRow(String title, Color textColor, VoidCallback onPressed) {
    return CupertinoButton(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      alignment: Alignment.centerLeft,
      onPressed: onPressed,
      child: Text(title, style: TextStyle(fontSize: 16, color: textColor)),
    );
  }

  void _showResetConfirmation(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Reset All Data'),
        content: const Text('Are you sure you want to delete all bonsai projects and reset settings? This action cannot be undone.'),
        actions: [
          CupertinoDialogAction(
            child: const Text('Cancel', style: TextStyle(color: Color(0xFF6F8F72))),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            child: const Text('Reset'),
            onPressed: () async {
              final service = Provider.of<SharedPreferencesService>(context, listen: false);
              await service.clearAllData();
              if (context.mounted) {
                Navigator.of(context).pop();
                // Optionally show a success indicator or refresh UI
              }
            },
          ),
        ],
      ),
    );
  }
}
