part of 'default.dart';

class ListEverythingVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListEverythingVariablesBuilder(this._dataConnect, );
  Deserializer<ListEverythingData> dataDeserializer = (dynamic json)  => ListEverythingData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListEverythingData, void>> execute() {
    return ref().execute();
  }

  QueryRef<ListEverythingData, void> ref() {
    
    return _dataConnect.query("ListEverything", dataDeserializer, emptySerializer, null);
  }
}

class ListEverythingUsers {
  String id;
  String name;
  Timestamp createdAt;
  ListEverythingUsers.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  createdAt = Timestamp.fromJson(json['createdAt']);

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['createdAt'] = createdAt.toJson();
    return json;
  }

  ListEverythingUsers({
    required this.id,
    required this.name,
    required this.createdAt,
  });
}

class ListEverythingData {
  List<ListEverythingUsers> users;
  ListEverythingData.fromJson(dynamic json):
  
  users = (json['users'] as List<dynamic>)
        .map((e) => ListEverythingUsers.fromJson(e))
        .toList();

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['users'] = users.map((e) => e.toJson()).toList();
    return json;
  }

  ListEverythingData({
    required this.users,
  });
}

