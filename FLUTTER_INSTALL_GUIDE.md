# Flutter Installation Guide for Windows

## Quick Installation Steps

### Method 1: Manual Download (Recommended)

1. **Download Flutter SDK**
   - Go to: https://flutter.dev/docs/get-started/install/windows
   - Click "Flutter SDK" to download the zip file
   - Extract to `C:\flutter`

2. **Add Flutter to PATH**
   - Open System Properties (Win + Pause)
   - Click "Environment Variables"
   - Under "User variables", find "Path" and click "Edit"
   - Click "New" and add: `C:\flutter\bin`
   - Click "OK" on all dialogs

3. **Restart your terminal/PowerShell**

4. **Verify Installation**
   ```bash
   flutter --version
   ```

### Method 2: Using Chocolatey (if installed)

```bash
choco install flutter
```

### Method 3: Using Scoop (if installed)

```bash
scoop install flutter
```

## After Installation

1. **Run Flutter Doctor**
   ```bash
   flutter doctor
   ```

2. **Install Missing Dependencies**
   - Follow the instructions from `flutter doctor`
   - Install Android Studio if needed
   - Set up Android emulator

3. **Run Your App**
   ```bash
   cd tazaj_app
   flutter pub get
   flutter run
   ```

## Troubleshooting

### Flutter not found
- Make sure Flutter is in your PATH
- Restart your terminal after adding to PATH
- Try running: `C:\flutter\bin\flutter.bat --version`

### Permission Issues
- Run PowerShell as Administrator
- Check Windows Defender/Firewall settings

### Network Issues
- Use a VPN if needed
- Try downloading from a different network

## Alternative: Use Flutter Online

If you can't install Flutter locally, you can use:
- **DartPad**: https://dartpad.dev/ (for simple Flutter code)
- **GitHub Codespaces**: For full development environment

## Next Steps

Once Flutter is installed:
1. Run `flutter doctor` to check your setup
2. Install any missing tools (Android Studio, VS Code, etc.)
3. Set up an emulator or connect a physical device
4. Run your Tazaj app with `flutter run`

For more help: https://flutter.dev/docs/get-started/install/windows 