import 'package:cloud_firestore/cloud_firestore.dart';

class CertificateTemplate {
  final String id;
  final String schoolId;
  final String name;
  final String certificateType;
  final String schoolLogo;
  final String schoolName;
  final String affiliationNumber;
  final String address;
  final String contactDetails;
  final String title;
  final String bodyText;
  final String backgroundImage;
  final String watermarkText;
  final bool hasSeal;
  final String sealImage;
  final String signatureImage;
  final String principalName;
  final String footerText;
  final DateTime lastUpdated;

  CertificateTemplate({
    required this.id,
    required this.schoolId,
    required this.name,
    required this.certificateType,
    this.schoolLogo = '',
    this.schoolName = '',
    this.affiliationNumber = '',
    this.address = '',
    this.contactDetails = '',
    this.title = '',
    this.bodyText = '',
    this.backgroundImage = '',
    this.watermarkText = '',
    this.hasSeal = false,
    this.sealImage = '',
    this.signatureImage = '',
    this.principalName = '',
    this.footerText = '',
    required this.lastUpdated,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'name': name,
      'certificateType': certificateType,
      'schoolLogo': schoolLogo,
      'schoolName': schoolName,
      'affiliationNumber': affiliationNumber,
      'address': address,
      'contactDetails': contactDetails,
      'title': title,
      'bodyText': bodyText,
      'backgroundImage': backgroundImage,
      'watermarkText': watermarkText,
      'hasSeal': hasSeal,
      'sealImage': sealImage,
      'signatureImage': signatureImage,
      'principalName': principalName,
      'footerText': footerText,
      'lastUpdated': Timestamp.fromDate(lastUpdated),
    };
  }

  factory CertificateTemplate.fromMap(Map<String, dynamic> map, String docId) {
    return CertificateTemplate(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      name: map['name'] ?? '',
      certificateType: map['certificateType'] ?? '',
      schoolLogo: map['schoolLogo'] ?? '',
      schoolName: map['schoolName'] ?? '',
      affiliationNumber: map['affiliationNumber'] ?? '',
      address: map['address'] ?? '',
      contactDetails: map['contactDetails'] ?? '',
      title: map['title'] ?? '',
      bodyText: map['bodyText'] ?? '',
      backgroundImage: map['backgroundImage'] ?? '',
      watermarkText: map['watermarkText'] ?? '',
      hasSeal: map['hasSeal'] as bool? ?? false,
      sealImage: map['sealImage'] ?? '',
      signatureImage: map['signatureImage'] ?? '',
      principalName: map['principalName'] ?? '',
      footerText: map['footerText'] ?? '',
      lastUpdated: (map['lastUpdated'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  CertificateTemplate copyWith({
    String? id,
    String? schoolId,
    String? name,
    String? certificateType,
    String? schoolLogo,
    String? schoolName,
    String? affiliationNumber,
    String? address,
    String? contactDetails,
    String? title,
    String? bodyText,
    String? backgroundImage,
    String? watermarkText,
    bool? hasSeal,
    String? sealImage,
    String? signatureImage,
    String? principalName,
    String? footerText,
    DateTime? lastUpdated,
  }) {
    return CertificateTemplate(
      id: id ?? this.id,
      schoolId: schoolId ?? this.schoolId,
      name: name ?? this.name,
      certificateType: certificateType ?? this.certificateType,
      schoolLogo: schoolLogo ?? this.schoolLogo,
      schoolName: schoolName ?? this.schoolName,
      affiliationNumber: affiliationNumber ?? this.affiliationNumber,
      address: address ?? this.address,
      contactDetails: contactDetails ?? this.contactDetails,
      title: title ?? this.title,
      bodyText: bodyText ?? this.bodyText,
      backgroundImage: backgroundImage ?? this.backgroundImage,
      watermarkText: watermarkText ?? this.watermarkText,
      hasSeal: hasSeal ?? this.hasSeal,
      sealImage: sealImage ?? this.sealImage,
      signatureImage: signatureImage ?? this.signatureImage,
      principalName: principalName ?? this.principalName,
      footerText: footerText ?? this.footerText,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}
