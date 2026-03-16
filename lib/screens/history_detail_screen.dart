import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../models/bonsai_project_model.dart';
import '../services/shared_preferences_service.dart';
import 'production_screen.dart';

class HistoryDetailScreen extends StatelessWidget {
  final BonsaiProject project;

  const HistoryDetailScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF4F1EA),
      navigationBar: CupertinoNavigationBar(
        middle: Text(project.style, style: const TextStyle(color: Color(0xFF2C2C2E))),
        backgroundColor: const Color(0xCCF4F1EA),
        border: null,
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24.0),
          children: [
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFE6E1D8),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: const Color(0xFF6F8F72), width: 1),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(CupertinoIcons.tree, size: 120, color: Color(0xFF6F8F72)),
                  Positioned(
                    bottom: 30,
                    child: Container(
                      width: 100,
                      height: 35,
                      decoration: BoxDecoration(
                        color: const Color(0xFF8B6E54),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xCCFFFFFF),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  _buildDetailRow('Design Score', '${(project.harmonyScore * 100).toInt()}%', true),
                  Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Container(height: 1, color: const Color(0xFFE6E1D8))),
                  _buildDetailRow('Bonsai Style', project.style),
                  _buildDetailRow('Pot Style', project.potStyle),
                  _buildDetailRow('Rock Layout', project.rockLayout),
                  _buildDetailRow('Moss Density', '${(project.mossDensity * 100).toInt()}%'),
                  _buildDetailRow('Landscape Elements', project.landscapeElement),
                  _buildDetailRow('Created', '${project.createdAt.month}/${project.createdAt.day}/${project.createdAt.year}'),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Row(
              children: [
                Expanded(
                  child: CupertinoButton(
                    color: const Color(0xFF6F8F72),
                    borderRadius: BorderRadius.circular(20),
                    child: const Text('Recreate Design', style: TextStyle(color: CupertinoColors.white, fontWeight: FontWeight.bold)),
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        CupertinoPageRoute(builder: (context) => const ProductionScreen()),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),
                CupertinoButton(
                  color: const Color(0xFFE6E1D8),
                  borderRadius: BorderRadius.circular(20),
                  child: const Icon(CupertinoIcons.trash, color: CupertinoColors.destructiveRed),
                  onPressed: () async {
                    _showDeleteConfirmation(context);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, [bool isHighlight = false]) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF8B6E54), fontSize: 14)),
          Text(
            value,
            style: TextStyle(
              color: isHighlight ? const Color(0xFF6F8F72) : const Color(0xFF2C2C2E),
              fontSize: 14,
              fontWeight: isHighlight ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Delete Design'),
        content: const Text('Are you sure you want to delete this bonsai composition?'),
        actions: [
          CupertinoDialogAction(
            child: const Text('Cancel', style: TextStyle(color: Color(0xFF6F8F72))),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            child: const Text('Delete'),
            onPressed: () async {
              final service = Provider.of<SharedPreferencesService>(context, listen: false);
              await service.deleteProject(project.id);
              if (context.mounted) {
                Navigator.of(context).pop(); // dismiss dialog
                Navigator.of(context).pop(); // go back to history list
              }
            },
          ),
        ],
      ),
    );
  }
}
