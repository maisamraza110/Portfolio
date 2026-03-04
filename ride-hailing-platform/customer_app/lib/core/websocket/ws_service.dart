import 'package:web_socket_channel/web_socket_channel.dart';

class WsService {
  WebSocketChannel connectRide(String rideId) => WebSocketChannel.connect(Uri.parse('ws://localhost:8080/ws'));
}
