using System;
using Microsoft.AspNetCore.Mvc;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Http;
using BLL.Interfaces;
using Microsoft.Extensions.Configuration;
using Model;

namespace SchoolManagement.API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class GiaoVienController : Controller
    {
        private IGiaoVien _GiaoVien;
        public GiaoVienController(IGiaoVien GiaoVien)
        {
            _GiaoVien = GiaoVien;
        }

        // GET : api/GiaoVien
        [Route("LayDanhSach-GiaoVien")]
        [HttpGet]


        // POST : api/GiaoVien
        [Route("Them-GiaoVien")]
        [HttpPost]
        public IActionResult ThemGiaoVien([FromBody] GiaoVienModel model)
        {
            bool thanhcong = _GiaoVien.Create(model);

            if(!thanhcong)
                return BadRequest("Không thêm được giáo viên");

            return Ok(model);
        }
    }
}