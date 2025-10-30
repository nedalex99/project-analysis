# 🚀 AI Project Analysis

AI-powered project requirements analysis application built with Flutter and Claude API (direct integration, no n8n needed!).

![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)
![License](https://img.shields.io/badge/license-MIT-green)

## 📋 Overview

This application analyzes project requirement documents using Claude AI **directly** (no backend needed!), providing:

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
- Powered by Claude 4 Sonnet **API Direct**
- No backend/n8n required
- Comprehensive requirement analysis
- Intelligent tech stack suggestions
- Accurate effort estimation
- ~2-3 minutes per analysis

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
- `syncfusion_flutter_pdf` - PDF text extraction
- `pdf` - PDF generation
- `printing` - PDF handling
- `provider` - State management

### Backend
- **Claude API** - AI analysis (direct, no intermediate server!)
- No backend required

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.0 or higher
- Dart SDK 3.0 or higher
- **Claude API Key** (get from https://console.anthropic.com/)

### Installation

1. **Get Claude API Key**
   - Go to https://console.anthropic.com/
   - Create account / Login
   - API Keys → Create Key
   - Copy the key

2. **Clone & Install**
```bash
git clone https://github.com/nedalex99/project-analysis.git
cd project-analysis
flutter pub get
```

3. **Configure API Key**

Edit `lib/services/claude_service.dart` line 9:
```dart
static const String _apiKey = 'sk-ant-api03-YOUR-KEY-HERE';
```

⚠️ **IMPORTANT**: Don't commit API key to git!

4. **Run the application**
```bash
# Desktop/Mobile
flutter run

# Web
flutter run -d chrome

# Production build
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
│   ├── claude_service.dart        # ⭐ Claude API direct integration
│   ├── analysis_service.dart      # Analysis orchestrator
│   └── pdf_service.dart           # PDF generation
└── widgets/
    ├── summary_card.dart          # Summary stat card
    ├── requirement_card.dart      # Requirement display
    ├── tech_card.dart             # Tech stack card
    └── team_card.dart             # Team profile card
```

## 🔧 Configuration

### API Key Setup

**Option 1: Direct in code** (for development)
```dart
// lib/services/claude_service.dart
static const String _apiKey = 'sk-ant-api03-YOUR-KEY';
```

**Option 2: Environment variable** (for production)
```dart
// lib/services/claude_service.dart
static const String _apiKey = String.fromEnvironment('CLAUDE_API_KEY');
```

Build with environment:
```bash
flutter build web --dart-define=CLAUDE_API_KEY=sk-ant-api03-YOUR-KEY
```

### Cost Considerations

Claude API pricing (~$0.05-0.10 per analysis):
- Input: ~5,000 tokens (document + prompts)
- Output: ~3,000 tokens (all responses)

Check pricing: https://www.anthropic.com/pricing

## 📖 Usage

### 1. Upload Document
- Click the upload zone or drag & drop
- Supported formats: PDF, DOCX, TXT
- Maximum size: 10MB

### 2. Wait for Analysis
- Processing takes ~2-3 minutes (5 AI analyses)
- Progress logged in console
- Do not close the app during analysis

### 3. View Results
- Summary cards with key metrics
- Detailed requirements breakdown
- Tech stack recommendations
- Team composition and profiles

### 4. Download Reports
- **PDF Report**: Professional formatted document
- **JSON Export**: Raw data for integration

## 🎯 Analysis Flow

The app performs **5 sequential AI analyses** using Claude API:

1. **Requirements Extraction** - Parses document, extracts functional & non-functional requirements
2. **Tech Stack Suggestion** - Recommends optimal technologies based on requirements
3. **Estimates Calculation** - Calculates story points, hours, complexity
4. **Costs Calculation** - Estimates budget, man-days, team composition
5. **Team Profiles Definition** - Defines required roles, skills, seniority

Each analysis takes ~30-40 seconds, total: **~2-3 minutes**

See `SETUP_CLAUDE_API.md` for detailed configuration.

## 🐛 Troubleshooting

### Common Issues

**"Failed to extract text from PDF":**
- PDF may be scanned (image-based) without extractable text
- Try with a text PDF or .txt file

**"Claude API error: 401":**
- API key is invalid or missing
- Check `lib/services/claude_service.dart` line 9
- Verify key copied correctly from Anthropic Console

**"Claude API error: 429":**
- Rate limit exceeded
- Wait a few minutes and try again
- Check your API usage at console.anthropic.com

**"Request timeout":**
- Slow internet connection
- Increase timeout in `claude_service.dart:51`
- Try again with smaller document

**PDF generation fails:**
- Check console for errors
- Try different browser
- Report issue with details

## 📊 Performance

| Operation | Time |
|-----------|------|
| Document Upload | < 1s |
| Text Extraction (PDF) | 1-3s |
| Requirements Analysis | ~30s |
| Tech Stack Suggestion | ~30s |
| Estimates Calculation | ~40s |
| Costs Calculation | ~30s |
| Team Profiles Definition | ~30s |
| **Total Analysis** | **~2-3 min** |
| PDF Generation | 2-5s |
| JSON Export | < 1s |

## 🔐 Security

- Files processed in memory, not stored anywhere
- No data persistence on client side
- Secure HTTPS communication with Claude API
- API key stored locally (don't commit to git!)
- No backend = no server-side vulnerabilities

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
- [Claude API Docs](https://docs.anthropic.com/)
- [Syncfusion PDF](https://help.syncfusion.com/flutter/pdf/overview)
- **Setup Guide**: See `SETUP_CLAUDE_API.md`

---

**Made with ❤️ using Flutter & AI**
