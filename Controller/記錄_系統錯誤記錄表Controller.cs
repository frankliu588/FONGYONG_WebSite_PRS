using PRSDataFactory;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;


namespace Controller
{
    public class Log_Error_Controller
    {
        public static void Log_Add(string ErrorUnit, string ErrorMsg, string ErrorPosition, string DetailMsg, string OtherMsg)
        {
            try
            {
                PRSEntities entities = new PRSEntities();
                記錄_系統錯誤記錄表 obj = new 記錄_系統錯誤記錄表();
                obj.記錄時間 = DateTime.Now;
                obj.其他備註 = OtherMsg ?? "";
                obj.功能說明 = DetailMsg ?? "";
                obj.錯誤功能 = ErrorUnit ?? "";
                obj.錯誤行數 = ErrorPosition ?? "";
                obj.錯誤訊息 = ErrorMsg ?? "";

                entities.記錄_系統錯誤記錄表.AddObject(obj);
                entities.SaveChanges();
            }
            catch (Exception ex)
            {
                string whp = ex.Message;
            }
        }    
    }
}
