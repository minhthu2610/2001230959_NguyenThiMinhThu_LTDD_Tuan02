abstract class PhongThue {
  String maPhong;
  int soNguoi;
  int soDien;
  int soNuoc;
  PhongThue(this.maPhong, this.soNguoi, this.soDien, this.soNuoc);
  int tinhTien();
  void hienThi() {
    print('Mã: $maPhong | Người: $soNguoi | Điện: $soDien | Nước: $soNuoc');
  }
}

class PhongA extends PhongThue {
  int soNguoiThan;
  PhongA(String ma, int nguoi, int dien, int nuoc, this.soNguoiThan)
    : super(ma, nguoi, dien, nuoc);
  @override
  int tinhTien() {
    return 1400 + 2 * soDien + 8 * soNuoc + 50 * soNguoiThan;
  }
}

class PhongB extends PhongThue {
  int giatUi;
  int soMay;
  PhongB(String ma, int nguoi, int dien, int nuoc, this.giatUi, this.soMay)
    : super(ma, nguoi, dien, nuoc);
  @override
  int tinhTien() {
    return 2000 + 2 * soDien + 8 * soNuoc + giatUi * 5 + soMay * 100;
  }
}
