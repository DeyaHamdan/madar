import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/design_system/theme/colors.dart';
import '../../../core/design_system/widgets/dashed_border_painter.dart';
import '../providers/mission_wizard_provider.dart';

class Step4DetailsScreen extends ConsumerStatefulWidget {
  const Step4DetailsScreen({super.key});

  @override
  ConsumerState<Step4DetailsScreen> createState() => _Step4DetailsScreenState();
}

class _Step4DetailsScreenState extends ConsumerState<Step4DetailsScreen> {
  final _purposeCtrl = TextEditingController();
  String _altitude = '50 - 100 meters';
  String? _attachmentName;
  int _chars = 0;

  final _altitudes = const [
    '10 - 50 meters',
    '50 - 100 meters',
    '100 - 150 meters',
    '200+ meters',
  ];

  final _reqs = const [
    'Thermal imaging',
    'High altitude',
    'Night operation',
    'Heavy payload',
  ];

  late List<bool> _checked;

  @override
  void initState() {
    super.initState();
    final r = ref.read(missionWizardProvider);
    
    // Attempt to map existing altitude to dropdown, fallback to default.
    if (r.estimatedAltitude != null) {
      if (r.estimatedAltitude! <= 50) {
        _altitude = '10 - 50 meters';
      } else if (r.estimatedAltitude! <= 100) {
        _altitude = '50 - 100 meters';
      } else if (r.estimatedAltitude! <= 150) {
        _altitude = '100 - 150 meters';
      } else {
        _altitude = '200+ meters';
      }
    }

    if (r.missionPurpose != null) {
      _purposeCtrl.text = r.missionPurpose!;
      _chars = _purposeCtrl.text.length;
    }

    _attachmentName = r.attachmentName;

    _checked = List.generate(
      _reqs.length,
      (i) => r.specialRequirements.contains(_reqs[i]),
    );
  }

  @override
  void dispose() {
    _purposeCtrl.dispose();
    super.dispose();
  }

  List<String> get _selectedReqs => [
        for (int i = 0; i < _reqs.length; i++)
          if (_checked[i]) _reqs[i]
      ];

  @override
  Widget build(BuildContext context) {
    final canContinue = _purposeCtrl.text.trim().isNotEmpty;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            children: [
              const Text(
                'Provide mission details',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: MadarColors.navy,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Tell us more about your mission requirements.',
                style: TextStyle(
                  fontSize: 14,
                  color: MadarColors.navy.withValues(alpha: 0.55),
                ),
              ),
              const SizedBox(height: 24),
              _altitudeCard(),
              const SizedBox(height: 16),
              _purposeCard(),
              const SizedBox(height: 16),
              _requirementsCard(),
              const SizedBox(height: 16),
              _attachmentsCard(),
              const SizedBox(height: 16),
            ],
          ),
        ),

        // Bottom continue button
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
          child: SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: canContinue
                  ? () {
                      // Map dropdown value back to rough double for state
                      double roughAlt = 100;
                      if (_altitude.startsWith('10')) roughAlt = 50;
                      if (_altitude.startsWith('100')) roughAlt = 150;
                      if (_altitude.startsWith('200')) roughAlt = 200;

                      ref.read(missionWizardProvider.notifier).updateDetails(
                            estimatedAltitude: roughAlt,
                            missionPurpose: _purposeCtrl.text,
                            specialRequirements: _selectedReqs,
                            attachmentName: _attachmentName,
                          );
                      ref.read(wizardStepProvider.notifier).setStep(4);
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: MadarColors.teal,
                disabledBackgroundColor: MadarColors.teal.withValues(alpha: 0.5),
                foregroundColor: Colors.white,
                disabledForegroundColor: Colors.white.withValues(alpha: 0.7),
                shape: const StadiumBorder(),
                elevation: 0,
              ),
              child: const Text(
                'Continue',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _altitudeCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDeco(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            'assets/images/request/Aerial_Photography_icon.png',
            width: 50,
            height: 50,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Estimated Flight Altitude',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: MadarColors.navy,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: MadarColors.border),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 6,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _altitude,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: MadarColors.teal,
                              ),
                            ),
                            const Icon(Icons.keyboard_arrow_up_rounded,
                                color: MadarColors.teal, size: 20),
                          ],
                        ),
                      ),
                      const Divider(height: 1, color: MadarColors.border),
                      const SizedBox(height: 8),
                      ..._altitudes.map(
                          (a) => _altitudeOption(a, isSelected: a == _altitude)),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _altitudeOption(String text, {bool isSelected = false}) {
    return GestureDetector(
      onTap: () => setState(() => _altitude = text),
      child: Container(
        color: Colors.transparent, // Expand tap area
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected
                    ? MadarColors.teal
                    : MadarColors.navy.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _purposeCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDeco(),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Mission Purpose',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: MadarColors.navy,
                ),
              ),
              Text(
                '$_chars / 300',
                style: TextStyle(
                  fontSize: 13,
                  color: MadarColors.navy.withValues(alpha: 0.4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: MadarColors.border),
            ),
            child: TextField(
              controller: _purposeCtrl,
              maxLines: 3,
              maxLength: 300,
              onChanged: (v) => setState(() => _chars = v.length),
              style: const TextStyle(fontSize: 14, color: MadarColors.navy),
              decoration: InputDecoration(
                hintText: 'Describe the purpose of this mission...',
                hintStyle: TextStyle(
                  fontSize: 14,
                  color: MadarColors.navy.withValues(alpha: 0.35),
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(14),
                counterText: '',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _requirementsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDeco(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Special Requirements',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: MadarColors.navy,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '(optional)',
                style: TextStyle(
                  fontSize: 14,
                  color: MadarColors.navy.withValues(alpha: 0.45),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [_checkbox(0), _checkbox(2)],
                ),
              ),
              Expanded(
                child: Column(
                  children: [_checkbox(1), _checkbox(3)],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _checkbox(int i) {
    return GestureDetector(
      onTap: () => setState(() => _checked[i] = !_checked[i]),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: _checked[i] ? MadarColors.teal : Colors.white,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: _checked[i] ? MadarColors.teal : MadarColors.border,
                  width: 1.5,
                ),
              ),
              child: _checked[i]
                  ? const Icon(Icons.check, size: 14, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _reqs[i],
                style: TextStyle(
                  fontSize: 13,
                  color: _checked[i]
                      ? MadarColors.navy
                      : MadarColors.navy.withValues(alpha: 0.6),
                  fontWeight: _checked[i] ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _attachmentsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDeco(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Attachments',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: MadarColors.navy,
            ),
          ),
          const SizedBox(height: 16),
          CustomPaint(
            painter: const DashedBorderPainter(
                color: MadarColors.border, radius: 12),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.lightBlue.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.cloud_upload_outlined,
                      color: Colors.lightBlue,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Upload files (Image, PDF, etc.)',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: MadarColors.navy,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '10MB max file size',
                          style: TextStyle(
                            fontSize: 11,
                            color: MadarColors.navy.withValues(alpha: 0.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _attachmentName = 'Project_Blueprint.pdf';
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Attached Project_Blueprint.pdf')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MadarColors.teal,
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 0),
                      minimumSize: const Size(0, 36),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Browse',
                      style:
                          TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration _cardDeco() => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      );
}
