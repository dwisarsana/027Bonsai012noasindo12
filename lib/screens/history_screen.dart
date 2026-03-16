import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../models/bonsai_project_model.dart';
import '../services/shared_preferences_service.dart';
import 'history_detail_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<BonsaiProject> _projects = [];
  bool _isLoading = true;
  int _filterIndex = 0; // 0: Most Recent, 1: Highest Score

  @override
  void initState() {
    super.initState();
    _loadProjects();
  }

  Future<void> _loadProjects() async {
    final service = Provider.of<SharedPreferencesService>(context, listen: false);
    final projects = await service.getProjects();
    setState(() {
      _projects = projects;
      _applyFilter();
      _isLoading = false;
    });
  }

  void _applyFilter() {
    if (_filterIndex == 0) {
      _projects.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } else {
      _projects.sort((a, b) => b.harmonyScore.compareTo(a.harmonyScore));
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF4F1EA),
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Garden History', style: TextStyle(color: Color(0xFF2C2C2E))),
        backgroundColor: Color(0xCCF4F1EA),
        border: null,
      ),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
              child: Container(
                width: double.infinity,
                child: CupertinoSlidingSegmentedControl<int>(
                  backgroundColor: const Color(0xFFE6E1D8),
                  thumbColor: const Color(0xFFFFFFFF),
                  groupValue: _filterIndex,
                  children: const {
                    0: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Text('Most Recent')),
                    1: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Text('Highest Score')),
                  },
                  onValueChanged: (val) {
                    if (val != null) {
                      setState(() {
                        _filterIndex = val;
                        _applyFilter();
                      });
                    }
                  },
                ),
              ),
            ),
            Expanded(
              child: _isLoading
                  ? const Center(child: CupertinoActivityIndicator())
                  : _projects.isEmpty
                      ? const Center(
                          child: Text(
                            'No bonsai projects yet.\nStart designing!',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Color(0xFF8B6E54), fontSize: 16),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(24.0).copyWith(top: 12),
                          itemCount: _projects.length,
                          itemBuilder: (context, index) {
                            final project = _projects[index];
                            return _buildHistoryCard(project);
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryCard(BonsaiProject project) {
    return GestureDetector(
      onTap: () async {
        await Navigator.of(context).push(
          CupertinoPageRoute(
            builder: (context) => HistoryDetailScreen(project: project),
          )
        );
        _loadProjects(); // Reload if deleted
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xCCFFFFFF),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFE6E1D8), width: 1),
        ),
        child: Row(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFFE6E1D8),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(CupertinoIcons.tree, size: 40, color: Color(0xFF6F8F72)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.style,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF2C2C2E)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${project.createdAt.month}/${project.createdAt.day}/${project.createdAt.year}',
                    style: const TextStyle(fontSize: 12, color: Color(0xFF8B6E54)),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(CupertinoIcons.sparkles, size: 14, color: Color(0xFF6F8F72)),
                      const SizedBox(width: 4),
                      Text(
                        'Score: ${(project.harmonyScore * 100).toInt()}',
                        style: const TextStyle(fontSize: 12, color: Color(0xFF6F8F72), fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(CupertinoIcons.chevron_right, color: Color(0xFF8B6E54)),
          ],
        ),
      ),
    );
  }
}
