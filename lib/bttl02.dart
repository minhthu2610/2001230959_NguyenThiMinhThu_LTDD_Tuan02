import 'dart:io';

abstract class MonHoc {
  String maMH;
  String tenMH;
  int soTC;
  MonHoc(this.maMH, this.tenMH, this.soTC);
  double dTB();
  String diemChu() {
    double dtb = dTB();
    if (dtb >= 8.5) return 'A';
    if (dtb >= 7.0) return 'B';
    if (dtb >= 5.5) return 'C';
    if (dtb >= 4.0) return 'D';
    return 'F';
  }

  void hienThi() {
    print(
      'Mã: $maMH | Tên: $tenMH | Số tín chỉ: $soTC | DTB: ${dTB().toStringAsFixed(2)} | Điểm chữ: ${diemChu()}',
    );
  }
}

class DiemLyThuyet extends MonHoc {
  double diemTieuLuan;
  double diemCuoiKy;
  DiemLyThuyet(
    String ma,
    String ten,
    int soTC,
    this.diemTieuLuan,
    this.diemCuoiKy,
  ) : super(ma, ten, soTC);
  @override
  double dTB() {
    return diemTieuLuan * 0.3 + diemCuoiKy * 0.7;
  }
}

class DiemThucHanh extends MonHoc {
  double diemKT1;
  double diemKT2;
  double diemKT3;
  DiemThucHanh(
    String ma,
    String ten,
    int soTC,
    this.diemKT1,
    this.diemKT2,
    this.diemKT3,
  ) : super(ma, ten, soTC);
  @override
  double dTB() {
    return (diemKT1 + diemKT2 + diemKT3) / 3;
  }
}

class DiemDoAn extends MonHoc {
  double diemGVHD;
  double diemGVPB;
  DiemDoAn(String ma, String ten, int soTC, this.diemGVHD, this.diemGVPB)
    : super(ma, ten, soTC);
  @override
  double dTB() {
    return (diemGVHD + diemGVPB) / 2;
  }
}

MonHoc nhapMotMonHoc() {
  stdout.write('Nhập mã môn: ');
  String ma = stdin.readLineSync()!;

  stdout.write('Nhập tên môn: ');
  String ten = stdin.readLineSync()!;

  stdout.write('Nhập số tín chỉ: ');
  int tc = int.parse(stdin.readLineSync()!);

  print('Chọn loại môn:');
  print('1. Lý thuyết');
  print('2. Thực hành');
  print('3. Đồ án');

  stdout.write('Lựa chọn: ');
  int loai = int.parse(stdin.readLineSync()!);

  switch (loai) {
    case 1:
      stdout.write('Nhập điểm tiểu luận: ');
      double tl = double.parse(stdin.readLineSync()!);
      stdout.write('Nhập điểm cuối kỳ: ');
      double ck = double.parse(stdin.readLineSync()!);
      return DiemLyThuyet(ma, ten, tc, tl, ck);
    case 2:
      stdout.write('Nhập điểm kiểm tra 1: ');
      double d1 = double.parse(stdin.readLineSync()!);
      stdout.write('Nhập điểm kiểm tra 2: ');
      double d2 = double.parse(stdin.readLineSync()!);
      stdout.write('Nhập điểm kiểm tra 3: ');
      double d3 = double.parse(stdin.readLineSync()!);
      return DiemThucHanh(ma, ten, tc, d1, d2, d3);
    case 3:
      stdout.write('Nhập điểm GVHD: ');
      double gvhd = double.parse(stdin.readLineSync()!);
      stdout.write('Nhập điểm GVPB: ');
      double gvpb = double.parse(stdin.readLineSync()!);
      return DiemDoAn(ma, ten, tc, gvhd, gvpb);
    default:
      print('Loại không hợp lệ, nhập lại!');
      return nhapMotMonHoc();
  }
}

void nhapDanhSach(List<MonHoc> ds) {
  stdout.write('Nhập số môn học: ');
  int n = int.parse(stdin.readLineSync()!);
  for (int i = 0; i < n; i++) {
    print('\n--- Nhập môn học thứ ${i + 1} ---');
    MonHoc mh = nhapMotMonHoc();
    ds.add(mh);
  }
}

void xuatDanhSach(List<MonHoc> ds) {
  if (ds.isEmpty) {
    print('Danh sách rỗng');
    return;
  }
  for (var mh in ds) {
    mh.hienThi();
    print('----------------');
  }
}

bool kiemTraTangDanTheoTen(List<MonHoc> ds) {
  for (int i = 0; i < ds.length - 1; i++) {
    if (ds[i].tenMH.compareTo(ds[i + 1].tenMH) > 0) {
      return false;
    }
  }
  return true;
}

void hienMonTinChiMax(List<MonHoc> ds) {
  if (ds.isEmpty) return;
  int maxTC = ds.map((e) => e.soTC).reduce((a, b) => a > b ? a : b);
  print('Môn có số tín chỉ cao nhất:');
  ds.where((e) => e.soTC == maxTC).forEach((e) => e.hienThi());
}

void timMonTheoTen(List<MonHoc> ds) {
  stdout.write('Nhập tên môn cần tìm: ');
  String ten = stdin.readLineSync()!;
  var kq = ds.where((e) => e.tenMH == ten);
  if (kq.isEmpty) {
    print('Không tìm thấy, thêm mới!');
    ds.add(nhapMotMonHoc());
  } else {
    print('Tìm thấy: ');
    kq.forEach((e) => e.hienThi());
  }
}

List<MonHoc> docFile(String path) {
  List<MonHoc> ds = [];
  File file = File(path);
  if (!file.existsSync()) {
    print('Không tìm thấy file!');
    return ds;
  }
  List<String> lines = file.readAsLinesSync();
  for (var line in lines) {
    if (line.trim().isEmpty) continue;
    var parts = line.split('#');
    String loai = parts[0];
    String ma = parts[1];
    String ten = parts[2];
    int soTC = int.parse(parts[3]);

    switch (loai) {
      case 'LT':
        ds.add(
          DiemLyThuyet(
            ma,
            ten,
            soTC,
            double.parse(parts[4]),
            double.parse(parts[5]),
          ),
        );
        break;

      case 'TH':
        ds.add(
          DiemThucHanh(
            ma,
            ten,
            soTC,
            double.parse(parts[4]),
            double.parse(parts[5]),
            double.parse(parts[6]),
          ),
        );
        break;

      case 'DA':
        ds.add(
          DiemDoAn(
            ma,
            ten,
            soTC,
            double.parse(parts[4]),
            double.parse(parts[5]),
          ),
        );
        break;
    }
  }
  return ds;
}

void xuatDSTuFile(List<MonHoc> ds) {
  ds.clear();
  ds.addAll(docFile('monhoc.txt'));
  print('\nDANH SÁCH MÔN HỌC ĐỌC TỪ FILE:');
  xuatDanhSach(ds);
}

double tinhTinChiTB(List<MonHoc> ds) {
  if (ds.isEmpty) return 0;
  int tong = ds.fold(0, (s, e) => s + e.soTC);
  return tong / ds.length;
}
