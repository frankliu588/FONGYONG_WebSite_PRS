using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using PRSDataFactory;

namespace Controller
{
    public class 產品資料表Controller
    {
        public static PRSEntities entity;

        /// <summary>
        /// 新增
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>
        public static int Add(產品資料表 obj)
        {
            PRSEntities entity;
            entity = new PRSEntities();
            entity.產品資料表.AddObject(obj);
            entity.SaveChanges();

            return obj.主鍵;
        }
        
        /// <summary>
        /// 新增多筆
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>    
        public static void AddList(List<產品資料表> list)
        {
            foreach (產品資料表 obj in list)
            {
                Add(obj);
            }
        }

        //刪除
        public static void Del(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.產品資料表
                 where c.主鍵 == 主鍵
                 select c;

            foreach (var detail in deleteData)
            {
                //entities.產品資料表.DeleteObject(detail);
                detail.是否刪除 = "Y";
            }
            entities.SaveChanges();
        }

        /// <summary>
        /// 修改
        /// </summary>
        /// <param name="obj"></param>
        public static int Update(PRSEntities entities, 產品資料表 obj)
        {
            entities.SaveChanges();
            return obj.主鍵;
        }

        //依Id取得
        public static 產品資料表 Get(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var result =
                from c in entities.產品資料表
                where c.主鍵 == 主鍵
                select c;

            return result.FirstOrDefault();
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 產品資料表 Select(int 主鍵)
        {
            entity = new PRSEntities();
            var data = entity.產品資料表.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return data ?? null;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 產品資料表 SelectBy主鍵(int 主鍵)
        {
            entity = new PRSEntities();
            產品資料表 Data = entity.產品資料表.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return Data;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 產品資料表 SelectBy編號(string 編號)
        {
            entity = new PRSEntities();
            產品資料表 Data = entity.產品資料表.Where(c => c.編號 == 編號).FirstOrDefault();
            return Data;
        }
          
        public static IEnumerable<產品資料表> SelectListBy編號(string 編號)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.產品資料表
                         where n.編號 == 編號
                         select n;
            return result.ToList();
        }

        public static IEnumerable<產品資料表> GetAllItems()
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.產品資料表
                         where n.是否刪除 == "N"
                         select n;
            return result.ToList();
        }
        public static Dictionary<string, string> GetAll()
        {
            PRSEntities entities = new PRSEntities();
            var result = (from n in entities.產品資料表
                          where n.是否刪除 == "N"
                          select n).ToList();
            return result.ToDictionary(n => n.編號, n => n.名稱);
        }
    }
}
