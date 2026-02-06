import 'dart:io';

abstract class HoaDon {
  String maKH;
  String tenKH;
  int soLuong;
  double giaBan;
  HoaDon() : maKH = '', tenKH = '', soLuong = 0, giaBan = 0;
  HoaDon.full(this.maKH, this.tenKH, this.soLuong, this.giaBan) {
    _validate();
  }
  void _validate() {
    if (!RegExp(r'^KH\d{4}$').hasMatch(maKH)) {
      throw Exception('Mã khách hàng sai định dạng!');
    }
    if (soLuong <= 0 || giaBan <= 0) {
      throw Exception('Số lượng và giá bán phải >0');
    }
    if (tenKH.trim().isEmpty) {
      throw Exception('Tên khách hàng không được rỗng!');
    }
  }

  double get thanhTienGoc => soLuong * giaBan;
  double get vat => thanhTienGoc * 0.1;
  double tinhChietKhau();
  double tinhTroGia();
  double get thanhTien => thanhTienGoc - tinhChietKhau() - tinhTroGia() + vat;
  void nhap() {
    stdout.write('Mã KH: ');
    maKH = stdin.readLineSync()!;
    stdout.write('Tên KH: ');
    tenKH = stdin.readLineSync()!;
    stdout.write('Số lượng: ');
    soLuong = int.parse(stdin.readLineSync()!);
    stdout.write('Giá bán: ');
    giaBan = double.parse(stdin.readLineSync()!);
    _validate();
  }

  void xuat() {
    print('Mã KH: $maKH');
    print('Tên KH: $tenKH');
    print('Số lượng: $soLuong');
    print('Giá bán: $giaBan');
    print('Chiết khấu: ${tinhChietKhau()}');
    print('Trợ giá: ${tinhTroGia()}');
    print('Thành tiền: $thanhTien');
  }
}

class HoaDonCaNhan extends HoaDon {
  double khoangCach;
  HoaDonCaNhan() : khoangCach = 0;
  HoaDonCaNhan.full(
    super.maKH,
    super.tenKH,
    super.soLuong,
    super.giaBan,
    this.khoangCach,
  ) : super.full();
  @override
  double tinhChietKhau() {
    double ck = 0;
    if (soLuong >= 3) {
      ck += soLuong * giaBan * 0.05;
    }
    if (khoangCach < 10) {
      ck += soLuong * 50000;
    }
    return ck;
  }

  @override
  double tinhTroGia() {
    double tg = soLuong * giaBan * 0.02;
    if (soLuong > 2) tg += 100000;
    return tg;
  }

  @override
  void nhap() {
    super.nhap();
    stdout.write('Khoảng cách giao hàng(km): ');
    khoangCach = double.parse(stdin.readLineSync()!);
  }
}

class HoaDonDaiLyCap1 extends HoaDon {
  int soNamHopTac;
  HoaDonDaiLyCap1() : soNamHopTac = 0;
  HoaDonDaiLyCap1.full(
    super.maKH,
    super.tenKH,
    super.soLuong,
    super.giaBan,
    this.soNamHopTac,
  ) : super.full();
  @override
  double tinhChietKhau() {
    double tyLe = 0.3;
    if (soNamHopTac > 5) {
      tyLe += (soNamHopTac - 5) * 0.01;
    }
    if (tyLe > 0.35) tyLe - 0.35;
    return thanhTienGoc * tyLe;
  }

  @override
  double tinhTroGia() => 0;
  @override
  void nhap() {
    super.nhap();
    stdout.write('Số năm hợp tác: ');
    soNamHopTac = int.parse(stdin.readLineSync()!);
  }
}

class HoaDonCongTy extends HoaDon {
  int soNhanVien;
  HoaDonCongTy() : soNhanVien = 0;
  HoaDonCongTy.full(
    super.maKH,
    super.tenKH,
    super.soLuong,
    super.giaBan,
    this.soNhanVien,
  ) : super.full();
  @override
  double tinhChietKhau() {
    if (soNhanVien > 5000) return thanhTienGoc * 0.07;
    if (soNhanVien > 1000) return thanhTienGoc * 0.05;
    return 0;
  }

  @override
  double tinhTroGia() => soLuong * 120000;
  @override
  void nhap() {
    super.nhap();
    stdout.write('Số nhân viên: ');
    soNhanVien = int.parse(stdin.readLineSync()!);
  }
}

class QuanLyHoaDon {
  List<HoaDon> ds = [];
  void them(HoaDon hd) => ds.add(hd);
  void xuat() {
    for (var hd in ds) {
      hd.xuat();
      print('--------------');
    }
  }

  double tongThanhTien() => ds.fold(0, (sum, hd) => sum + hd.thanhTien);
  double tongTroGia() => ds.fold(0, (sum, hd) => sum + hd.tinhTroGia());
  HoaDon? muaNhieuNhat() {
    if (ds.isEmpty) return null;
    return ds.reduce((a, b) => a.soLuong > b.soLuong ? a : b);
  }

  double tongChietKhauCongTy() {
    return ds.whereType<HoaDonCongTy>().fold(
      0,
      (sum, hd) => sum + hd.tinhChietKhau(),
    );
  }

  void sapXep() {
    ds.sort((a, b) {
      if (a.soLuong != b.soLuong) {
        return a.soLuong.compareTo(b.soLuong);
      }
      return b.thanhTien.compareTo(a.thanhTien);
    });
  }

  void timTheoMa(String ma) {
    var kq = ds.where((hd) => hd.maKH == ma).toList();
    if (kq.isEmpty) {
      print('Khách hàng lạ');
    } else {
      for (var hd in kq) {
        hd.xuat();
      }
    }
  }
}
