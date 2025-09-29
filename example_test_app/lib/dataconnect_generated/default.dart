library dataconnect_generated;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'dart:convert';

part 'create_user.dart';

part 'list_everything.dart';







class DefaultConnector {
  
  
  CreateUserVariablesBuilder createUser ({required String name, required Timestamp createdAt, }) {
    return CreateUserVariablesBuilder(dataConnect, name: name,createdAt: createdAt,);
  }
  
  
  ListEverythingVariablesBuilder listEverything () {
    return ListEverythingVariablesBuilder(dataConnect, );
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'us-central1',
    'default',
    'test-dc-2',
  );

  DefaultConnector({required this.dataConnect});
  static DefaultConnector get instance {
    return DefaultConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}

