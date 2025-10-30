import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/analysis_result.dart';

class PdfService {
  /// Generate PDF report from analysis results
  Future<Uint8List> generateReport(AnalysisData data) async {
    final pdf = pw.Document();

    // Page 1: Summary & Requirements
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.all(40),
        build: (context) => [
          // Title
          pw.Header(
            level: 0,
            child: pw.Text(
              'Project Analysis Report',
              style: pw.TextStyle(
                fontSize: 32,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),
          pw.SizedBox(height: 20),

          // Project Info
          if (data.requirements != null) ...[
            pw.Text(
              data.requirements!.projectName,
              style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 10),
            pw.Text(
              data.requirements!.description,
              style: pw.TextStyle(fontSize: 14, color: PdfColors.grey700),
            ),
            pw.SizedBox(height: 30),
          ],

          // Summary Cards
          pw.Container(
            padding: pw.EdgeInsets.all(20),
            decoration: pw.BoxDecoration(
              color: PdfColors.grey200,
              borderRadius: pw.BorderRadius.circular(8),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
              children: [
                if (data.costs?.costAnalysis?.costs != null)
                  _buildSummaryItem(
                    'Total Cost',
                    '€${_formatNumber(data.costs!.costAnalysis!.costs!.totalEstimatedCost)}',
                  ),
                if (data.estimates?.summary != null)
                  _buildSummaryItem(
                    'Duration',
                    '${data.estimates!.summary!.estimatedWeeks} weeks',
                  ),
                if (data.costs?.costAnalysis != null)
                  _buildSummaryItem(
                    'Team Size',
                    '${data.costs!.costAnalysis!.teamSize} members',
                  ),
                if (data.estimates?.summary != null)
                  _buildSummaryItem(
                    'Story Points',
                    '${data.estimates!.summary!.totalStoryPoints} SP',
                  ),
              ],
            ),
          ),
          pw.SizedBox(height: 30),

          // Functional Requirements
          if (data.requirements?.functionalRequirements != null &&
              data.requirements!.functionalRequirements.isNotEmpty) ...[
            pw.Header(
              level: 1,
              child: pw.Text(
                '📋 Functional Requirements',
                style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
              ),
            ),
            pw.SizedBox(height: 10),
            ...data.requirements!.functionalRequirements.map(
              (req) => pw.Container(
                margin: pw.EdgeInsets.only(bottom: 12),
                padding: pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  border: pw.Border(
                    left: pw.BorderSide(color: PdfColors.blue, width: 3),
                  ),
                  color: PdfColors.grey100,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      '${req.id}: ${req.title}',
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      req.description,
                      style: pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
                    ),
                  ],
                ),
              ),
            ),
            pw.SizedBox(height: 20),
          ],

          // Non-Functional Requirements
          if (data.requirements?.nonFunctionalRequirements != null &&
              data.requirements!.nonFunctionalRequirements.isNotEmpty) ...[
            pw.Header(
              level: 1,
              child: pw.Text(
                '⚡ Non-Functional Requirements',
                style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
              ),
            ),
            pw.SizedBox(height: 10),
            ...data.requirements!.nonFunctionalRequirements.map(
              (req) => pw.Container(
                margin: pw.EdgeInsets.only(bottom: 12),
                padding: pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  border: pw.Border(
                    left: pw.BorderSide(color: PdfColors.green, width: 3),
                  ),
                  color: PdfColors.grey100,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      '${req.id}: ${req.category?.toUpperCase() ?? ""}',
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      req.description,
                      style: pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );

    // Page 2: Tech Stack & Estimates
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.all(40),
        build: (context) => [
          // Tech Stack
          if (data.techStack?.techStack != null) ...[
            pw.Header(
              level: 1,
              child: pw.Text(
                '💻 Recommended Tech Stack',
                style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
              ),
            ),
            pw.SizedBox(height: 15),
            pw.GridView(
              crossAxisCount: 2,
              childAspectRatio: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                if (data.techStack!.techStack!.frontend != null)
                  _buildTechCard(
                    'Frontend',
                    data.techStack!.techStack!.frontend!.displayName,
                  ),
                if (data.techStack!.techStack!.backend != null)
                  _buildTechCard(
                    'Backend',
                    data.techStack!.techStack!.backend!.displayName,
                  ),
                if (data.techStack!.techStack!.database != null)
                  _buildTechCard(
                    'Database',
                    data.techStack!.techStack!.database!.displayName,
                  ),
                if (data.techStack!.techStack!.infrastructure != null)
                  _buildTechCard(
                    'Cloud',
                    data.techStack!.techStack!.infrastructure!.displayName,
                  ),
              ],
            ),
            pw.SizedBox(height: 30),
          ],

          // Estimates Breakdown
          if (data.estimates?.summary != null) ...[
            pw.Header(
              level: 1,
              child: pw.Text(
                '📊 Project Estimates',
                style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
              ),
            ),
            pw.SizedBox(height: 15),
            pw.Table(
              border: pw.TableBorder.all(color: PdfColors.grey300),
              children: [
                _buildTableRow('Total Story Points',
                    '${data.estimates!.summary!.totalStoryPoints}', true),
                _buildTableRow('Total Hours',
                    '${data.estimates!.summary!.totalHours}h', false),
                _buildTableRow('Estimated Weeks',
                    '${data.estimates!.summary!.estimatedWeeks}', true),
                _buildTableRow('Complexity Level',
                    data.estimates!.summary!.complexityLevel, false),
              ],
            ),
            pw.SizedBox(height: 30),
          ],

          // Cost Breakdown
          if (data.costs?.costAnalysis?.costs != null) ...[
            pw.Header(
              level: 1,
              child: pw.Text(
                '💰 Cost Analysis',
                style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
              ),
            ),
            pw.SizedBox(height: 15),
            pw.Container(
              padding: pw.EdgeInsets.all(20),
              decoration: pw.BoxDecoration(
                color: PdfColors.blue50,
                borderRadius: pw.BorderRadius.circular(8),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'Total Estimated Cost',
                    style: pw.TextStyle(
                      fontSize: 14,
                      color: PdfColors.grey700,
                    ),
                  ),
                  pw.SizedBox(height: 5),
                  pw.Text(
                    '€${_formatNumber(data.costs!.costAnalysis!.costs!.totalEstimatedCost)}',
                    style: pw.TextStyle(
                      fontSize: 32,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.blue900,
                    ),
                  ),
                  if (data.costs!.costAnalysis!.manDays != null) ...[
                    pw.SizedBox(height: 10),
                    pw.Text(
                      'Total Man-Days: ${data.costs!.costAnalysis!.manDays!.totalManDays}',
                      style: pw.TextStyle(fontSize: 14),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );

    // Page 3: Team Profiles
    if (data.teamProfiles != null &&
        data.teamProfiles!.teamProfiles.isNotEmpty) {
      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          margin: pw.EdgeInsets.all(40),
          build: (context) => [
            pw.Header(
              level: 1,
              child: pw.Text(
                '👥 Recommended Team',
                style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
              ),
            ),
            pw.SizedBox(height: 15),
            ...data.teamProfiles!.teamProfiles.map(
              (profile) => pw.Container(
                margin: pw.EdgeInsets.only(bottom: 15),
                padding: pw.EdgeInsets.all(15),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey300),
                  borderRadius: pw.BorderRadius.circular(8),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Expanded(
                          child: pw.Text(
                            profile.role,
                            style: pw.TextStyle(
                              fontSize: 16,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                        ),
                        pw.Container(
                          padding: pw.EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: pw.BoxDecoration(
                            color: PdfColors.green100,
                            borderRadius: pw.BorderRadius.circular(4),
                          ),
                          child: pw.Text(
                            profile.seniority.toUpperCase(),
                            style: pw.TextStyle(
                              fontSize: 10,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.green900,
                            ),
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 8),
                    pw.Row(
                      children: [
                        pw.Text(
                          '€${profile.dailyRateEur}/day',
                          style: pw.TextStyle(
                            fontSize: 14,
                            color: PdfColors.grey700,
                          ),
                        ),
                        pw.SizedBox(width: 15),
                        pw.Text(
                          '${profile.fte} FTE',
                          style: pw.TextStyle(
                            fontSize: 14,
                            color: PdfColors.grey700,
                          ),
                        ),
                        pw.SizedBox(width: 15),
                        pw.Text(
                          '${profile.yearsExperience} experience',
                          style: pw.TextStyle(
                            fontSize: 14,
                            color: PdfColors.grey700,
                          ),
                        ),
                      ],
                    ),
                    if (profile.mustHaveSkills.isNotEmpty) ...[
                      pw.SizedBox(height: 10),
                      pw.Text(
                        'Must-have Skills:',
                        style: pw.TextStyle(
                          fontSize: 12,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.SizedBox(height: 5),
                      pw.Wrap(
                        spacing: 5,
                        runSpacing: 5,
                        children: profile.mustHaveSkills
                            .map(
                              (skill) => pw.Container(
                                padding: pw.EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: pw.BoxDecoration(
                                  color: PdfColors.blue50,
                                  borderRadius: pw.BorderRadius.circular(4),
                                ),
                                child: pw.Text(
                                  skill,
                                  style: pw.TextStyle(
                                    fontSize: 10,
                                    color: PdfColors.blue900,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    return pdf.save();
  }

  pw.Widget _buildSummaryItem(String label, String value) {
    return pw.Column(
      children: [
        pw.Text(
          label,
          style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
        ),
        pw.SizedBox(height: 5),
        pw.Text(
          value,
          style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
        ),
      ],
    );
  }

  pw.Widget _buildTechCard(String label, String value) {
    return pw.Container(
      padding: pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300),
        borderRadius: pw.BorderRadius.circular(6),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        mainAxisAlignment: pw.MainAxisAlignment.center,
        children: [
          pw.Text(
            label.toUpperCase(),
            style: pw.TextStyle(
              fontSize: 10,
              color: PdfColors.grey600,
              letterSpacing: 0.5,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            value,
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
        ],
      ),
    );
  }

  pw.TableRow _buildTableRow(String label, String value, bool isEven) {
    return pw.TableRow(
      decoration: pw.BoxDecoration(
        color: isEven ? PdfColors.grey100 : PdfColors.white,
      ),
      children: [
        pw.Padding(
          padding: pw.EdgeInsets.all(8),
          child: pw.Text(label, style: pw.TextStyle(fontSize: 12)),
        ),
        pw.Padding(
          padding: pw.EdgeInsets.all(8),
          child: pw.Text(
            value,
            style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
          ),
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
