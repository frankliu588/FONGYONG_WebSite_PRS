using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using PRSDataFactory;

namespace Controller
{
    public class 膠材類別維護Controller
    {
        public static PRSEntities entity;

        /// <summary>
        /// 新增
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>
        public static int Add(膠材類別維護 obj)
        {
            PRSEntities entity;
            entity = new PRSEntities();
            entity.膠材類別維護.AddObject(obj);
            entity.SaveChanges();

            return obj.主鍵;
        }

        /// <summary>
        /// 新增多筆
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>    
        public static void AddList(List<膠材類別維護> list)
        {
            foreach (膠材類別維護 obj in list)
            {
                Add(obj);
            }
        }

        //刪除
        public static void Del(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.膠材類別維護
                 where c.主鍵 == 主鍵
                 select c;

            foreach (var detail in deleteData)
            {
                entities.膠材類別維護.DeleteObject(detail);
            }
            entities.SaveChanges();
        }

        public static void Del主類別(string 主類別)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.膠材類別維護
                 where c.主類別 == 主類別
                 select c;

            foreach (var detail in deleteData)
            {
                entities.膠材類別維護.DeleteObject(detail);
            }
            entities.SaveChanges();
        }
        /// <summary>
        /// 修改
        /// </summary>
        /// <param name="obj"></param>
        public static int Update(PRSEntities entities, 膠材類別維護 obj)
        {
            entities.SaveChanges();
            return obj.主鍵;
        }

        //依Id取得
        public static 膠材類別維護 Get產品類別(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var result =
                from c in entities.膠材類別維護
                where c.主鍵 == 主鍵
                select c;

            return result.FirstOrDefault();
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 膠材類別維護 Select(int 主鍵)
        {
            entity = new PRSEntities();
            var data = entity.膠材類別維護.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return data != null ? data : null;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 膠材類別維護 SelectBy主鍵(int 主鍵)
        {
            entity = new PRSEntities();
            膠材類別維護 Data = entity.膠材類別維護.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return Data;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 膠材類別維護 SelectBy主類別(string 主類別)
        {
            entity = new PRSEntities();
            膠材類別維護 Data = entity.膠材類別維護.Where(c => c.主類別 == 主類別).FirstOrDefault();
            return Data;
        }

        public static IEnumerable<膠材類別維護> SelectListBy主類別(string 主類別)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.膠材類別維護
                         where n.主類別 == 主類別
                         orderby n.排序 ascending
                         select n;
            return result.ToList();
        }

        public static IEnumerable<膠材類別維護> SelectListBy次類別(string 次類別)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.膠材類別維護
                         where n.次類別 == 次類別
                         orderby n.排序 ascending
                         select n;
            return result.ToList();
        }

        public static IEnumerable<膠材類別維護> SelectListBy主次類別(string 主類別, string 次類別)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.膠材類別維護
                         where n.主類別 == 主類別 && n.次類別 == 次類別
                         orderby n.排序 ascending
                         select n;
            return result.ToList();
        }

        public static IEnumerable<膠材類別維護> GetAll()
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.膠材類別維護
                         select n;
            return result.ToList();
        }

        public static Dictionary<string, string> GetAll主類別()
        {
            PRSEntities entities = new PRSEntities();
            //var result = (from n in entities.膠材類別維護
            //              select n.主類別).Distinct().OrderBy(x => x).ToList();
            var result = (from n in entities.膠材類別維護
                          select n).OrderBy(x => x.主鍵).Select(x => x.主類別).Distinct().ToList();
            return result.ToDictionary(n => n, n => n);
        }
        //public static IEnumerable<膠材類別維護> GetAll主類別()
        //{
        //    PRSEntities entities = new PRSEntities();
        //    var result = from n in entities.膠材類別維護
        //                 select n;
        //    return result.ToList();
        //}
        //public static IEnumerable<膠材類別維護> GetAll主類別()
        //{
        //    PRSEntities entities = new PRSEntities();
        //    var result = from n in entities.膠材類別維護
        //                 select n;
        //    return result.ToList();
        //}
    }
}
