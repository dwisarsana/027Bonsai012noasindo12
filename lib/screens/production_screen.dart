import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../models/bonsai_project_model.dart';
import '../mock/mock_data.dart';
import '../services/shared_preferences_service.dart';
import 'result_screen.dart';

class ProductionScreen extends StatefulWidget {
  const ProductionScreen({super.key});

  @override
  State<ProductionScreen> createState() => _ProductionScreenState();
}

class _ProductionScreenState extends State<ProductionScreen> {
  int _currentStep = 0; // 0: Upload, 1: Styling, 2: Preview, 3: Animating
  bool _isUploaded = false;

  // Customization state
  String _selectedStyle = MockData.styles[0];
  String _selectedPot = MockData.potStyles[0];
  String _selectedRockLayout = MockData.rockLayouts[0];
  String _selectedLandscapeElement = MockData.landscapeElements[0];
  double _mossDensity = 0.5;
  double _naturalBalance = 0.8;
  double _landscapeDensity = 0.5;
  double _artisticComplexity = 0.7;

  // Scores
  double get _harmonyScore => (_naturalBalance + _artisticComplexity + (1 - _landscapeDensity * 0.5)) / 2.5;

  void _nextStep() {
    if (_currentStep == 0 && !_isUploaded) return;
    if (_currentStep < 2) {
      setState(() {
        _currentStep++;
      });
    } else if (_currentStep == 2) {
      _generateBonsai();
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    }
  }

  void _generateBonsai() async {
    setState(() {
      _currentStep = 3; // Animating
    });

    // Simulate cinematic generation
    await Future.delayed(const Duration(seconds: 4));

    if (!mounted) return;

    final newProject = BonsaiProject(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: 'My Bonsai',
      style: _selectedStyle,
      potStyle: _selectedPot,
      rockLayout: _selectedRockLayout,
      mossDensity: _mossDensity,
      landscapeElement: _selectedLandscapeElement,
      naturalBalance: _naturalBalance,
      landscapeDensity: _landscapeDensity,
      artisticComplexity: _artisticComplexity,
      harmonyScore: _harmonyScore,
      createdAt: DateTime.now(),
    );

    // Save project
    final service = Provider.of<SharedPreferencesService>(context, listen: false);
    await service.saveProject(newProject);

    // Reset state for when we come back
    if (mounted) {
       Navigator.of(context).pushReplacement(
        CupertinoPageRoute(
          builder: (context) => ResultScreen(project: newProject),
        )
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_currentStep == 3) {
      return _buildAnimationScreen();
    }

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(
          _currentStep == 0 ? 'Upload' : (_currentStep == 1 ? 'Styling' : 'Preview'),
          style: const TextStyle(color: Color(0xFF2C2C2E)),
        ),
        backgroundColor: const Color(0xCCF4F1EA),
        border: null,
      ),
      backgroundColor: const Color(0xFFF4F1EA),
      child: SafeArea(
        child: Column(
          children: [
            _buildStepIndicator(),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                switchInCurve: Curves.easeOutExpo,
                switchOutCurve: Curves.easeOutExpo,
                child: _buildCurrentStep(),
              ),
            ),
            _buildNavigationButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildStepDot(0, 'Upload'),
          _buildStepLine(0),
          _buildStepDot(1, 'Styling'),
          _buildStepLine(1),
          _buildStepDot(2, 'Preview'),
        ],
      ),
    );
  }

  Widget _buildStepDot(int step, String label) {
    bool isActive = _currentStep >= step;
    return Column(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? const Color(0xFF6F8F72) : const Color(0xFFE6E1D8),
            border: Border.all(
              color: isActive ? const Color(0xFF6F8F72) : const Color(0xFF8FAE87),
              width: 2,
            ),
          ),
          child: isActive
              ? const Icon(CupertinoIcons.checkmark_alt, size: 16, color: CupertinoColors.white)
              : null,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: isActive ? const Color(0xFF2C2C2E) : const Color(0xFF8B6E54),
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine(int step) {
    bool isActive = _currentStep > step;
    return Container(
      width: 40,
      height: 2,
      margin: const EdgeInsets.symmetric(horizontal: 8).copyWith(bottom: 16),
      color: isActive ? const Color(0xFF6F8F72) : const Color(0xFFE6E1D8),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _buildUploadStep();
      case 1:
        return _buildStylingStep();
      case 2:
        return _buildPreviewStep();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildUploadStep() {
    return Padding(
      key: const ValueKey('step0'),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Upload your plant or tree photo.',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2C2C2E)),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          GestureDetector(
            onTap: () {
              setState(() {
                _isUploaded = true;
              });
            },
            child: Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                color: _isUploaded ? const Color(0xFFE6E1D8) : const Color(0xCCFFFFFF),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(
                  color: _isUploaded ? const Color(0xFF6F8F72) : const Color(0xFF8FAE87),
                  width: _isUploaded ? 2 : 1,
                ),
              ),
              child: _isUploaded
                  ? Stack(
                      alignment: Alignment.center,
                      children: [
                        Icon(CupertinoIcons.tree, size: 120, color: const Color(0xFF6F8F72).withOpacity(0.5)),
                        Positioned(
                          bottom: 20,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2C2C2E).withOpacity(0.7),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text('Image Uploaded', style: TextStyle(color: CupertinoColors.white)),
                          ),
                        ),
                      ],
                    )
                  : const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(CupertinoIcons.photo_on_rectangle, size: 64, color: Color(0xFF8FAE87)),
                        SizedBox(height: 16),
                        Text('Tap to upload', style: TextStyle(fontSize: 16, color: Color(0xFF8B6E54))),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 40),
          const Text(
            'Recommended:\n• Single plant focus\n• Natural lighting\n• Simple background',
            style: TextStyle(fontSize: 14, color: Color(0xFF8B6E54), height: 1.5),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildStylingStep() {
    return ListView(
      key: const ValueKey('step1'),
      padding: const EdgeInsets.all(24.0),
      children: [
        _buildPickerSection('Bonsai Style', _selectedStyle, MockData.styles, (val) => setState(() => _selectedStyle = val)),
        _buildPickerSection('Bonsai Pot', _selectedPot, MockData.potStyles, (val) => setState(() => _selectedPot = val)),
        _buildPickerSection('Rock Layout', _selectedRockLayout, MockData.rockLayouts, (val) => setState(() => _selectedRockLayout = val)),
        _buildPickerSection('Landscape Elements', _selectedLandscapeElement, MockData.landscapeElements, (val) => setState(() => _selectedLandscapeElement = val)),

        const SizedBox(height: 24),
        const Text('Moss Decoration', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF2C2C2E))),
        const SizedBox(height: 8),
        CupertinoSlider(
          value: _mossDensity,
          activeColor: const Color(0xFF8FAE87),
          onChanged: (val) => setState(() => _mossDensity = val),
        ),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text('Light', style: TextStyle(fontSize: 12)), Text('Dense', style: TextStyle(fontSize: 12))]),

        const SizedBox(height: 24),
        const Text('Zen Harmony Controls', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2C2C2E))),
        const SizedBox(height: 16),

        const Text('Natural Balance', style: TextStyle(fontSize: 14)),
        CupertinoSlider(value: _naturalBalance, activeColor: const Color(0xFF6F8F72), onChanged: (val) => setState(() => _naturalBalance = val)),

        const SizedBox(height: 8),
        const Text('Landscape Density', style: TextStyle(fontSize: 14)),
        CupertinoSlider(value: _landscapeDensity, activeColor: const Color(0xFF6F8F72), onChanged: (val) => setState(() => _landscapeDensity = val)),

        const SizedBox(height: 8),
        const Text('Artistic Complexity', style: TextStyle(fontSize: 14)),
        CupertinoSlider(value: _artisticComplexity, activeColor: const Color(0xFF6F8F72), onChanged: (val) => setState(() => _artisticComplexity = val)),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildPickerSection(String title, String currentValue, List<String> options, ValueChanged<String> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF2C2C2E))),
          const SizedBox(height: 8),
          GestureDetector(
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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFE6E1D8),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(currentValue, style: const TextStyle(color: Color(0xFF2C2C2E), fontSize: 14)),
                  const Icon(CupertinoIcons.chevron_down, color: Color(0xFF8B6E54)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewStep() {
    return Padding(
      key: const ValueKey('step2'),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFE6E1D8),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: const Color(0xFF6F8F72), width: 1),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Mock preview visualization
                  Icon(CupertinoIcons.tree, size: 150, color: const Color(0xFF6F8F72).withOpacity(0.8)),
                  Positioned(
                    bottom: 40,
                    child: Container(
                      width: 120,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF8B6E54),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xCCFFFFFF),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        'Harmony: ${(_harmonyScore * 100).toInt()}%',
                        style: const TextStyle(color: Color(0xFF6F8F72), fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Swipe to reveal comparison', style: TextStyle(color: Color(0xFF8B6E54), fontSize: 14)),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xCCFFFFFF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                _buildMetricRow('Harmony Score', _harmonyScore),
                _buildMetricRow('Natural Balance', _naturalBalance),
                _buildMetricRow('Artistic Composition', _artisticComplexity),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildMetricRow(String label, double value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF2C2C2E), fontSize: 14)),
          Row(
            children: List.generate(5, (index) {
              return Icon(
                index < (value * 5).round() ? CupertinoIcons.circle_fill : CupertinoIcons.circle,
                size: 12,
                color: const Color(0xFF8FAE87),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      color: const Color(0xFFF4F1EA),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: _currentStep > 0 ? _prevStep : null,
            child: Text(
              _currentStep == 2 ? 'Edit Styling' : 'Back',
              style: TextStyle(
                color: _currentStep > 0 ? const Color(0xFF8B6E54) : const Color(0xFF8B6E54).withOpacity(0.5),
              ),
            ),
          ),
          CupertinoButton(
            color: _isUploaded || _currentStep > 0 ? const Color(0xFF6F8F72) : const Color(0xFF6F8F72).withOpacity(0.5),
            borderRadius: BorderRadius.circular(20),
            onPressed: (_isUploaded || _currentStep > 0) ? _nextStep : null,
            child: Text(_currentStep == 2 ? 'Generate Bonsai' : 'Next', style: const TextStyle(color: CupertinoColors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimationScreen() {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF4F1EA),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CupertinoActivityIndicator(radius: 20, color: Color(0xFF6F8F72)),
            const SizedBox(height: 32),
            const Text(
              'Cultivating your bonsai...',
              style: TextStyle(
                fontSize: 20,
                color: Color(0xFF2C2C2E),
                fontWeight: FontWeight.w300,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
