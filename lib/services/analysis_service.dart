import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import '../models/analysis_result.dart';

class AnalysisService {
  // N8N Webhook URL
  static const String _webhookUrl =
      'https://nedalex99.app.n8n.cloud/webhook-test/analyze-project';

  /// Analyze a project document
  Future<AnalysisResult> analyzeProject({
    required Uint8List fileBytes,
    required String fileName,
    bool processCvs = false,
    bool createJiraBoard = false,
    String? jiraProjectKey,
    List<Uint8List>? cvFiles,
  }) async {
    try {
      // Convert file to base64
      final base64Document = base64Encode(fileBytes);

      // Prepare CV files if any
      List<String>? base64Cvs;
      if (cvFiles != null && cvFiles.isNotEmpty) {
        base64Cvs = cvFiles.map((cv) => base64Encode(cv)).toList();
      }

      // Build request payload
      final payload = {
        'document_base64': base64Document,
        'document_filename': fileName,
        'process_cvs': processCvs,
        'create_jira_board': createJiraBoard,
        if (jiraProjectKey != null) 'jira_project_key': jiraProjectKey,
        if (base64Cvs != null) 'cv_files': base64Cvs,
      };

      print('📤 Sending request to N8N...');
      print('   URL: $_webhookUrl');
      print('   File: $fileName');

      // Send POST request
      final response = await http
          .post(
            Uri.parse(_webhookUrl),
            headers: {
              'Content-Type': 'application/json',
            },
            body: jsonEncode(payload),
          )
          .timeout(
            const Duration(minutes: 5),
            onTimeout: () => throw Exception(
              'Request timeout. Analysis is taking longer than expected.',
            ),
          );

      print('📥 Response received: ${response.statusCode}');

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        print('✅ Analysis successful!');
        return AnalysisResult.fromJson(jsonResponse);
      } else {
        print('❌ Error: ${response.statusCode}');
        print('   Body: ${response.body}');
        throw Exception(
          'Server error: ${response.statusCode}\n${response.body}',
        );
      }
    } catch (e) {
      print('❌ Exception occurred: $e');
      rethrow;
    }
  }

  /// Test connection to N8N webhook
  Future<bool> testConnection() async {
    try {
      final response = await http
          .get(Uri.parse(_webhookUrl))
          .timeout(const Duration(seconds: 10));
      return response.statusCode == 200 || response.statusCode == 405;
    } catch (e) {
      return false;
    }
  }
}
