import 'package:bttl01/btvn01.dart';
import 'dart:io';

void main() {
  QuanLyHoaDon ql = QuanLyHoaDon();
  HoaDon hd1 = HoaDonCaNhan();
  hd1.nhap();
  ql.them(hd1);
  HoaDon hd2 = HoaDonCongTy();
  hd2.nhap();
  ql.them(hd2);
  print('==========DANH SÁCH HÓA ĐƠN==========');
  ql.xuat();
  print('Tổng thành tiền: ${ql.tongThanhTien()}');
  print('Tổng trợ giá: ${ql.tongTroGia()}');
  print('Tổng chiết khấu KH công ty: ${ql.tongChietKhauCongTy()}');

  ql.sapXep();
  print('\nSau sắp xếp:');
  ql.xuat();

  stdout.write('Nhập mã KH cần tìm: ');
  String ma = stdin.readLineSync()!;
  ql.timTheoMa(ma);
}
