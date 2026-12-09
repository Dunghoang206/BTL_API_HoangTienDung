namespace Model
{
    public class HocSinhLopModel
    {
        public string? MaHS { get; set; }
        public Guid MaLop { get; set }
        public string? MaNamHoc { get; set; }
        public DateTime NgayVaoLop { get; set; }
        public DateTime? NgayRoiLop { get; set; }
    }
}