import '../../../../domain/entities/employee_entity.dart';

class Employee extends EmployeeEntity {
  const Employee({
    super.image,
    super.active,
    super.blocked,
    super.branchIdFk,
    super.branchName,
    super.gender,
    super.imgPath,
    super.mCode,
    super.memId,
    super.phone,
    super.name,
    super.barcodePath,
  });

  factory Employee.fromJson(Map<String, dynamic> json) => Employee(
        image: json['m_image']?.toString(),
        active: json['active']?.toString(),
        blocked: json['blocked']?.toString(),
        branchIdFk: json['branch_id_fk']?.toString(),
        branchName: json['branch_name']?.toString(),
        gender: json['gender']?.toString(),
        imgPath: json['img_path']?.toString(),
        mCode: json['m_code']?.toString(),
        memId: json['id']?.toString(),
        phone: json['m_tel']?.toString(),
        name: json['m_name']?.toString(),
        barcodePath: json['barcode_path']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        'm_image': image,
        'active': active,
        'blocked': blocked,
        'branch_id_fk': branchIdFk,
        'branch_name': branchName,
        'gender': gender,
        'img_path': imgPath,
        'm_code': mCode,
        'id': memId,
        'm_tel': phone,
        'm_name': name,
        'barcode_path': barcodePath
      };
}
