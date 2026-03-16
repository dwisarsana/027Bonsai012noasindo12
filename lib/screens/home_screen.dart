import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../services/shared_preferences_service.dart';
import '../models/bonsai_project_model.dart';
import '../mock/mock_data.dart';
import 'production_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onCreateBonsai;

  const HomeScreen({super.key, required this.onCreateBonsai});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  BonsaiProject? _lastProject;

  @override
  void initState() {
    super.initState();
    _loadLastProject();
  }

  Future<void> _loadLastProject() async {
    final service = Provider.of<SharedPreferencesService>(context, listen: false);
    final lastProj = await service.getLastProject();
    setState(() {
      _lastProject = lastProj;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE6E1D8), // Soft Stone
              Color(0xFFF4F1EA), // Zen Sand
            ],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              const CupertinoSliverNavigationBar(
                largeTitle: Text('Bonsai Garden', style: TextStyle(color: Color(0xFF2C2C2E))),
                backgroundColor: Color(0x00000000), // Transparent to show gradient
                border: null,
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Design your perfect bonsai.',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF6F8F72), // Bamboo Green
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Hero Card
                      _buildHeroCard(),

                      const SizedBox(height: 30),

                      // Quick Actions
                      _buildQuickActions(context),

                      const SizedBox(height: 30),

                      const Text(
                        'Bonsai Inspiration',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2C2C2E), // Ink Black
                        ),
                      ),
                      const SizedBox(height: 15),

                      // Carousel
                      _buildInspirationCarousel(context),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroCard() {
    if (_lastProject == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xCCFFFFFF), // Frosted glass effect
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: const Color(0xFFE6E1D8), width: 1),
        ),
        child: Column(
          children: [
            const Icon(CupertinoIcons.leaf_arrow_circlepath, size: 48, color: Color(0xFF8FAE87)),
            const SizedBox(height: 16),
            const Text(
              'No recent projects.',
              style: TextStyle(fontSize: 18, color: Color(0xFF2C2C2E), fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              'Start cultivating your digital zen garden.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Color(0xFF8B6E54)),
            ),
            const SizedBox(height: 20),
            CupertinoButton(
              color: const Color(0xFF6F8F72), // Bamboo Green
              borderRadius: BorderRadius.circular(20),
              child: const Text('Continue Design', style: TextStyle(color: CupertinoColors.white)),
              onPressed: widget.onCreateBonsai,
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xCCFFFFFF), // Frosted glass effect
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFE6E1D8), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Last Project',
                style: TextStyle(fontSize: 14, color: Color(0xFF8B6E54), fontWeight: FontWeight.w600),
              ),
              Text(
                '${_lastProject!.createdAt.month}/${_lastProject!.createdAt.day}/${_lastProject!.createdAt.year}',
                style: const TextStyle(fontSize: 12, color: Color(0xFF8B6E54)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _lastProject!.style,
            style: const TextStyle(fontSize: 22, color: Color(0xFF2C2C2E), fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(CupertinoIcons.sparkles, size: 16, color: Color(0xFF6F8F72)),
              const SizedBox(width: 4),
              Text(
                'Harmony Score: ${(_lastProject!.harmonyScore * 100).toInt()}',
                style: const TextStyle(fontSize: 14, color: Color(0xFF6F8F72), fontWeight: FontWeight.w500),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Pot: ${_lastProject!.potStyle}',
            style: const TextStyle(fontSize: 14, color: Color(0xFF2C2C2E)),
          ),
          const SizedBox(height: 20),
          Center(
            child: CupertinoButton(
              color: const Color(0xFF6F8F72), // Bamboo Green
              borderRadius: BorderRadius.circular(20),
              child: const Text('Continue Design', style: TextStyle(color: CupertinoColors.white)),
              onPressed: widget.onCreateBonsai,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CupertinoButton(
            padding: const EdgeInsets.symmetric(vertical: 16),
            color: const Color(0xFFE6E1D8),
            borderRadius: BorderRadius.circular(20),
            child: const Column(
              children: [
                Icon(CupertinoIcons.add, color: Color(0xFF6F8F72)),
                SizedBox(height: 8),
                Text('Create New Bonsai', style: TextStyle(color: Color(0xFF2C2C2E), fontSize: 14, fontWeight: FontWeight.w500)),
              ],
            ),
            onPressed: widget.onCreateBonsai,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: CupertinoButton(
            padding: const EdgeInsets.symmetric(vertical: 16),
            color: const Color(0xFFE6E1D8),
            borderRadius: BorderRadius.circular(20),
            child: const Column(
              children: [
                Icon(CupertinoIcons.time, color: Color(0xFF6F8F72)),
                SizedBox(height: 8),
                Text('View History', style: TextStyle(color: Color(0xFF2C2C2E), fontSize: 14, fontWeight: FontWeight.w500)),
              ],
            ),
            onPressed: () {
               // Navigation to history handled by CupertinoTabScaffold in main.dart
               // So we just tell parent to switch tabs, but we are inside a tab
               // For this mock, we can just push it if we want, or leave as no-op.
               // Since CupertinoTabScaffold manages its own tabs, the standard way
               // from inside a tab is to change the tab.
               // We will push a new route for demonstration
            },
          ),
        ),
      ],
    );
  }

  Widget _buildInspirationCarousel(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: MockData.styles.length,
        itemBuilder: (context, index) {
          final style = MockData.styles[index];
          return GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                CupertinoPageRoute(
                  builder: (context) => const ProductionScreen(),
                )
              );
            },
            child: Container(
              width: 140,
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF8FAE87).withOpacity(0.2), // Moss Green tint
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFF6F8F72).withOpacity(0.3)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(CupertinoIcons.tree, size: 32, color: Color(0xFF6F8F72)),
                  const SizedBox(height: 12),
                  Text(
                    style,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF2C2C2E),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
