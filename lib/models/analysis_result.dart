class AnalysisResult {
  final String status;
  final String message;
  final AnalysisData? data;

  AnalysisResult({
    required this.status,
    required this.message,
    this.data,
  });

  factory AnalysisResult.fromJson(Map<String, dynamic> json) {
    return AnalysisResult(
      status: json['status'] ?? 'unknown',
      message: json['message'] ?? '',
      data: json['data'] != null ? AnalysisData.fromJson(json['data']) : null,
    );
  }

  bool get isSuccess => status == 'success';
}

class AnalysisData {
  final Requirements? requirements;
  final TechStack? techStack;
  final Estimates? estimates;
  final Costs? costs;
  final TeamProfiles? teamProfiles;

  AnalysisData({
    this.requirements,
    this.techStack,
    this.estimates,
    this.costs,
    this.teamProfiles,
  });

  factory AnalysisData.fromJson(Map<String, dynamic> json) {
    return AnalysisData(
      requirements: json['requirements'] != null
          ? Requirements.fromJson(json['requirements'])
          : null,
      techStack: json['tech_stack'] != null
          ? TechStack.fromJson(json['tech_stack'])
          : null,
      estimates: json['estimates'] != null
          ? Estimates.fromJson(json['estimates'])
          : null,
      costs: json['costs'] != null ? Costs.fromJson(json['costs']) : null,
      teamProfiles: json['team_profiles'] != null
          ? TeamProfiles.fromJson(json['team_profiles'])
          : null,
    );
  }
}

class Requirements {
  final String projectName;
  final String description;
  final List<Requirement> functionalRequirements;
  final List<Requirement> nonFunctionalRequirements;

  Requirements({
    required this.projectName,
    required this.description,
    required this.functionalRequirements,
    required this.nonFunctionalRequirements,
  });

  factory Requirements.fromJson(Map<String, dynamic> json) {
    return Requirements(
      projectName: json['project_name'] ?? '',
      description: json['description'] ?? '',
      functionalRequirements: (json['functional_requirements'] as List?)
              ?.map((e) => Requirement.fromJson(e))
              .toList() ??
          [],
      nonFunctionalRequirements: (json['non_functional_requirements'] as List?)
              ?.map((e) => Requirement.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class Requirement {
  final String id;
  final String title;
  final String description;
  final String? priority;
  final String? category;

  Requirement({
    required this.id,
    required this.title,
    required this.description,
    this.priority,
    this.category,
  });

  factory Requirement.fromJson(Map<String, dynamic> json) {
    return Requirement(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      priority: json['priority'],
      category: json['category'],
    );
  }
}

class TechStack {
  final TechStackDetails? techStack;

  TechStack({this.techStack});

  factory TechStack.fromJson(Map<String, dynamic> json) {
    return TechStack(
      techStack: json['tech_stack'] != null
          ? TechStackDetails.fromJson(json['tech_stack'])
          : null,
    );
  }
}

class TechStackDetails {
  final TechCategory? frontend;
  final TechCategory? backend;
  final TechCategory? database;
  final TechCategory? infrastructure;

  TechStackDetails({
    this.frontend,
    this.backend,
    this.database,
    this.infrastructure,
  });

  factory TechStackDetails.fromJson(Map<String, dynamic> json) {
    return TechStackDetails(
      frontend: json['frontend'] != null
          ? TechCategory.fromJson(json['frontend'])
          : null,
      backend:
          json['backend'] != null ? TechCategory.fromJson(json['backend']) : null,
      database: json['database'] != null
          ? TechCategory.fromJson(json['database'])
          : null,
      infrastructure: json['infrastructure'] != null
          ? TechCategory.fromJson(json['infrastructure'])
          : null,
    );
  }
}

class TechCategory {
  final String? primary;
  final String? language;
  final String? framework;
  final String? technology;
  final String? cloud;
  final String? justification;

  TechCategory({
    this.primary,
    this.language,
    this.framework,
    this.technology,
    this.cloud,
    this.justification,
  });

  factory TechCategory.fromJson(Map<String, dynamic> json) {
    return TechCategory(
      primary: json['primary'],
      language: json['language'],
      framework: json['framework'],
      technology: json['technology'],
      cloud: json['cloud'],
      justification: json['justification'],
    );
  }

  String get displayName {
    return primary ??
        technology ??
        framework ??
        cloud ??
        (language != null && framework != null ? '$language + $framework' : null) ??
        'N/A';
  }
}

class Estimates {
  final EstimatesSummary? summary;
  final List<FeatureEstimate>? featureEstimates;

  Estimates({this.summary, this.featureEstimates});

  factory Estimates.fromJson(Map<String, dynamic> json) {
    return Estimates(
      summary: json['summary'] != null
          ? EstimatesSummary.fromJson(json['summary'])
          : null,
      featureEstimates: (json['feature_estimates'] as List?)
          ?.map((e) => FeatureEstimate.fromJson(e))
          .toList(),
    );
  }
}

class EstimatesSummary {
  final int totalStoryPoints;
  final int totalHours;
  final int estimatedWeeks;
  final int teamSizeRecommended;
  final String complexityLevel;

  EstimatesSummary({
    required this.totalStoryPoints,
    required this.totalHours,
    required this.estimatedWeeks,
    required this.teamSizeRecommended,
    required this.complexityLevel,
  });

  factory EstimatesSummary.fromJson(Map<String, dynamic> json) {
    return EstimatesSummary(
      totalStoryPoints: json['total_story_points'] ?? 0,
      totalHours: json['total_hours'] ?? 0,
      estimatedWeeks: json['estimated_weeks'] ?? 0,
      teamSizeRecommended: json['team_size_recommended'] ?? 0,
      complexityLevel: json['complexity_level'] ?? 'unknown',
    );
  }
}

class FeatureEstimate {
  final String requirementId;
  final String title;
  final int complexityScore;
  final int storyPoints;
  final int hoursEstimate;

  FeatureEstimate({
    required this.requirementId,
    required this.title,
    required this.complexityScore,
    required this.storyPoints,
    required this.hoursEstimate,
  });

  factory FeatureEstimate.fromJson(Map<String, dynamic> json) {
    return FeatureEstimate(
      requirementId: json['requirement_id'] ?? '',
      title: json['title'] ?? '',
      complexityScore: json['complexity_score'] ?? 0,
      storyPoints: json['story_points'] ?? 0,
      hoursEstimate: json['hours_estimate'] ?? 0,
    );
  }
}

class Costs {
  final CostAnalysis? costAnalysis;

  Costs({this.costAnalysis});

  factory Costs.fromJson(Map<String, dynamic> json) {
    return Costs(
      costAnalysis: json['cost_analysis'] != null
          ? CostAnalysis.fromJson(json['cost_analysis'])
          : null,
    );
  }
}

class CostAnalysis {
  final CostDetails? costs;
  final ManDays? manDays;
  final Map<String, dynamic>? teamComposition;

  CostAnalysis({this.costs, this.manDays, this.teamComposition});

  factory CostAnalysis.fromJson(Map<String, dynamic> json) {
    return CostAnalysis(
      costs: json['costs'] != null ? CostDetails.fromJson(json['costs']) : null,
      manDays:
          json['man_days'] != null ? ManDays.fromJson(json['man_days']) : null,
      teamComposition: json['team_composition'] as Map<String, dynamic>?,
    );
  }

  int get teamSize {
    if (teamComposition == null) return 0;
    return teamComposition!.values
        .where((v) => v is num)
        .fold(0, (sum, v) => sum + (v as num).ceil());
  }
}

class CostDetails {
  final int totalEstimatedCost;
  final String currency;

  CostDetails({required this.totalEstimatedCost, required this.currency});

  factory CostDetails.fromJson(Map<String, dynamic> json) {
    return CostDetails(
      totalEstimatedCost: json['total_estimated_cost'] ?? 0,
      currency: json['currency'] ?? 'EUR',
    );
  }
}

class ManDays {
  final int totalManDays;

  ManDays({required this.totalManDays});

  factory ManDays.fromJson(Map<String, dynamic> json) {
    return ManDays(
      totalManDays: json['total_man_days'] ?? 0,
    );
  }
}

class TeamProfiles {
  final List<TeamProfile> teamProfiles;

  TeamProfiles({required this.teamProfiles});

  factory TeamProfiles.fromJson(Map<String, dynamic> json) {
    return TeamProfiles(
      teamProfiles: (json['team_profiles'] as List?)
              ?.map((e) => TeamProfile.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class TeamProfile {
  final String role;
  final double fte;
  final String seniority;
  final List<String> mustHaveSkills;
  final List<String> niceToHaveSkills;
  final String yearsExperience;
  final int dailyRateEur;

  TeamProfile({
    required this.role,
    required this.fte,
    required this.seniority,
    required this.mustHaveSkills,
    required this.niceToHaveSkills,
    required this.yearsExperience,
    required this.dailyRateEur,
  });

  factory TeamProfile.fromJson(Map<String, dynamic> json) {
    return TeamProfile(
      role: json['role'] ?? '',
      fte: (json['fte'] ?? 0).toDouble(),
      seniority: json['seniority'] ?? '',
      mustHaveSkills: (json['must_have_skills'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      niceToHaveSkills: (json['nice_to_have_skills'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      yearsExperience: json['years_experience'] ?? '',
      dailyRateEur: json['daily_rate_eur'] ?? 0,
    );
  }
}
