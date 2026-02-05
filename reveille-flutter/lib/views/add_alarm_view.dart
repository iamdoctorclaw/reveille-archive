import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/alarm_service.dart';
import '../models/alarm.dart';

class AddAlarmView extends StatefulWidget {
  final Alarm? alarm;

  const AddAlarmView({super.key, this.alarm});

  @override
  State<AddAlarmView> createState() => _AddAlarmViewState();
}

class _AddAlarmViewState extends State<AddAlarmView> {
  late TimeOfDay _selectedTime;
  late TextEditingController _labelController;
  late Set<int> _selectedDays;
  late ChallengeType _challengeType;

  bool get isEditing => widget.alarm != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      _selectedTime = TimeOfDay(hour: widget.alarm!.hour, minute: widget.alarm!.minute);
      _labelController = TextEditingController(text: widget.alarm!.label);
      _selectedDays = widget.alarm!.repeatDays.toSet();
      _challengeType = widget.alarm!.challengeType;
    } else {
      _selectedTime = TimeOfDay.now();
      _labelController = TextEditingController(text: 'Alarm');
      _selectedDays = {};
      _challengeType = ChallengeType.math;
    }
  }

  @override
  void dispose() {
    _labelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Alarm' : 'New Alarm'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: _saveAlarm,
            child: const Text(
              'Save',
              style: TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Time Picker
            _buildTimePicker(),
            const SizedBox(height: 32),

            // Label
            _buildLabel(),
            const SizedBox(height: 24),

            // Repeat Days
            _buildRepeatDays(),
            const SizedBox(height: 24),

            // Challenge Type
            _buildChallengeSelector(),
          ],
        ),
      ),
    );
  }

  Widget _buildTimePicker() {
    return GestureDetector(
      onTap: _selectTime,
      child: Center(
        child: Text(
          _selectedTime.format(context),
          style: const TextStyle(
            fontSize: 64,
            fontWeight: FontWeight.w200,
          ),
        ),
      ),
    );
  }

  Widget _buildLabel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'LABEL',
          style: TextStyle(
            fontSize: 12,
            letterSpacing: 1,
            color: Colors.grey[500],
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _labelController,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey[900],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRepeatDays() {
    const days = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'REPEAT',
          style: TextStyle(
            fontSize: 12,
            letterSpacing: 1,
            color: Colors.grey[500],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(7, (index) {
            final isSelected = _selectedDays.contains(index);
            return GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _selectedDays.remove(index);
                  } else {
                    _selectedDays.add(index);
                  }
                });
              },
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? Colors.orange : Colors.grey[800],
                ),
                child: Center(
                  child: Text(
                    days[index],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.black : Colors.white,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildChallengeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'WAKE-UP CHALLENGE',
          style: TextStyle(
            fontSize: 12,
            letterSpacing: 1,
            color: Colors.grey[500],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: ChallengeType.values.map((type) {
              final isSelected = _challengeType == type;
              return InkWell(
                onTap: () => setState(() => _challengeType = type),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.orange.withOpacity(0.1) : null,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _getChallengeIcon(type),
                        color: Colors.orange,
                        size: 24,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              type.displayName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              type.description,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[500],
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check_circle,
                          color: Colors.orange,
                        ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Future<void> _selectTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Colors.orange,
              surface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (time != null) {
      setState(() => _selectedTime = time);
    }
  }

  void _saveAlarm() async {
    final alarmService = context.read<AlarmService>();

    if (isEditing) {
      final updated = widget.alarm!.copyWith(
        hour: _selectedTime.hour,
        minute: _selectedTime.minute,
        label: _labelController.text,
        repeatDays: _selectedDays.toList()..sort(),
        challengeType: _challengeType,
      );
      // Copy ID and other fields
      widget.alarm!.hour = updated.hour;
      widget.alarm!.minute = updated.minute;
      widget.alarm!.label = updated.label;
      widget.alarm!.repeatDays = updated.repeatDays;
      widget.alarm!.challengeType = updated.challengeType;
      await alarmService.updateAlarm(widget.alarm!);
    } else {
      await alarmService.createAlarm(
        hour: _selectedTime.hour,
        minute: _selectedTime.minute,
        label: _labelController.text,
        repeatDays: _selectedDays.toList()..sort(),
        challengeType: _challengeType,
      );
    }

    if (mounted) Navigator.pop(context);
  }

  IconData _getChallengeIcon(ChallengeType type) {
    switch (type) {
      case ChallengeType.none:
        return Icons.touch_app;
      case ChallengeType.math:
        return Icons.functions;
      case ChallengeType.shake:
        return Icons.vibration;
      case ChallengeType.memory:
        return Icons.psychology;
      case ChallengeType.walk:
        return Icons.directions_walk;
    }
  }
}
