using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using PRSDataFactory;

namespace Controller
{
    public class 固化行程選項Controller
    {
        public static PRSEntities entity;

        /// <summary>
        /// 新增
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>
        public static int Add(固化行程選項 obj)
        {
            PRSEntities entity;
            entity = new PRSEntities();
            entity.固化行程選項.AddObject(obj);
            entity.SaveChanges();

            return obj.主鍵;
        }
        
        /// <summary>
        /// 新增多筆
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>    
        public static void AddList(List<固化行程選項> list)
        {
            foreach (固化行程選項 obj in list)
            {
                Add(obj);
            }
        }

        //刪除
        public static void Del固化行程選項(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.固化行程選項
                 where c.主鍵 == 主鍵
                 select c;

            foreach (var detail in deleteData)
            {
                entities.固化行程選項.DeleteObject(detail);
            }
            entities.SaveChanges();
        }

        /// <summary>
        /// 修改
        /// </summary>
        /// <param name="obj"></param>
        public static int Update(PRSEntities entities, 固化行程選項 obj)
        {
            entities.SaveChanges();
            return obj.主鍵;
        }

        //依Id取得
        public static 固化行程選項 Get固化行程選項(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var result =
                from c in entities.固化行程選項
                where c.主鍵 == 主鍵
                select c;

            return result.FirstOrDefault();
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 固化行程選項 Select(int 主鍵)
        {
            entity = new PRSEntities();
            var data = entity.固化行程選項.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return data != null ? data : null;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 固化行程選項 SelectBy主鍵(int 主鍵)
        {
            entity = new PRSEntities();
            固化行程選項 Data = entity.固化行程選項.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return Data;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 固化行程選項 SelectBy主類別(string 主類別)
        {
            entity = new PRSEntities();
            固化行程選項 Data = entity.固化行程選項.Where(c => c.主類別 == 主類別).FirstOrDefault();
            return Data;
        }
          
        public static IEnumerable<固化行程選項> SelectListBy主類別(string 主類別)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.固化行程選項
                         where n.主類別 == 主類別
                         select n;
            return result.ToList();
        }
        public static IEnumerable<固化行程選項> GetAll()
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.固化行程選項
                         select n;
            return result.ToList();
        }
        public static Dictionary<string, string> GetAll主類別()
        {
            PRSEntities entities = new PRSEntities();
            var result = (from n in entities.固化行程選項
                          select n.主類別).Distinct().OrderBy(x => x).ToList();
            return result.ToDictionary(n => n, n => n);
        }
    }
}
