# ⚡ Quick Start Guide

Get the AI Project Analysis app running in 5 minutes!

## 🚀 Step 1: Setup Flutter Project

```bash
# Navigate to project directory
cd project-analysis

# Install dependencies
flutter pub get

# Verify everything works
flutter doctor
```

## 🔧 Step 2: Configure N8N Webhook

1. Open `lib/services/analysis_service.dart`
2. Find line 8:
```dart
static const String _webhookUrl = 'https://nedalex99.app.n8n.cloud/webhook-test/analyze-project';
```
3. Replace with your N8N webhook URL (if different)

## 🏃 Step 3: Run the App

```bash
# For development
flutter run -d chrome

# For production build
flutter build web
```

## 📱 Step 4: Test the App

1. Open http://localhost:XXXX in your browser
2. Upload a sample document (PDF, DOCX, or TXT)
3. Wait 30-60 seconds for analysis
4. View results and download PDF/JSON

## 🎯 N8N Setup (If Not Already Configured)

1. **Import Workflow**
   ```bash
   # File: project_analyzer_workflow.json
   # Import in N8N: Workflows → Import from File
   ```

2. **Configure Claude API**
   - Add Anthropic credentials in N8N
   - API Key from: https://console.anthropic.com/

3. **Activate Workflow**
   - Toggle "Active" switch ON
   - Copy webhook URL

## ✅ Verification Checklist

- [ ] Flutter dependencies installed
- [ ] N8N webhook URL configured
- [ ] App runs without errors
- [ ] Can upload documents
- [ ] Analysis completes successfully
- [ ] Can download PDF reports

## 🐛 Quick Troubleshooting

**App won't start:**
```bash
flutter clean
flutter pub get
flutter run -d chrome
```

**Upload fails:**
- Check file size (<10MB)
- Try different file format
- Check browser console (F12)

**Analysis hangs:**
- Verify N8N workflow is active
- Check Claude API credits
- Test N8N webhook directly

## 📚 Next Steps

- Read full `README.md` for detailed docs
- Check `N8N_WORKFLOW_RECAP.md` for workflow details
- See `API_EXAMPLES.md` for API reference

## 🆘 Need Help?

- Check the logs in browser console (F12)
- Review N8N workflow execution logs
- Open an issue on GitHub

---

**Ready to analyze projects! 🎉**
