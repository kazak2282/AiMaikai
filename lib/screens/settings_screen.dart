import 'package:flutter/material.dart';

enum AppLanguage { kaz, rus, eng }

class SettingScreen extends StatefulWidget {
  const SettingScreen({Key? key}) : super(key: key);
  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  AppLanguage selectedLanguage = AppLanguage.rus;
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Настройки")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Переключатель уведомлений
            SwitchListTile(
              title: const Text("Включить уведомления"),
              value: notifications,
              onChanged: (val) {
                setState(() {
                  notifications = val;
                });
              },
            ),
            const SizedBox(height: 20),
            // Выбор языка
            const Text("Язык приложения:", style: TextStyle(fontWeight: FontWeight.bold)),
            RadioListTile<AppLanguage>(
              title: const Text("Қазақша"),
              value: AppLanguage.kaz,
              groupValue: selectedLanguage,
              onChanged: (val) {
                setState(() {
                  selectedLanguage = val!;
                });
              },
            ),
            RadioListTile<AppLanguage>(
              title: const Text("Русский"),
              value: AppLanguage.rus,
              groupValue: selectedLanguage,
              onChanged: (val) {
                setState(() {
                  selectedLanguage = val!;
                });
              },
            ),
            RadioListTile<AppLanguage>(
              title: const Text("English"),
              value: AppLanguage.eng,
              groupValue: selectedLanguage,
              onChanged: (val) {
                setState(() {
                  selectedLanguage = val!;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Настройки сохранены!")),
                );
              },
              child: const Text("Сохранить"),
            ),
          ],
        ),
      ),
    );
  }
}
