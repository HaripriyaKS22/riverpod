import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
//provider for websocket connection
final websocketprovider = Provider<WebSocketChannel>((ref){
    final wehsockat = IOWebSocketChannel.connect("wss://stream.binance.com:9443/ws/btcusdt@trade");
    return wehsockat;
});
//stream provider
final socketprovider = StreamProvider((ref){
    final websocket = ref.watch(websocketprovider);
    return websocket.stream.map((event){
        final data = json.decode(event);
        return data;
    });
});

final kks= StreamProvider((ref){
  final data = ref.watch(websocketprovider);
  return data.stream.map((event){});

});