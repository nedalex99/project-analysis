import 'dart:typed_data';
import '../models/analysis_result.dart';
import 'claude_service.dart';

class AnalysisService {
  final ClaudeService _claudeService = ClaudeService();

  /// Analyze a project document using Claude API directly
  Future<AnalysisResult> analyzeProject({
    required Uint8List fileBytes,
    required String fileName,
    bool processCvs = false,
    bool createJiraBoard = false,
    String? jiraProjectKey,
    List<Uint8List>? cvFiles,
  }) async {
    try {
      print('📤 Starting project analysis...');
      print('   File: $fileName');
      print('   Size: ${fileBytes.length} bytes');

      // Use Claude API directly
      final result = await _claudeService.analyzeProject(
        fileBytes: fileBytes,
        fileName: fileName,
      );

      print('✅ Analysis successful!');
      return result;
    } catch (e) {
      print('❌ Analysis failed: $e');
      rethrow;
    }
  }

  /// Test connection to Claude API
  Future<bool> testConnection() async {
    try {
      return await _claudeService.testConnection();
    } catch (e) {
      return false;
    }
  }
}
