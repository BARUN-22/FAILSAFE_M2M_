import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

class MqttService {

  static final MqttServerClient client =
  MqttServerClient(

    'broker.hivemq.com',
    '',
  );

  static Future<void> connect() async {

    client.port = 1883;

    client.keepAlivePeriod = 20;

    client.logging(on: true);

    client.setProtocolV311();

    client.onConnected = () {

      print("MQTT Connected");
    };

    client.onDisconnected = () {

      print("MQTT Disconnected");
    };

    final connMessage =
    MqttConnectMessage()

        .withClientIdentifier(

        'failsafe_${DateTime.now().millisecondsSinceEpoch}')

        .startClean();

    client.connectionMessage =
        connMessage;

    try {

      await client.connect();

      print("Connected to Broker");

      client.subscribe(

        'failsafe/sos',

        MqttQos.atLeastOnce,
      );

      client.updates!.listen(

              (List<MqttReceivedMessage<MqttMessage>> c) {

            final recMess =
            c[0].payload
            as MqttPublishMessage;

            final message =
            MqttPublishPayload
                .bytesToStringAsString(

              recMess.payload.message,
            );

            print(
                "Received Message: $message");
          });

    } catch (e) {

      print("MQTT ERROR: $e");

      client.disconnect();
    }
  }

  static void sendSOS(
      String msg,
      ) {

    final builder =
    MqttClientPayloadBuilder();

    builder.addString(msg);

    client.publishMessage(

      'failsafe/sos',

      MqttQos.atLeastOnce,

      builder.payload!,
    );

    print("SOS SENT: $msg");
  }
}