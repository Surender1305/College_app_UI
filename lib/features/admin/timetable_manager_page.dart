import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';
import '../../core/services/timetable_service.dart';

class TimetableManagerPage extends StatefulWidget {
  const TimetableManagerPage({super.key});

  @override
  State<TimetableManagerPage> createState() => _TimetableManagerPageState();
}

class _TimetableManagerPageState extends State<TimetableManagerPage> {
  final TimetableService _timetableService = TimetableService();
  String _selectedView = 'Grid';
  bool _isLoading = true;
  
  List<dynamic> _courses = [];
  List<dynamic> _subjects = [];
  List<dynamic> _faculty = [];
  List<dynamic> _slots = [];

  dynamic _selectedCourse;
  int _selectedSemester = 1;
  dynamic _formSubject;
  dynamic _formFaculty;
  String _formDay = 'MON';
  int _formSemester = 1;
  final _roomController = TextEditingController();
  final _startTimeController = TextEditingController(text: '09:00:00');
  final _endTimeController = TextEditingController(text: '10:00:00');

  @override
  void initState() {
    super.initState();
    _loadAllData();
  }

  Future<void> _loadAllData() async {
    setState(() => _isLoading = true);
    final courses = await _timetableService.getCourses();
    final subjects = await _timetableService.getSubjects();
    final faculty = await _timetableService.getFaculty();
    
    if (mounted) {
      setState(() {
        _courses = courses;
        _subjects = subjects;
        _faculty = faculty;
        if (_courses.isNotEmpty) {
          _selectedCourse = _courses.first;
        }
      });
      await _loadTimetable();
    }
  }

  Future<void> _loadTimetable() async {
    if (_selectedCourse == null) return;
    final slots = await _timetableService.getTimetable(
      courseId: _selectedCourse['id'],
      semester: _selectedSemester,
    );
    if (mounted) {
      setState(() {
        _slots = slots;
        _isLoading = false;
      });
    }
  }

  Future<void> _handleSaveSlot() async {
    if (_selectedCourse == null || _formSubject == null || _formFaculty == null || _roomController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    final data = {
      'course': _selectedCourse['id'],
      'subject': _formSubject['id'],
      'faculty': _formFaculty['id'],
      'day': _formDay,
      'semester': _formSemester,
      'start_time': _startTimeController.text,
      'end_time': _endTimeController.text,
      'room_number': _roomController.text,
    };

    final result = await _timetableService.saveSlot(data);
    if (mounted) {
      if (result['success']) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Slot Allocated Successfully')));
        _loadTimetable();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result['message'])));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 3,
      role: 'admin',
      title: 'Timetable Manager',
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _isLoading 
                ? const Center(child: Padding(padding: EdgeInsets.all(50), child: CircularProgressIndicator()))
                : Column(
                children: [
                  _buildStatsRow(),
                  const SizedBox(height: 32),
                  _buildControlsRow(),
                  const SizedBox(height: 24),
                  _buildTimetableContent(),
                  const SizedBox(height: 40),
                  _buildConfigurationForm(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFD6E3FF),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text(
              'ADMINISTRATION PORTAL',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w900,
                color: AppColors.primary,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Academic Scheduler',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary,
                  fontSize: 32,
                ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Configure faculty allocations, room assignments, and academic slots with institutional precision.',
            style: TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        _buildMiniStat('Total Slots', '${_slots.length}', Symbols.event_seat, AppColors.primary),
        const SizedBox(width: 12),
        _buildMiniStat('Allocated', '${_slots.length}', Symbols.check_circle, Colors.green),
        const SizedBox(width: 12),
        _buildMiniStat('Conflicts', '0', Symbols.warning, AppColors.error),
      ],
    );
  }

  Widget _buildMiniStat(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 14, color: color),
                const SizedBox(width: 8),
                Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
              ],
            ),
            const SizedBox(height: 8),
            Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: color)),
          ],
        ),
      ),
    );
  }

  Widget _buildControlsRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: AppColors.outlineVariant.withOpacity(0.5)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<dynamic>(
                value: _selectedCourse,
                isExpanded: true,
                items: _courses.map((course) {
                  return DropdownMenuItem(
                    value: course,
                    child: Text('${course['name']} (Dept: ${course['department']['name']})', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  );
                }).toList(),
                onChanged: (val) {
                  setState(() => _selectedCourse = val);
                  _loadTimetable();
                },
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: AppColors.outlineVariant.withOpacity(0.5)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              value: _selectedSemester,
              items: List.generate(_selectedCourse?['duration_years'] != null ? (_selectedCourse['duration_years'] * 2).toInt() : 8, (index) => index + 1)
                  .map((sem) => DropdownMenuItem(value: sem, child: Text('Sem $sem'))).toList(),
              onChanged: (val) {
                setState(() => _selectedSemester = val!);
                _loadTimetable();
              },
            ),
          ),
        ),
        const SizedBox(width: 12),
        _buildIconButton(Symbols.print),
        const SizedBox(width: 8),
        _buildIconButton(Symbols.share),
      ],
    );
  }

  Widget _buildIconButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }

  Widget _buildTimetableContent() {
    List<String> times = ['09:00', '10:00', '11:15', '13:00', '14:00'];
    final dynamicTimes = _slots.map((s) => s['start_time'].toString().substring(0, 5)).toSet().toList();
    for (var t in dynamicTimes) {
      if (!times.contains(t)) times.add(t);
    }
    times.sort();
    
    final days = ['MON', 'TUE', 'WED', 'THU', 'FRI'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDayHeaders(),
          const SizedBox(height: 12),
          ...times.map((time) {
            final isAfterBreak = time == '11:15';
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isAfterBreak) _buildBreakRow('SHORT BREAK (15 MINS)'),
                Row(
                  children: [
                    Container(
                      width: 100,
                      padding: const EdgeInsets.all(16),
                      child: Text(time, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
                    ),
                    ...days.map((day) {
                      final slot = _slots.firstWhere(
                        (s) => s['day'] == day && s['start_time'].toString().startsWith(time),
                        orElse: () => null,
                      );

                      if (slot != null) {
                        final subjectName = slot['subject_details']?['name'] ?? 'Unknown Subject';
                        final room = slot['room_number'] ?? '';
                        final facultyName = slot['faculty_details']?['first_name'] ?? '';
                        
                        return Container(
                          width: 150,
                          height: 100,
                          margin: const EdgeInsets.only(right: 8, bottom: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.primaryFixed),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 4))],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(subjectName, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12, color: AppColors.primary)),
                              const SizedBox(height: 4),
                              Text(facultyName, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: AppColors.secondary)),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(4)),
                                child: Text(room, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
                              ),
                            ],
                          ),
                        );
                      } else {
                        return Container(
                          width: 150,
                          height: 100,
                          margin: const EdgeInsets.only(right: 8, bottom: 8),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                _formDay = day;
                                _formSemester = _selectedSemester;
                                _startTimeController.text = '$time:00';
                                // Auto calculate end time (1 hr later)
                                final hour = int.parse(time.split(':')[0]) + 1;
                                final min = time.split(':')[1];
                                _endTimeController.text = '${hour.toString().padLeft(2, '0')}:$min:00';
                              });
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Form pre-filled for $day at $time')));
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: AppColors.outlineVariant.withOpacity(0.5), style: BorderStyle.solid),
                              ),
                              child: const Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Symbols.add_circle, color: AppColors.outline, size: 24),
                                    SizedBox(height: 8),
                                    Text('Schedule', style: TextStyle(fontSize: 10, color: AppColors.outline, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                    }),
                  ],
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildDayHeaders() {
    final days = ['MON', 'TUE', 'WED', 'THU', 'FRI'];
    return Row(
      children: [
        const SizedBox(width: 100),
        ...days.map((day) => Container(
              width: 150,
              padding: const EdgeInsets.symmetric(vertical: 12),
              margin: const EdgeInsets.only(right: 8),
              decoration: const BoxDecoration(
                color: AppColors.surfaceContainerLow,
                border: Border(bottom: BorderSide(color: AppColors.primary, width: 2)),
              ),
              child: Center(child: Text(day, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary, fontSize: 12))),
            )),
      ],
    );
  }

  Widget _buildBreakRow(String label) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      width: 100 + (150 * 5) + (8 * 4),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.5)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 4, color: AppColors.outline),
        ),
      ),
    );
  }

  Widget _buildConfigurationForm() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Symbols.settings_suggest, color: AppColors.primary, size: 24),
              SizedBox(width: 12),
              Text('Configure Academic Slot', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 32),
          const Text('SUBJECT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
          const SizedBox(height: 8),
          DropdownButtonFormField<dynamic>(
            value: _formSubject,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(4), borderSide: BorderSide(color: AppColors.outlineVariant)),
            ),
            items: _subjects.map((s) => DropdownMenuItem(value: s, child: Text(s['name']))).toList(),
            onChanged: (val) => setState(() => _formSubject = val),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('FACULTY', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<dynamic>(
                      value: _formFaculty,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(4), borderSide: BorderSide(color: AppColors.outlineVariant)),
                      ),
                      items: _faculty.map((f) => DropdownMenuItem(value: f, child: Text('${f['first_name']} ${f['last_name']}'))).toList(),
                      onChanged: (val) => setState(() => _formFaculty = val),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(child: _buildFormField('Room Allocation', 'e.g., Hall 305', controller: _roomController)),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('DAY', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _formDay,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(4), borderSide: BorderSide(color: AppColors.outlineVariant)),
                      ),
                      items: ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT'].map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
                      onChanged: (val) => setState(() => _formDay = val!),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('SEMESTER', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<int>(
                      value: _formSemester,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(4), borderSide: BorderSide(color: AppColors.outlineVariant)),
                      ),
                      items: List.generate(_selectedCourse?['duration_years'] != null ? (_selectedCourse['duration_years'] * 2).toInt() : 8, (index) => index + 1)
                          .map((sem) => DropdownMenuItem(value: sem, child: Text('Sem $sem'))).toList(),
                      onChanged: (val) => setState(() => _formSemester = val!),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(child: _buildFormField('Start Time', '09:00:00', controller: _startTimeController)),
              const SizedBox(width: 20),
              Expanded(child: _buildFormField('End Time', '10:00:00', controller: _endTimeController)),
            ],
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: _handleSaveSlot,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            ),
            child: const Text('SAVE SLOT ALLOCATION', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
          ),
        ],
      ),
    );
  }

  Widget _buildFormField(String label, String hint, {TextEditingController? controller}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(4), borderSide: BorderSide(color: AppColors.outlineVariant)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(4), borderSide: BorderSide(color: AppColors.outlineVariant)),
          ),
        ),
      ],
    );
  }
}
