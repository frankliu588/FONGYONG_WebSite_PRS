using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using PRSDataFactory;

namespace Controller
{
    public class 客戶管理維護Controller
    {
        public static PRSEntities entity;

        /// <summary>
        /// 新增
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>
        public static int Add(客戶管理維護 obj)
        {
            PRSEntities entity;
            entity = new PRSEntities();
            entity.客戶管理維護.AddObject(obj);
            entity.SaveChanges();

            return obj.主鍵;
        }

        /// <summary>
        /// 新增多筆
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>    
        public static void AddList(List<客戶管理維護> list)
        {
            foreach (客戶管理維護 obj in list)
            {
                Add(obj);
            }
        }

        //刪除
        public static void Del客戶管理維護(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.客戶管理維護
                 where c.主鍵 == 主鍵
                 select c;

            foreach (var detail in deleteData)
            {
                entities.客戶管理維護.DeleteObject(detail);
            }
            entities.SaveChanges();
        }

        public static void Del(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.客戶管理維護
                 where c.主鍵 == 主鍵
                 select c;

            foreach (var detail in deleteData)
            {
                detail.是否刪除 = "Y";
                detail.修改時間 = DateTime.Now;
            }
            entities.SaveChanges();
        }
        /// <summary>
        /// 修改
        /// </summary>
        /// <param name="obj"></param>
        public static int Update(PRSEntities entities, 客戶管理維護 obj)
        {
            entities.SaveChanges();
            return obj.主鍵;
        }

        //依Id取得
        public static 客戶管理維護 Get客戶管理維護(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var result =
                from c in entities.客戶管理維護
                where c.主鍵 == 主鍵
                select c;

            return result.FirstOrDefault();
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 客戶管理維護 Select(int 主鍵)
        {
            entity = new PRSEntities();
            var data = entity.客戶管理維護.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return data != null ? data : null;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 客戶管理維護 SelectBy主鍵(int 主鍵)
        {
            entity = new PRSEntities();
            客戶管理維護 Data = entity.客戶管理維護.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return Data;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 客戶管理維護 SelectBy編號(string 編號)
        {
            entity = new PRSEntities();
            客戶管理維護 Data = entity.客戶管理維護.Where(c => c.編號 == 編號 && c.是否刪除 == "N").FirstOrDefault();
            return Data;
        }

        public static IEnumerable<客戶管理維護> SelectListBy編號(string 編號)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.客戶管理維護
                         where n.編號 == 編號 && n.是否刪除 == "N"
                         select n;
            return result.ToList();
        }

        public static IEnumerable<客戶管理維護> GetAll()
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.客戶管理維護
                         where n.是否刪除 == "N"
                         select n;
            return result.ToList();
        }

        public static string GetNewCustID()
        {
            PRSEntities entities = new PRSEntities();
            var 客戶編號max = entities.客戶管理維護.OrderByDescending(x => x.編號).Select(x => x.編號).First();
            if (客戶編號max == null) 客戶編號max = "0";
            int max_idx = Convert.ToInt32(客戶編號max.Replace("A", ""));
            string IdxNew = string.Format("A{0}", (max_idx + 1).ToString().PadLeft(4, '0'));
            return IdxNew;
        }
    }
}
