import '../../../domain/entities/my_subscribtions_entity.dart';

typedef AllSubscribtionsList = List<MySubscribtionsEntity>?;

class MySubscribtions extends MySubscribtionsEntity {
  const MySubscribtions({
    super.subsId,
    super.captainName,
    super.fromDateAr,
    super.haveEgraaStop,
    super.memIdFk,
    super.stopFromAr,
    super.stopToAr,
    super.price,
    super.subsName,
    super.subscriptionTypeFk,
    super.toDateAr,
    super.details,
  });

  static String? _parseDate(dynamic value) {
    if (value == null) return null;
    if (value is String) return value;
    if (value is int && value > 0) {
      return DateTime.fromMillisecondsSinceEpoch(value * 1000).toString().substring(0, 10);
    }
    return value.toString();
  }

  factory MySubscribtions.fromJson(Map<String, dynamic> json) =>
      MySubscribtions(
        subsId: json["subs_id"]?.toString() ?? json["id"]?.toString(),
        captainName: json["captain_name"]?.toString(),
        fromDateAr: _parseDate(json["from_date_ar"] ?? json["from_date"]),
        haveEgraaStop: json["have_egraa_stop"]?.toString(),
        memIdFk: json["mem_id_fk"]?.toString() ?? json["member_code"]?.toString(),
        stopFromAr: _parseDate(json["stop_from_ar"]),
        stopToAr: _parseDate(json["stop_to_ar"]),
        price: json["price"]?.toString(),
        subsName: json["subs_name"]?.toString() ?? "اشتراك",
        subscriptionTypeFk: json["subscription_type_fk"]?.toString() ?? json["subscription_type"]?.toString(),
        toDateAr: _parseDate(json["to_date_ar"] ?? json["to_date"]),
        details: json["details"]?.toString(),
      );

  Map<String, dynamic> toJson() => {
        "subs_id": subsId,
        "captain_name": captainName,
        "from_date_ar": fromDateAr,
        "have_egraa_stop": haveEgraaStop,
        "mem_id_fk": memIdFk,
        "stop_from_ar": stopFromAr,
        "stop_to_ar": stopToAr,
        "price": price,
        "subs_name": subsName,
        "subscription_type_fk": subscriptionTypeFk,
        "to_date_ar": toDateAr,
        "details": details
      };
}
