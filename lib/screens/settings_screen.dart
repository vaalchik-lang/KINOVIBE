import 'package:flutter/material.dart';
import '../services/key_storage.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _geminiKeysController = TextEditingController();
  final _pcIpController = TextEditingController();
  final _pcUsernameController = TextEditingController();
  final _pcPasswordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final geminiKeys = await KeyStorage.getGeminiKeys();
    final pcConfig = await KeyStorage.getPcConfig();
    setState(() {
      if (geminiKeys.isNotEmpty) _geminiKeysController.text = geminiKeys.join(',');
      if (pcConfig['ip'] != null) _pcIpController.text = pcConfig['ip']!;
      if (pcConfig['username'] != null) _pcUsernameController.text = pcConfig['username']!;
      if (pcConfig['password'] != null) _pcPasswordController.text = pcConfig['password']!;
    });
  }

  Future<void> _saveGeminiKeys() async {
    final text = _geminiKeysController.text.trim();
    if (text.isEmpty) return;
    final keys = text.split(',').map((k) => k.trim()).toList();
    await KeyStorage.saveGeminiKeys(keys);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Сохранено ${keys.length} ключей')),
    );
  }

  Future<void> _savePcConfig() async {
    final ip = _pcIpController.text.trim();
    final username = _pcUsernameController.text.trim();
    final password = _pcPasswordController.text.trim();
    if (ip.isEmpty) return;
    await KeyStorage.savePcConfig(ip, username, password);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Настройки компьютера сохранены')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('⚙️ Настройки')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('API Gemini', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _geminiKeysController,
                    decoration: const InputDecoration(
                      hintText: 'AIzaSy...,AIzaSy...',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _saveGeminiKeys,
                    child: const Text('Сохранить ключи'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Компьютер отца', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _pcIpController,
                    decoration: const InputDecoration(labelText: 'IP адрес', hintText: '192.168.0.7'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _pcUsernameController,
                    decoration: const InputDecoration(labelText: 'Имя пользователя', hintText: 'user'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _pcPasswordController,
                    decoration: const InputDecoration(labelText: 'Пароль'),
                    obscureText: true,
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _savePcConfig,
                    child: const Text('Сохранить настройки'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
