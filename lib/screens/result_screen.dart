import 'package:flutter/cupertino.dart';
import '../models/bonsai_project_model.dart';
import 'production_screen.dart';

class ResultScreen extends StatelessWidget {
  final BonsaiProject project;

  const ResultScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF4F1EA),
      child: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20.0),
              child: Text(
                'Your Digital Bonsai',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2C2C2E)),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6E1D8),
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF8FAE87).withOpacity(0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Final composition mock
                      const Icon(CupertinoIcons.tree, size: 180, color: Color(0xFF6F8F72)),
                      Positioned(
                        bottom: 40,
                        child: Container(
                          width: 140,
                          height: 45,
                          decoration: BoxDecoration(
                            color: const Color(0xFF8B6E54),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      if (project.landscapeElement != 'None')
                        Positioned(
                          bottom: 30,
                          right: 40,
                          child: Icon(
                            project.landscapeElement == 'Small Lantern' ? CupertinoIcons.lightbulb : CupertinoIcons.circle_grid_hex,
                            size: 30,
                            color: const Color(0xFF2C2C2E),
                          ),
                        ),
                      Positioned(
                        top: 20,
                        right: 20,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xCCFFFFFF),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            project.style,
                            style: const TextStyle(color: Color(0xFF6F8F72), fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xCCFFFFFF),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    _buildMetricRow('Harmony Score', project.harmonyScore),
                    _buildMetricRow('Natural Balance', project.naturalBalance),
                    _buildMetricRow('Zen Beauty', 1 - project.landscapeDensity * 0.5), // Mock calc
                    _buildMetricRow('Composition Level', project.artisticComplexity),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0).copyWith(bottom: 24.0),
              child: Column(
                children: [
                  CupertinoButton(
                    color: const Color(0xFF6F8F72),
                    borderRadius: BorderRadius.circular(24),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: const Center(child: Text('Save Design', style: TextStyle(color: CupertinoColors.white, fontWeight: FontWeight.bold))),
                    onPressed: () {
                      // Already saved in production_screen, just return to home
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: CupertinoButton(
                          color: const Color(0xFFE6E1D8),
                          borderRadius: BorderRadius.circular(20),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: const Text('Create Another', style: TextStyle(color: Color(0xFF2C2C2E))),
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                              CupertinoPageRoute(builder: (context) => const ProductionScreen()),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: CupertinoButton(
                          color: const Color(0xFFE6E1D8),
                          borderRadius: BorderRadius.circular(20),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: const Text('Back to Home', style: TextStyle(color: Color(0xFF2C2C2E))),
                          onPressed: () {
                            Navigator.of(context).popUntil((route) => route.isFirst);
                          },
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricRow(String label, double value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF2C2C2E), fontSize: 14, fontWeight: FontWeight.w500)),
          Row(
            children: List.generate(5, (index) {
              return Padding(
                padding: const EdgeInsets.only(left: 4.0),
                child: Icon(
                  index < (value * 5).round() ? CupertinoIcons.star_fill : CupertinoIcons.star,
                  size: 14,
                  color: const Color(0xFF8FAE87),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
