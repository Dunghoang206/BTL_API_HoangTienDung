namespace Model
{
    public class LichHocModel
    {
        public int MaLichHoc { get; set; }
        public Guid MaLop { get; set; }
        public string? MaMonHoc { get; set; }
        public string? MaGiaoVien { get; set; }
        public int Thu { get; set; }
        public int TietHoc { get; set; }
        public TimeSpan GioBatDau { get; set; }
        public TimeSpan GioKetThuc { get; set; }
        public string? GhiChu { get; set; }
    }
}
