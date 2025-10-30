# 🚀 AI Project Analysis

AI-powered project requirements analysis application built with Flutter Web and N8N workflow automation.

![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)
![License](https://img.shields.io/badge/license-MIT-green)

## 📋 Overview

This application analyzes project requirement documents using AI agents orchestrated through N8N, providing:

- ✅ **Requirements Extraction** - Functional & Non-functional
- ✅ **Tech Stack Recommendations** - Frontend, Backend, Database, Cloud
- ✅ **Complexity Estimation** - Story points, hours, timeline
- ✅ **Cost Calculation** - Man-days, team composition, total budget
- ✅ **Team Profiles** - Recommended roles and skills
- ✅ **PDF Export** - Professional analysis reports
- ✅ **JSON Export** - Raw data for further processing

## 🎨 Features

### Clean, Minimalist UI
- Modern design with focus on usability
- Responsive layout (desktop & mobile)
- Real-time processing feedback
- Beautiful PDF reports

### AI-Powered Analysis
- Powered by Claude 4 Sonnet via N8N
- Comprehensive requirement analysis
- Intelligent tech stack suggestions
- Accurate effort estimation

### Export Options
- **PDF Report** - Professional formatted analysis
- **JSON Export** - Raw data for integration

## 📦 Tech Stack

### Frontend
- **Flutter Web** - Cross-platform framework
- **Dart 3.0+** - Programming language

### Dependencies
- `http` - API communication
- `file_picker` - Document upload
- `pdf` - PDF generation
- `printing` - PDF handling
- `provider` - State management

### Backend
- **N8N** - Workflow automation
- **Claude API** - AI analysis

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.0 or higher
- Dart SDK 3.0 or higher
- Web browser (Chrome recommended)
- N8N instance with workflow configured

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/nedalex99/project-analysis.git
cd project-analysis
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Configure N8N Webhook URL**

Edit `lib/services/analysis_service.dart`:
```dart
static const String _webhookUrl = 'YOUR_N8N_WEBHOOK_URL';
```

4. **Run the application**
```bash
flutter run -d chrome
```

Or build for production:
```bash
flutter build web
```

## 📁 Project Structure

```
lib/
├── main.dart                      # App entry point
├── models/
│   └── analysis_result.dart       # Data models
├── screens/
│   ├── upload_screen.dart         # Upload interface
│   └── results_screen.dart        # Results display
├── services/
│   ├── analysis_service.dart      # N8N API client
│   └── pdf_service.dart           # PDF generation
└── widgets/
    ├── summary_card.dart          # Summary stat card
    ├── requirement_card.dart      # Requirement display
    ├── tech_card.dart             # Tech stack card
    └── team_card.dart             # Team profile card
```

## 🔧 Configuration

### N8N Setup

1. **Import Workflow**
   - Use the provided `project_analyzer_workflow.json`
   - Configure Claude API credentials
   - Activate the workflow

2. **Get Webhook URL**
   - Copy the webhook URL from N8N
   - Update in `analysis_service.dart`

3. **Test Connection**
   - Upload a test document
   - Verify analysis completes successfully

### Environment Variables

For production deployment, use environment variables:

```dart
// lib/config/env.dart
class Env {
  static const String n8nWebhookUrl = 
    String.fromEnvironment('N8N_WEBHOOK_URL');
}
```

Build with environment:
```bash
flutter build web --dart-define=N8N_WEBHOOK_URL=https://your-n8n-url
```

## 📖 Usage

### 1. Upload Document
- Click the upload zone or drag & drop
- Supported formats: PDF, DOCX, TXT
- Maximum size: 10MB

### 2. Wait for Analysis
- Processing typically takes 30-60 seconds
- Progress steps shown in real-time
- Do not close the browser during analysis

### 3. View Results
- Summary cards with key metrics
- Detailed requirements breakdown
- Tech stack recommendations
- Team composition and profiles

### 4. Download Reports
- **PDF Report**: Professional formatted document
- **JSON Export**: Raw data for integration

## 🎯 N8N Workflow

The N8N workflow orchestrates 8 AI agents:

1. **Requirements Extractor** - Parses document
2. **Tech Stack Advisor** - Suggests technologies
3. **Complexity Estimator** - Calculates effort
4. **Cost Calculator** - Computes budget
5. **Team Profile Generator** - Defines roles
6. **CV Parser** (Optional) - Extracts candidate info
7. **CV Matcher** (Optional) - Matches candidates to roles
8. **Jira Generator** (Optional) - Creates project board

See `N8N_WORKFLOW_RECAP.md` for detailed explanation.

## 🐛 Troubleshooting

### Common Issues

**Upload fails:**
- Check file size (<10MB)
- Verify file format (PDF, DOCX, TXT)
- Check browser console for errors

**Analysis timeout:**
- N8N workflow may be slow
- Check N8N instance status
- Verify Claude API credits

**PDF generation fails:**
- Check browser console
- Try different browser
- Report issue with details

## 📊 Performance

| Operation | Time |
|-----------|------|
| Document Upload | < 1s |
| Analysis Processing | 30-60s |
| PDF Generation | 2-5s |
| JSON Export | < 1s |

## 🔐 Security

- Files are processed in memory, not stored
- No data persistence on client side
- Secure HTTPS communication
- N8N handles API authentication

## 🚢 Deployment

### GitHub Pages

```bash
flutter build web --base-href /project-analysis/
# Deploy dist/ to gh-pages branch
```

### Firebase Hosting

```bash
flutter build web
firebase deploy
```

### Docker

```dockerfile
FROM nginx:alpine
COPY build/web /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

## 📝 API Response Format

```json
{
  "status": "success",
  "message": "Project analysis complete",
  "data": {
    "requirements": { ... },
    "tech_stack": { ... },
    "estimates": { ... },
    "costs": { ... },
    "team_profiles": { ... }
  }
}
```

See `API_EXAMPLES.md` for complete examples.

## 🤝 Contributing

Contributions are welcome! Please:

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👨‍💻 Author

**Alex Ned** - [nedalex99](https://github.com/nedalex99)

## 🙏 Acknowledgments

- Claude AI by Anthropic
- N8N workflow automation
- Flutter team for amazing framework

## 📞 Support

For issues or questions:
- Open an issue on GitHub
- Email: [your-email]
- Documentation: See `/docs` folder

## 🗺️ Roadmap

- [ ] Multi-language support
- [ ] Dark mode
- [ ] Advanced filtering options
- [ ] Export to Excel
- [ ] Comparison between analyses
- [ ] Integration with Jira/GitHub
- [ ] Mobile app version

## 📚 Additional Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [N8N Documentation](https://docs.n8n.io/)
- [Claude API Docs](https://docs.anthropic.com/)

---

**Made with ❤️ using Flutter & AI**
