using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Web.UI.WebControls;
using PRSDataFactory;

namespace Controller
{
    public class RD測試分析結果紀錄表_附件Controller
    {
        public static PRSEntities entity;

        /// <summary>
        /// 新增
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>
        public static int Add(RD測試分析結果紀錄表_附件 obj)
        {
            PRSEntities entity;
            entity = new PRSEntities();
            entity.RD測試分析結果紀錄表_附件.AddObject(obj);
            entity.SaveChanges();

            return obj.主鍵;
        }

        /// <summary>
        /// 新增多筆
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>    
        public static void AddList(List<RD測試分析結果紀錄表_附件> list)
        {
            foreach (RD測試分析結果紀錄表_附件 obj in list)
            {
                Add(obj);
            }
        }

        //刪除
        public static void Del(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.RD測試分析結果紀錄表_附件
                 where c.主鍵 == 主鍵
                 select c;

            foreach (var detail in deleteData)
            {
                entities.RD測試分析結果紀錄表_附件.DeleteObject(detail);
            }
            entities.SaveChanges();
        }

        /// <summary>
        /// 修改
        /// </summary>
        /// <param name="obj"></param>
        public static int Update(PRSEntities entities, RD測試分析結果紀錄表_附件 obj)
        {
            entities.SaveChanges();
            return obj.主鍵;
        }

        //依Id取得
        public static RD測試分析結果紀錄表_附件 GetRD測試分析結果紀錄表_附件(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var result =
                from c in entities.RD測試分析結果紀錄表_附件
                where c.主鍵 == 主鍵
                select c;

            return result.FirstOrDefault();
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static RD測試分析結果紀錄表_附件 Select(int 主鍵)
        {
            entity = new PRSEntities();
            var data = entity.RD測試分析結果紀錄表_附件.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return data != null ? data : null;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static RD測試分析結果紀錄表_附件 SelectBy對應物件名稱(int 分析紀錄表主鍵, string 對應物件名稱)
        {
            entity = new PRSEntities();
            RD測試分析結果紀錄表_附件 Data = entity.RD測試分析結果紀錄表_附件.Where(c => c.分析紀錄表主鍵 == 分析紀錄表主鍵 && c.對應物件名稱 == 對應物件名稱).FirstOrDefault();
            return Data;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static RD測試分析結果紀錄表_附件 SelectBy分析紀錄表主鍵(int 分析紀錄表主鍵)
        {
            entity = new PRSEntities();
            RD測試分析結果紀錄表_附件 Data = entity.RD測試分析結果紀錄表_附件.Where(c => c.分析紀錄表主鍵 == 分析紀錄表主鍵).FirstOrDefault();
            return Data;
        }

        public static IEnumerable<RD測試分析結果紀錄表_附件> SelectListBy分析紀錄表主鍵(int 分析紀錄表主鍵)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.RD測試分析結果紀錄表_附件
                         where n.分析紀錄表主鍵 == 分析紀錄表主鍵
                         select n;
            return result.ToList();
        }
        public static IEnumerable<RD測試分析結果紀錄表_附件> SelectListBy分析紀錄表主鍵(int 分析紀錄表主鍵, string 對應物件名稱)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.RD測試分析結果紀錄表_附件
                         where n.分析紀錄表主鍵 == 分析紀錄表主鍵 && n.對應物件名稱 == 對應物件名稱
                         select n;
            return result.ToList();
        }

        public static string Get實驗編號與檔案名稱(int oid, out string 檔案名稱)
        {
            string 實驗編號 = string.Empty;
            string Get檔案名稱 = string.Empty;
            RD測試分析結果紀錄表_附件 listRealscr = RD測試分析結果紀錄表_附件Controller.Select(oid);
            if (listRealscr != null)
            {
                int 分析紀錄表主鍵 = listRealscr.分析紀錄表主鍵 ?? 0;
                RD測試分析結果紀錄表 checkdata = RD測試分析結果紀錄表Controller.Select(分析紀錄表主鍵);
                if (checkdata != null)
                {
                    //string filename = string.Format("Z:\\{0}\\{1}", checkdata.實驗編號, listRealscr.檔案名稱);
                    Get檔案名稱 = listRealscr.檔案名稱;
                    實驗編號 = checkdata.實驗編號;
                }
            }
            檔案名稱 = Get檔案名稱;
            return 實驗編號;
        }

        public static void AddFileToServer(string Remote_Disk, int oid, FileUpload fu)
        {
            RD測試分析結果紀錄表 checkdata = RD測試分析結果紀錄表Controller.Select(oid);
            if (checkdata != null && !string.IsNullOrEmpty(Remote_Disk) && fu.FileBytes.Length > 0)
            {
                string PathName = string.Format("{0}{1}\\", Remote_Disk, checkdata.實驗編號);
                string FullFileName = string.Format("{0}{1}\\{2}", Remote_Disk, checkdata.實驗編號, fu.FileName);
                if (!Directory.Exists(PathName))
                {
                    Directory.CreateDirectory(PathName);
                }
                byte[] data = fu.FileBytes;
                FileInfo fi = new FileInfo(FullFileName);
                if (!fi.Exists)
                {
                    FileStream fs = new FileStream(FullFileName, FileMode.Create);
                    fs.Write(data, 0, data.Length);
                    fs.Close();
                }
            }
        }
        public static bool CheckSameFileNameExist(string Remote_Disk, int oid, FileUpload fu)
        {
            RD測試分析結果紀錄表 checkdata = RD測試分析結果紀錄表Controller.Select(oid);
            if (checkdata != null && !string.IsNullOrEmpty(Remote_Disk) && fu.FileBytes.Length > 0)
            {
                string PathName = string.Format("{0}{1}\\", Remote_Disk, checkdata.實驗編號);
                string FullFileName = string.Format("{0}{1}\\{2}", Remote_Disk, checkdata.實驗編號, fu.FileName);
                FileInfo fi = new FileInfo(FullFileName);
                return fi.Exists ? true : false;
            }
            return false;
        }
    }
}
