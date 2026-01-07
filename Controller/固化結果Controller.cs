using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using PRSDataFactory;

namespace Controller
{
    public class 固化結果Controller
    {
        public static PRSEntities entity;

        /// <summary>
        /// 新增
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>
        public static int Add(固化結果 obj)
        {
            PRSEntities entity;
            entity = new PRSEntities();
            entity.固化結果.AddObject(obj);
            entity.SaveChanges();

            return obj.主鍵;
        }
        
        /// <summary>
        /// 新增多筆
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>    
        public static void AddList(List<固化結果> list)
        {
            foreach (固化結果 obj in list)
            {
                Add(obj);
            }
        }

        //刪除
        public static void Del(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.固化結果
                 where c.主鍵 == 主鍵
                 select c;

            foreach (var detail in deleteData)
            {
                entities.固化結果.DeleteObject(detail);
            }
            entities.SaveChanges();
        }

        /// <summary>
        /// 修改
        /// </summary>
        /// <param name="obj"></param>
        public static int Update(PRSEntities entities, 固化結果 obj)
        {
            entities.SaveChanges();
            return obj.主鍵;
        }

        //依Id取得
        public static 固化結果 Get固化結果(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var result =
                from c in entities.固化結果
                where c.主鍵 == 主鍵
                select c;

            return result.FirstOrDefault();
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 固化結果 Select(int 主鍵)
        {
            entity = new PRSEntities();
            var data = entity.固化結果.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return data != null ? data : null;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 固化結果 SelectBy主鍵(int 主鍵)
        {
            entity = new PRSEntities();
            固化結果 Data = entity.固化結果.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return Data;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 固化結果 SelectBy外觀結果(string 外觀結果)
        {
            entity = new PRSEntities();
            固化結果 Data = entity.固化結果.Where(c => c.外觀結果 == 外觀結果).FirstOrDefault();
            return Data;
        }
          
        public static IEnumerable<固化結果> SelectListBy外觀結果(string 外觀結果)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.固化結果
                         where n.外觀結果 == 外觀結果
                         orderby n.排序 ascending
                         select n;
            return result.ToList();
        }
        public static IEnumerable<固化結果> GetAll()
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.固化結果
                         select n;
            return result.ToList();
        }
        public static Dictionary<string, string> GetAll外觀結果()
        {
            PRSEntities entities = new PRSEntities();
            var result = (from n in entities.固化結果
                          select n.外觀結果).Distinct().OrderBy(x => x).ToList();
            return result.ToDictionary(n => n, n => n);
        }
    }
}
