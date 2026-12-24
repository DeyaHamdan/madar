import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/design_system/theme/colors.dart';
import '../providers/mission_wizard_provider.dart';

class Step3ScheduleScreen extends ConsumerStatefulWidget {
  const Step3ScheduleScreen({super.key});

  @override
  ConsumerState<Step3ScheduleScreen> createState() =>
      _Step3ScheduleScreenState();
}

class _Step3ScheduleScreenState extends ConsumerState<Step3ScheduleScreen> {
  DateTime? _date;
  TimeOfDay? _time;
  String _duration = '1 hour';

  final _durations = const [
    '30 mins',
    '1 hour',
    '2 hours',
    '3 hours',
    'Half day',
    'Full day',
  ];

  @override
  void initState() {
    super.initState();

    final d = ref.read(missionWizardProvider).scheduledDate;
    if (d != null) {
      _date = d;
      _time = TimeOfDay.fromDateTime(d);
    }
  }

  Future<void> _pickDate() async {
    final p = await showDatePicker(
      context: context,
      initialDate: _date ?? DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (c, ch) => Theme(
        data: Theme.of(c).copyWith(
          colorScheme: const ColorScheme.light(
            primary: MadarColors.teal,
            onPrimary: Colors.white,
            onSurface: MadarColors.navy,
          ),
        ),
        child: ch!,
      ),
    );

    if (p != null) {
      setState(() => _date = p);
    }
  }

  Future<void> _pickTime() async {
    final p = await showTimePicker(
      context: context,
      initialTime: _time ?? TimeOfDay.now(),
      builder: (c, ch) => Theme(
        data: Theme.of(c).copyWith(
          colorScheme: const ColorScheme.light(
            primary: MadarColors.teal,
            onPrimary: Colors.white,
            onSurface: MadarColors.navy,
          ),
        ),
        child: ch!,
      ),
    );

    if (p != null) {
      setState(() => _time = p);
    }
  }

  @override
  Widget build(BuildContext context) {
    final canContinue = _date != null && _time != null;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            children: [
              const Text(
                'When is the mission?',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: MadarColors.navy,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Specify the date and duration of mission.',
                style: TextStyle(
                  fontSize: 14,
                  color: MadarColors.navy.withValues(alpha: 0.55),
                ),
              ),
              const SizedBox(height: 24),

              // Date
              _pickerCard(
                icon: 'assets/images/duration/date_icon.png',
                label: 'Date',
                value: _date != null
                    ? '${_date!.day}/${_date!.month}/${_date!.year}'
                    : 'Select date',
                onTap: _pickDate,
              ),

              const SizedBox(height: 12),

              // Time
              _pickerCard(
                icon: 'assets/images/duration/time_icon.png',
                label: 'Time',
                value: _time != null ? _time!.format(context) : 'Select time',
                onTap: _pickTime,
              ),

              const SizedBox(height: 12),

              // Duration
              _durationCard(),
            ],
          ),
        ),

        // Bottom button matching Step 2
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
          child: SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: canContinue
                  ? () {
                      final dt = DateTime(
                        _date!.year,
                        _date!.month,
                        _date!.day,
                        _time!.hour,
                        _time!.minute,
                      );

                      // Date label
                      const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
                      final dateLabel = '${months[_date!.month - 1]} ${_date!.day}, ${_date!.year}';

                      // Time range
                      int minutesToAdd = 60;
                      if (_duration == '30 mins') {
                        minutesToAdd = 30;
                      } else if (_duration == '2 hours') {
                        minutesToAdd = 120;
                      } else if (_duration == '3 hours') {
                        minutesToAdd = 180;
                      } else if (_duration == 'Half day') {
                        minutesToAdd = 240;
                      } else if (_duration == 'Full day') {
                        minutesToAdd = 480;
                      }

                      final startTime = dt;
                      final endTime = startTime.add(Duration(minutes: minutesToAdd));
                      final startFormat = _time!.format(context);
                      final endFormat = TimeOfDay.fromDateTime(endTime).format(context);
                      final timeRange = '$startFormat → $endFormat';

                      ref.read(missionWizardProvider.notifier).updateSchedule(
                            date: dt,
                            selectedDateLabel: dateLabel,
                            selectedTimeRange: timeRange,
                            selectedDuration: _duration,
                          );

                      ref.read(wizardStepProvider.notifier).setStep(3);
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: MadarColors.teal,
                disabledBackgroundColor:
                    MadarColors.teal.withValues(alpha: 0.5),
                foregroundColor: Colors.white,
                disabledForegroundColor: Colors.white.withValues(alpha: 0.7),
                shape: const StadiumBorder(),
                elevation: 0,
              ),
              child: const Text(
                'Continue',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _pickerCard({
    required String icon,
    required String label,
    required String value,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 68,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: _cardDeco(),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: MadarColors.teal.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(6),
              child: Image.asset(icon, fit: BoxFit.contain),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 11,
                      color: MadarColors.navy.withValues(alpha: 0.45),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: MadarColors.navy,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: MadarColors.navy.withValues(alpha: 0.35),
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  Widget _durationCard() {
    return Container(
      height: 68,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: _cardDeco(),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: MadarColors.teal.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(6),
            child: Image.asset(
              'assets/images/duration/duration_icon.png',
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Duration',
                  style: TextStyle(
                    fontSize: 11,
                    color: MadarColors.navy.withValues(alpha: 0.45),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                SizedBox(
                  height: 24,
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _duration,
                      isDense: true,
                      isExpanded: true,
                      icon: const SizedBox.shrink(),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: MadarColors.navy,
                      ),
                      items: _durations
                          .map(
                            (d) => DropdownMenuItem(
                              value: d,
                              child: Text(d),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) {
                          setState(() => _duration = v);
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.keyboard_arrow_down_rounded,
            color: MadarColors.navy.withValues(alpha: 0.35),
            size: 22,
          ),
        ],
      ),
    );
  }

  BoxDecoration _cardDeco() => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: MadarColors.border),
        boxShadow: [
          BoxShadow(
            color: MadarColors.navy.withValues(alpha: 0.03),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      );
}