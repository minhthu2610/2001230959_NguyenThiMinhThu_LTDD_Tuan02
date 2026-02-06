import 'dart:io';
import 'package:bttl01/bttl01.dart';
import 'package:xml/xml.dart';

List<PhongThue> docXML(String path) {
  List<PhongThue> ds = [];

  final xmlString = File(path).readAsStringSync();
  final document = XmlDocument.parse(xmlString);
  final phongList = document.findAllElements('phong');

  for (var p in phongList) {
    final type = p.getAttribute('type');
    final ma = p.findElements('ma').single.innerText;
    final soNguoi = int.parse(p.findElements('songuoi').single.innerText);
    final soDien = int.parse(p.findElements('sodien').single.innerText);
    final soNuoc = int.parse(p.findElements('sonuoc').single.innerText);

    if (type == 'A') {
      final soNguoiThan = int.parse(
        p.findElements('songuoithan').single.innerText,
      );
      ds.add(PhongA(ma, soNguoi, soDien, soNuoc, soNguoiThan));
    } else {
      final giatUi = int.parse(p.findElements('giatui').single.innerText);
      final soMay = int.parse(p.findElements('somay').single.innerText);
      ds.add(PhongB(ma, soNguoi, soDien, soNuoc, giatUi, soMay));
    }
  }
  return ds;
}

void main() {
  var ds = docXML('bin/phongthue.xml');

  print('--- DANH SÁCH PHÒNG ---');
  ds.forEach((p) => p.hienThi());

  print('\n--- PHÒNG > 2 NGƯỜI ---');
  ds.where((p) => p.soNguoi > 2).forEach((p) => p.hienThi());

  print('\n--- TỔNG TIỀN ---');
  int tongTien = ds.fold(0, (s, p) => s + p.tinhTien());
  print('$tongTien');

  print('\n--- SẮP XẾP GIẢM DẦN THEO ĐIỆN ---');
  ds.sort((a, b) => b.soDien.compareTo(a.soDien));
  ds.forEach((p) => p.hienThi());

  print('\n--- PHÒNG LOẠI A ---');
  ds.where((p) => p is PhongA).forEach((p) => p.hienThi());
}
