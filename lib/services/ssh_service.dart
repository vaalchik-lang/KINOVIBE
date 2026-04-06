import 'package:dartssh2/dartssh2.dart';

class SSHService {
  final String ip;
  final String username;
  final String password;

  SSHService({required this.ip, required this.username, required this.password});

  Future<void> launchMovie(String moviePath) async {
    final socket = await SSHSocket.connect(ip, 22);
    final client = SSHClient(
      socket,
      username: username,
      onPassword: () => password,
    );
    final command = 'schtasks /run /tn "RunGuiApp" /tr "powershell.exe -Command Start-Process \'$moviePath\'"';
    await client.execute(command);
    await client.close();
  }
}
