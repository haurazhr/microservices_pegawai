// To parse this JSON data, do
//
//     final modelGetPegawai = modelGetPegawaiFromJson(jsonString);

import 'dart:convert';

ModelGetPegawai modelGetPegawaiFromJson(String str) => ModelGetPegawai.fromJson(json.decode(str));

String modelGetPegawaiToJson(ModelGetPegawai data) => json.encode(data.toJson());

class ModelGetPegawai {
  bool isSuccess;
  String message;
  List<Datum> data;

  ModelGetPegawai({
    required this.isSuccess,
    required this.message,
    required this.data,
  });

  factory ModelGetPegawai.fromJson(Map<String, dynamic> json) => ModelGetPegawai(
    isSuccess: json["isSuccess"],
    message: json["message"],
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "isSuccess": isSuccess,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  String id;
  String kodePegawai;
  String nama;
  String jenisKelamin;
  String alamat;
  String noHp;
  String jabatan;

  Datum({
    required this.id,
    required this.kodePegawai,
    required this.nama,
    required this.jenisKelamin,
    required this.alamat,
    required this.noHp,
    required this.jabatan,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    kodePegawai: json["kode_pegawai"],
    nama: json["nama"],
    jenisKelamin: json["jenis_kelamin"],
    alamat: json["alamat"],
    noHp: json["no_hp"],
    jabatan: json["jabatan"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "kode_pegawai": kodePegawai,
    "nama": nama,
    "jenis_kelamin": jenisKelamin,
    "alamat": alamat,
    "no_hp": noHp,
    "jabatan": jabatan,
  };
}
