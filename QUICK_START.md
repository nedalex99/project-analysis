# ⚡ Quick Start Guide

Get the AI Project Analysis app running in **2 minutes**! (No n8n needed!)

## 🎯 Step 1: Get Claude API Key (1 minute)

1. Go to: https://console.anthropic.com/
2. Create account or Login
3. API Keys → Create Key
4. Copy the key (starts with `sk-ant-api03-...`)

## 🔧 Step 2: Configure API Key (30 seconds)

1. Open `lib/services/claude_service.dart`
2. Find line 9:
```dart
static const String _apiKey = 'YOUR_CLAUDE_API_KEY_HERE';
```
3. Replace with your actual key:
```dart
static const String _apiKey = 'sk-ant-api03-YOUR-KEY-HERE';
```

⚠️ **Don't commit this to git!**

## 🏃 Step 3: Install & Run (30 seconds)

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run

# Or for web
flutter run -d chrome
```

## 📱 Step 4: Test the App

1. Upload a document (PDF or TXT with project requirements)
2. Wait **~2-3 minutes** (5 AI analyses running)
3. View complete analysis results!
4. Export to PDF if needed

## ✅ Verification Checklist

- [ ] Claude API key configured
- [ ] Flutter dependencies installed (`flutter pub get`)
- [ ] App runs without errors
- [ ] Can upload documents
- [ ] Analysis completes (check console logs)
- [ ] Can view and export results

## 🐛 Quick Troubleshooting

**"Failed to extract text from PDF":**
- PDF is scanned (image-based)
- Try with text PDF or .txt file

**"Claude API error: 401":**
- API key invalid/missing
- Check `lib/services/claude_service.dart` line 9

**"Claude API error: 429":**
- Rate limit exceeded
- Wait a few minutes and try again

**Analysis takes too long:**
- Normal! Each analysis takes ~30-40 seconds
- Total: ~2-3 minutes for complete analysis
- Check console logs for progress

**App won't start:**
```bash
flutter clean
flutter pub get
flutter run
```

## 💰 Cost Info

Per analysis: **~$0.05-0.10** (5-10 cents)
- Uses ~8,000 tokens total
- Check pricing: https://www.anthropic.com/pricing

## 📚 More Info

- **Detailed setup**: `SETUP_CLAUDE_API.md`
- **Full docs**: `README.md`
- **API examples**: `API_EXAMPLES.md`

## 🆘 Need Help?

1. Check console logs (F12 in browser)
2. See `SETUP_CLAUDE_API.md` for detailed troubleshooting
3. Open an issue on GitHub

---

**🎉 Gata! Ai eliminat n8n complet! Totul merge direct cu Claude API!**
