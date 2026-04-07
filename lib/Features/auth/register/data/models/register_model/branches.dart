import 'package:gyms/features/auth/register/domain/entities/branches_entity.dart';

typedef TypeBranchesList = List<TypesEntity>?;

class Types extends TypesEntity {
  const Types({
    super.branchId,
    super.branchName,
    super.fromId,
  });

  factory Types.fromJson(Map<String, dynamic> json) => Types(
        branchId: json['branch_id']?.toString(),
        branchName: json['branch_name']?.toString(),
        fromId: json['from_id']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        'branch_id': branchId,
        'branch_name': branchName,
        'from_id': fromId,
      };
}
