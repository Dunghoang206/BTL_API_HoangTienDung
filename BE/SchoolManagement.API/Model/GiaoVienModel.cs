using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model
{
    public class GiaoVienModel
    {
        public string? MaGiaoVien { get; set; }
        public Guid TaiKhoanID { get; set; }
        public string? HoTen { get; set; }
        public string? DiaChi { get; set; }
        public string? SoDienThoai { get; set; }
        public string? Email { get; set; }
        public DateTime NgaySinh { get; set; }
        public string? GioiTinh { get; set; } 
        public string? ChuyenMon { get; set; }
        public string? TrangThai { get; set; }
    }
}
