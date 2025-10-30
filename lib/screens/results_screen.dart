import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:html' as html;
import '../models/analysis_result.dart';
import '../services/pdf_service.dart';
import '../widgets/summary_card.dart';
import '../widgets/requirement_card.dart';
import '../widgets/tech_card.dart';
import '../widgets/team_card.dart';
import 'upload_screen.dart';

class ResultsScreen extends StatefulWidget {
  final AnalysisData analysisData;
  final String fileName;

  const ResultsScreen({
    Key? key,
    required this.analysisData,
    required this.fileName,
  }) : super(key: key);

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  final PdfService _pdfService = PdfService();
  bool _isGeneratingPdf = false;

  Future<void> _downloadJsonReport() async {
    try {
      // Convert to JSON
      final jsonString = const JsonEncoder.withIndent('  ').convert({
        'file_name': widget.fileName,
        'analysis_date': DateTime.now().toIso8601String(),
        'requirements': {
          'project_name': widget.analysisData.requirements?.projectName,
          'functional_requirements': widget.analysisData.requirements
              ?.functionalRequirements
              .map((r) => {
                    'id': r.id,
                    'title': r.title,
                    'description': r.description,
                    'priority': r.priority,
                  })
              .toList(),
          'non_functional_requirements': widget.analysisData.requirements
              ?.nonFunctionalRequirements
              .map((r) => {
                    'id': r.id,
                    'category': r.category,
                    'description': r.description,
                  })
              .toList(),
        },
        'tech_stack': {
          'frontend':
              widget.analysisData.techStack?.techStack?.frontend?.displayName,
          'backend':
              widget.analysisData.techStack?.techStack?.backend?.displayName,
          'database':
              widget.analysisData.techStack?.techStack?.database?.displayName,
          'infrastructure': widget
              .analysisData.techStack?.techStack?.infrastructure?.displayName,
        },
        'estimates': {
          'total_story_points':
              widget.analysisData.estimates?.summary?.totalStoryPoints,
          'total_hours': widget.analysisData.estimates?.summary?.totalHours,
          'estimated_weeks':
              widget.analysisData.estimates?.summary?.estimatedWeeks,
          'complexity_level':
              widget.analysisData.estimates?.summary?.complexityLevel,
        },
        'costs': {
          'total_cost': widget
              .analysisData.costs?.costAnalysis?.costs?.totalEstimatedCost,
          'currency':
              widget.analysisData.costs?.costAnalysis?.costs?.currency,
          'man_days':
              widget.analysisData.costs?.costAnalysis?.manDays?.totalManDays,
        },
        'team': widget.analysisData.teamProfiles?.teamProfiles
            .map((t) => {
                  'role': t.role,
                  'seniority': t.seniority,
                  'fte': t.fte,
                  'daily_rate': t.dailyRateEur,
                  'must_have_skills': t.mustHaveSkills,
                })
            .toList(),
      });

      final bytes = utf8.encode(jsonString);
      final blob = html.Blob([bytes]);
      final url = html.Url.createObjectUrlFromBlob(blob);
      html.AnchorElement(href: url)
        ..setAttribute('download', 'analysis_result.json')
        ..click();
      html.Url.revokeObjectUrl(url);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('JSON report downloaded successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error downloading JSON: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _downloadPdfReport() async {
    setState(() {
      _isGeneratingPdf = true;
    });

    try {
      final pdfBytes = await _pdfService.generateReport(widget.analysisData);

      final blob = html.Blob([pdfBytes]);
      final url = html.Url.createObjectUrlFromBlob(blob);
      html.AnchorElement(href: url)
        ..setAttribute('download', 'project_analysis_report.pdf')
        ..click();
      html.Url.revokeObjectUrl(url);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('PDF report downloaded successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error generating PDF: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      setState(() {
        _isGeneratingPdf = false;
      });
    }
  }

  void _startNewAnalysis() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const UploadScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1200),
            padding: const EdgeInsets.all(40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                _buildHeader(),
                const SizedBox(height: 40),

                // Summary Cards
                _buildSummaryCards(),
                const SizedBox(height: 40),

                // Functional Requirements
                if (widget.analysisData.requirements?.functionalRequirements !=
                        null &&
                    widget.analysisData.requirements!.functionalRequirements
                        .isNotEmpty)
                  _buildRequirementsSection(),

                const SizedBox(height: 40),

                // Tech Stack
                if (widget.analysisData.techStack?.techStack != null)
                  _buildTechStackSection(),

                const SizedBox(height: 40),

                // Team Profiles
                if (widget.analysisData.teamProfiles?.teamProfiles != null &&
                    widget.analysisData.teamProfiles!.teamProfiles.isNotEmpty)
                  _buildTeamSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(bottom: 20),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFF1F5F9), width: 2),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Analysis Results',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),
          Row(
            children: [
              // New Analysis Button
              TextButton.icon(
                onPressed: _startNewAnalysis,
                icon: const Icon(Icons.refresh),
                label: const Text('New Analysis'),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF475569),
                  backgroundColor: const Color(0xFFF1F5F9),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Download JSON Button
              TextButton.icon(
                onPressed: _downloadJsonReport,
                icon: const Icon(Icons.code),
                label: const Text('Download JSON'),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF475569),
                  backgroundColor: const Color(0xFFF1F5F9),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Download PDF Button
              ElevatedButton.icon(
                onPressed: _isGeneratingPdf ? null : _downloadPdfReport,
                icon: _isGeneratingPdf
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Icon(Icons.download),
                label: Text(_isGeneratingPdf
                    ? 'Generating...'
                    : 'Download Report (PDF)'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3B82F6),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCards() {
    final costs = widget.analysisData.costs?.costAnalysis?.costs;
    final estimates = widget.analysisData.estimates?.summary;
    final teamSize = widget.analysisData.costs?.costAnalysis?.teamSize ?? 0;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Wrap(
          spacing: 20,
          runSpacing: 20,
          children: [
            SummaryCard(
              label: 'Total Cost',
              value: costs != null
                  ? '€${_formatNumber(costs.totalEstimatedCost)}'
                  : 'N/A',
            ),
            SummaryCard(
              label: 'Duration',
              value: estimates != null
                  ? '${estimates.estimatedWeeks} weeks'
                  : 'N/A',
            ),
            SummaryCard(
              label: 'Team Size',
              value: '$teamSize members',
            ),
            SummaryCard(
              label: 'Story Points',
              value: estimates != null ? '${estimates.totalStoryPoints} SP' : 'N/A',
            ),
          ],
        );
      },
    );
  }

  Widget _buildRequirementsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Text(
              '📋',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(width: 8),
            Text(
              'Functional Requirements',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E293B),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        ...widget.analysisData.requirements!.functionalRequirements
            .map((req) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: RequirementCard(requirement: req),
                ))
            .toList(),
      ],
    );
  }

  Widget _buildTechStackSection() {
    final stack = widget.analysisData.techStack!.techStack!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Text(
              '💻',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(width: 8),
            Text(
              'Recommended Tech Stack',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E293B),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, constraints) {
            return Wrap(
              spacing: 20,
              runSpacing: 20,
              children: [
                if (stack.frontend != null)
                  TechCard(
                    label: 'Frontend',
                    value: stack.frontend!.displayName,
                  ),
                if (stack.backend != null)
                  TechCard(
                    label: 'Backend',
                    value: stack.backend!.displayName,
                  ),
                if (stack.database != null)
                  TechCard(
                    label: 'Database',
                    value: stack.database!.displayName,
                  ),
                if (stack.infrastructure != null)
                  TechCard(
                    label: 'Cloud',
                    value: stack.infrastructure!.displayName,
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildTeamSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Text(
              '👥',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(width: 8),
            Text(
              'Recommended Team',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E293B),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, constraints) {
            return Wrap(
              spacing: 20,
              runSpacing: 20,
              children: widget.analysisData.teamProfiles!.teamProfiles
                  .map((profile) => TeamCard(profile: profile))
                  .toList(),
            );
          },
        ),
      ],
    );
  }

  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
  }
}
