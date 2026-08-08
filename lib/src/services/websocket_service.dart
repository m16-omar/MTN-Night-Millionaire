import 'package:web_socket_channel/web_socket_channel.dart';
import '../../const/app_constants.dart';

class WebSocketService {
  WebSocketChannel? _channel;

  void connect(String gameId) {
    final uri = Uri.parse('${AppConstants.webSocketUrl}$gameId');
    _channel = WebSocketChannel.connect(uri);
  }

  Stream? get stream => _channel?.stream;

  void send(dynamic data) {
    _channel?.sink.add(data);
  }

  void disconnect() {
    _channel?.sink.close();
    _channel = null;
  }
}
