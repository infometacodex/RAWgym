import 'package:gyms/features/offers/domain/entities/offers_entity.dart';

typedef AllOffersList = List<OffersEntity>?;

class Offers extends OffersEntity {
  const Offers({
    super.offerId,
    super.offerName,
    super.subTitle,
    super.fromDate,
    super.toDate,
    super.offerValue,
    super.status,
    super.offerDetails,
    super.image,
    super.imagePath,
    super.checkFav,
    super.rate,
  });

  factory Offers.fromJson(Map<String, dynamic> json) => Offers(
        offerId: json["offer_id"]?.toString(),
        offerName: json["offer_name"]?.toString(),
        subTitle: json["sub_title"]?.toString(),
        fromDate: json["from_date"]?.toString(),
        toDate: json["to_date"]?.toString(),
        offerValue: json["offer_value"]?.toString(),
        status: json["status"]?.toString(),
        offerDetails: json["offer_details"]?.toString(),
        image: json["image"]?.toString(),
        imagePath: json["image_path"]?.toString(),
        checkFav: json["check_fav"]?.toString(),
        rate: json["rate"]?.toString(),
      );

  Map<String, dynamic> toJson() => {
        "offer_id": offerId,
        "offer_name": offerName,
        "sub_title": subTitle,
        "from_date": fromDate,
        "to_date": toDate,
        "offer_value": offerValue,
        "status": status,
        "offer_details": offerDetails,
        "image": image,
        "image_path": imagePath,
        "check_fav": checkFav,
        "rate": rate,
      };
}
