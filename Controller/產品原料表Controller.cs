using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Web.UI.WebControls;
using PRSDataFactory;

namespace Controller
{
    public class 產品原料表Controller
    {
        public static PRSEntities entity;

        /// <summary>
        /// 新增
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>
        public static int Add(產品原料表 obj)
        {
            PRSEntities entity;
            entity = new PRSEntities();
            entity.產品原料表.AddObject(obj);
            entity.SaveChanges();

            return obj.主鍵;
        }

        /// <summary>
        /// 新增多筆
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>    
        public static void AddList(List<產品原料表> list)
        {
            foreach (產品原料表 obj in list)
            {
                Add(obj);
            }
        }

        //刪除
        public static void Del(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.產品原料表
                 where c.主鍵 == 主鍵
                 select c;

            foreach (var detail in deleteData)
            {
                entities.產品原料表.DeleteObject(detail);
                //detail.是否刪除 = "Y";
            }
            entities.SaveChanges();
        }

        /// <summary>
        /// 修改
        /// </summary>
        /// <param name="obj"></param>
        public static int Update(PRSEntities entities, 產品原料表 obj)
        {
            entities.SaveChanges();
            return obj.主鍵;
        }

        //依Id取得
        public static 產品原料表 Get產品原料表(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var result =
                from c in entities.產品原料表
                where c.主鍵 == 主鍵
                select c;

            return result.FirstOrDefault();
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 產品原料表 Select(int 主鍵)
        {
            entity = new PRSEntities();
            var data = entity.產品原料表.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return data ?? null;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 產品原料表 SelectBy主鍵(int 主鍵)
        {
            entity = new PRSEntities();
            產品原料表 Data = entity.產品原料表.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return Data;
        }
        public static IEnumerable<產品原料表> SelectListBy主鍵(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.產品原料表
                         where n.主鍵 == 主鍵
                         select n;
            return result.ToList();
        }
        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 產品原料表 SelectBy編號(string 編號)
        {
            entity = new PRSEntities();
            產品原料表 Data = entity.產品原料表.Where(c => c.編號 == 編號).FirstOrDefault();
            return Data;
        }

        public static IEnumerable<產品原料表> SelectListBy編號(string 編號)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.產品原料表
                         where n.編號 == 編號
                         select n;
            return result.ToList();
        }
        public static IEnumerable<產品原料表> GetAllItems()
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.產品原料表
                         where n.是否刪除 == "N"
                         select n;
            return result.ToList();
        }
        public static Dictionary<string, string> GetAll()
        {
            PRSEntities entities = new PRSEntities();
            var result = (from n in entities.產品原料表
                          where n.是否刪除 == "N"
                          select n).ToList();
            return result.ToDictionary(n => n.編號, n => n.名稱);
        }


        public static Dictionary<string, string> GetBy主類別(string 主類別)
        {
            PRSEntities entities = new PRSEntities();
            var result = (from n in entities.產品原料表
                          where n.是否刪除 == "N" && n.主類別 == 主類別
                          select n).ToList();
            return result.ToDictionary(n => n.編號, n => n.名稱);
        }

        public static IEnumerable<產品原料表> GetAllBy主類別(string 主類別)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.產品原料表
                         where n.是否刪除 == "N" && n.主類別 == 主類別
                         select n;
            return result.ToList();
        }
        public static List<string> Get次類別By主類別(string 主類別)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.產品原料表
                         where n.是否刪除 == "N" && n.主類別 == 主類別
                         select n.次類別;
            return result.Distinct().ToList();
        }

        public static bool CheckSameFileNameExist(string Remote_Disk, FileUpload fu)
        {
            if (!string.IsNullOrEmpty(Remote_Disk) && fu.FileBytes.Length > 0)
            {
                string PathName = string.Format("{0}\\_RM\\", Remote_Disk);
                string FullFileName = string.Format("{0}\\_RM\\{1}", Remote_Disk, fu.FileName);
                FileInfo fi = new FileInfo(FullFileName);
                return fi.Exists ? true : false;
            }
            return false;
        }

        public static void AddFileToServer(string Remote_Disk,  FileUpload fu)
        {
            if (!string.IsNullOrEmpty(Remote_Disk) && fu.FileBytes.Length > 0)
            {
                string PathName = string.Format("{0}\\_RM\\", Remote_Disk);
                string FullFileName = string.Format("{0}\\_RM\\{1}", Remote_Disk, fu.FileName);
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
        public static void DeleteFileByName(string Remote_Disk, string FileName)
        {
            if (!string.IsNullOrEmpty(Remote_Disk) && !string.IsNullOrEmpty(FileName))
            {
                string PathName = string.Format("{0}\\_RM\\", Remote_Disk);
                string FullFileName = string.Format("{0}\\_RM\\{1}", Remote_Disk, FileName);
                FileInfo fi = new FileInfo(FullFileName);
                if (fi.Exists)
                {
                    fi.Delete();
                }
            }
        }
    }
}
