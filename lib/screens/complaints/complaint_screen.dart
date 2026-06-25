import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import '../../config/api.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_input.dart';

class ComplaintScreen extends StatefulWidget {
  const ComplaintScreen({super.key});

  @override
  State<ComplaintScreen> createState() => _ComplaintScreenState();
}

class _ComplaintScreenState extends State<ComplaintScreen> {
  final _descriptionController = TextEditingController();
  String _selectedType = 'missed-pickup';
  bool _isLoading = false;
  Map<String, dynamic>? _household;

  final List<Map<String, String>> _types = [
    {'value': 'missed-pickup', 'label': 'Missed Pickup'},
    {'value': 'worker-behaviour', 'label': 'Worker Behaviour'},
    {'value': 'damage', 'label': 'Damage'},
  ];

  @override
  void initState() {
    super.initState();
    _fetchHousehold();
  }

  Future<void> _fetchHousehold() async {
    final token = Provider.of<AuthProvider>(context, listen: false).token;
    try {
      final response = await http.get(
        Uri.parse(ApiConfig.myHousehold),
        headers: {'Authorization': 'Bearer $token'},
      );
      final data = jsonDecode(response.body);
      if (mounted && data['status'] == 'success') {
        setState(() => _household = data['data']);
      }
    } catch (e) {
      // handle error
    }
  }

  Future<void> _submitComplaint() async {
    if (_descriptionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a description')),
      );
      return;
    }

    if (_household == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No household found')),
      );
      return;
    }

    setState(() => _isLoading = true);

    final token = Provider.of<AuthProvider>(context, listen: false).token;
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.complaints),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'household_id': _household!['id'],
          'type': _selectedType,
          'description': _descriptionController.text,
        }),
      );

      final data = jsonDecode(response.body);
      if (mounted && data['status'] == 'success') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Complaint submitted successfully!'),
            backgroundColor: Color(0xFF2E7D32),
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to submit complaint')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: const Text(
          'Report an Issue',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Let us know what went wrong and we\'ll look into it',
              style: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
            ),
            const SizedBox(height: 24),

            // Issue Type
            const Text(
              'Issue Type',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              height: 52,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedType,
                  onChanged: (value) =>
                      setState(() => _selectedType = value!),
                  items: _types
                      .map((t) => DropdownMenuItem(
                            value: t['value'],
                            child: Text(t['label']!),
                          ))
                      .toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),

            CustomInput(
              label: 'Description',
              placeholder: 'Describe the issue in detail...',
              controller: _descriptionController,
              maxLines: 4,
            ),

            // Info Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'ℹ️ Our team will review your complaint and respond within 24 hours',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF2E7D32),
                ),
              ),
            ),
            const SizedBox(height: 24),

            CustomButton(
              text: 'Submit Complaint',
              onPressed: _submitComplaint,
              isLoading: _isLoading,
            ),
          ],
        ),
      ),
    );
  }
}