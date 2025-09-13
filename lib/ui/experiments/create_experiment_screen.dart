import 'package:flutter/material.dart';
import '../../services/experiments_service.dart';
import '../../l10n/app_localizations.dart';

class CreateExperimentScreen extends StatefulWidget {
  final ExperimentsService experimentsService;

  const CreateExperimentScreen({super.key, required this.experimentsService});

  @override
  State<CreateExperimentScreen> createState() => _CreateExperimentScreenState();
}

class _CreateExperimentScreenState extends State<CreateExperimentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _dosageController = TextEditingController();
  final _frequencyController = TextEditingController();
  final _notesController = TextEditingController();

  String _selectedCategory = 'supplement';
  DateTime _startDate = DateTime.now();
  List<String> _selectedMetrics = [];
  bool _isLoading = false;

  final List<String> _categories = [
    'supplement',
    'medication',
    'lifestyle',
    'diet',
    'exercise',
    'sleep',
  ];

  final List<String> _availableMetrics = [
    'steps',
    'active_energy',
    'distance',
    'heart_rate',
    'sleep_duration',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _dosageController.dispose();
    _frequencyController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(t.createExperiment),
        actions: [
          TextButton(
            onPressed: _isLoading ? null : _saveExperiment,
            child: _isLoading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(t.save),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: t.title,
                hintText: t.titleHint,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return t.pleaseEnterTitle;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _descriptionController,
              decoration: InputDecoration(
                labelText: t.description,
                hintText: t.descriptionHint,
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return t.pleaseEnterDescription;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              initialValue: _selectedCategory,
              decoration: InputDecoration(labelText: t.category),
              items: _categories.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(category.toUpperCase()),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCategory = value!;
                });
              },
            ),
            const SizedBox(height: 16),

            ListTile(
              title: Text(t.startDate),
              subtitle: Text(
                '${_startDate.day}/${_startDate.month}/${_startDate.year}',
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: _selectStartDate,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _dosageController,
              decoration: InputDecoration(
                labelText: t.dosage,
                hintText: t.dosageHint,
              ),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _frequencyController,
              decoration: InputDecoration(
                labelText: t.frequency,
                hintText: t.frequencyHint,
              ),
            ),
            const SizedBox(height: 16),

            Text(
              t.metricsToTrack,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: _availableMetrics.map((metric) {
                final isSelected = _selectedMetrics.contains(metric);
                return FilterChip(
                  label: Text(metric.replaceAll('_', ' ').toUpperCase()),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedMetrics.add(metric);
                      } else {
                        _selectedMetrics.remove(metric);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _notesController,
              decoration: InputDecoration(
                labelText: t.notes,
                hintText: t.notesHint,
              ),
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectStartDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null) {
      setState(() {
        _startDate = date;
      });
    }
  }

  Future<void> _saveExperiment() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      await widget.experimentsService.createExperiment(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        category: _selectedCategory,
        startDate: _startDate,
        dosage: _dosageController.text.trim().isEmpty
            ? null
            : _dosageController.text.trim(),
        frequency: _frequencyController.text.trim().isEmpty
            ? null
            : _frequencyController.text.trim(),
        trackedMetrics: _selectedMetrics.isEmpty ? null : _selectedMetrics,
        notes: _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim(),
      );

      if (mounted) {
        Navigator.of(context).pop(true);
        final t = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(t.experimentCreatedSuccessfully)),
        );
      }
    } catch (e) {
      if (mounted) {
        final t = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${t.errorCreatingExperiment}: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}
