import 'dart:io';
import 'package:bttl01/bttl02.dart';

void hienMenu() {
  print('\n====== MENU ======');
  print('1. Nhập danh sách môn học');
  print('2. Xuất danh sách môn học');
  print('3. Kiểm tra tăng dần theo tên');
  print('4. Sắp xếp tăng dần theo số tín chỉ');
  print('5. Môn có số tín chỉ cao nhất');
  print('6. Tìm môn theo tên');
  print('7. Đọc danh sách từ file');
  print('8. Tính số tín chỉ trung bình');
  print('0. Thoát');
}

void main() {
  List<MonHoc> ds = [];
  int chon;

  do {
    hienMenu();
    stdout.write('Chọn chức năng: ');
    chon = int.parse(stdin.readLineSync()!);

    switch (chon) {
      case 1:
        nhapDanhSach(ds);
        break;

      case 2:
        xuatDanhSach(ds);
        break;

      case 3:
        print(
          kiemTraTangDanTheoTen(ds)
              ? 'Danh sách tăng dần theo tên'
              : 'Danh sách KHÔNG tăng dần theo tên',
        );
        break;

      case 4:
        ds.sort((a, b) => a.soTC.compareTo(b.soTC));
        print('Đã sắp xếp xong!');
        break;

      case 5:
        hienMonTinChiMax(ds);
        break;

      case 6:
        timMonTheoTen(ds);
        break;
      case 7:
        ds.clear();
        ds.addAll(docFile('bin/monhoc.txt'));
        xuatDanhSach(ds);
        break;
      case 8:
        print('Số tín chỉ trung bình: ${tinhTinChiTB(ds)}');
        break;

      case 0:
        print('Thoát chương trình');
        break;

      default:
        print('Chọn sai!');
    }
  } while (chon != 0);
}
