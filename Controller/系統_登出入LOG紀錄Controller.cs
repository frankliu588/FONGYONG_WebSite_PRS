using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using PRSDataFactory;

namespace Controller
{
    public class SysLoginLog_Controller
    {
        public static int Add(系統_登出入LOG紀錄 obj)
        {
            PRSEntities entity = new PRSEntities();
            obj.登入時間 = DateTime.Now;
            entity.系統_登出入LOG紀錄.AddObject(obj);
            entity.SaveChanges();
            return obj.主鍵;
        }

        public static void Log_Add(string 登入帳號, string 登入類型, string 登入IP)
        {
            try
            {
                PRSEntities entities = new PRSEntities();
                系統_登出入LOG紀錄 obj = new 系統_登出入LOG紀錄();
                obj.登入帳號 = 登入帳號 ?? "";
                obj.登入類型 = 登入類型 ?? "";
                obj.登入IP = 登入IP ?? "";
                obj.登入時間 = DateTime.Now;
                entities.系統_登出入LOG紀錄.AddObject(obj);
                entities.SaveChanges();
            }
            catch (Exception ex)
            {
                string whp = ex.Message;
            }
        }
    }
}
