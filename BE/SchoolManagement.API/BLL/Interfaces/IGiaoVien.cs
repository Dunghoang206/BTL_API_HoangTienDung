using System;
using Model;
using System.Collections.Generic;
using System.Text;

namespace BLL.Interfaces
{
    public partial interface IGiaoVien
    {
        bool Create(GiaoVienModel model);
    }
}
