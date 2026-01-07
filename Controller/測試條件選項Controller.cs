using System.Collections.Generic;
using System.Linq;
using PRSDataFactory;

namespace Controller
{
    public class 測試條件選項Controller
    {
        public static PRSEntities entity;

        /// <summary>
        /// 新增
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>
        public static int Add(測試條件選項 obj)
        {
            PRSEntities entity;
            entity = new PRSEntities();
            entity.測試條件選項.AddObject(obj);
            entity.SaveChanges();

            return obj.主鍵;
        }

        /// <summary>
        /// 新增多筆
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>    
        public static void AddList(List<測試條件選項> list)
        {
            foreach (測試條件選項 obj in list)
            {
                Add(obj);
            }
        }

        //刪除
        public static void Del(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.測試條件選項
                 where c.主鍵 == 主鍵
                 select c;

            foreach (var detail in deleteData)
            {
                entities.測試條件選項.DeleteObject(detail);
            }
            entities.SaveChanges();
        }

        /// <summary>
        /// 修改
        /// </summary>
        /// <param name="obj"></param>
        public static int Update(PRSEntities entities, 測試條件選項 obj)
        {
            entities.SaveChanges();
            return obj.主鍵;
        }

        //依Id取得
        public static 測試條件選項 Get測試條件選項(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var result =
                from c in entities.測試條件選項
                where c.主鍵 == 主鍵
                select c;

            return result.FirstOrDefault();
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 測試條件選項 Select(int 主鍵)
        {
            entity = new PRSEntities();
            var data = entity.測試條件選項.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return data != null ? data : null;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 測試條件選項 SelectBy主鍵(int 主鍵)
        {
            entity = new PRSEntities();
            測試條件選項 Data = entity.測試條件選項.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return Data;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 測試條件選項 SelectBy測試項目(string 測試項目)
        {
            entity = new PRSEntities();
            測試條件選項 Data = entity.測試條件選項.Where(c => c.測試項目 == 測試項目).FirstOrDefault();
            return Data;
        }

        public static IEnumerable<測試條件選項> SelectListBy測試項目(string 測試項目)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.測試條件選項
                         where n.測試項目 == 測試項目
                         select n;
            return result.ToList();
        }
        public static IEnumerable<測試條件選項> GetAll()
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.測試條件選項
                         select n;
            return result.ToList();
        }
        public static Dictionary<string, string> GetAll主類別()
        {
            PRSEntities entities = new PRSEntities();
            var result = (from n in entities.測試條件選項
                          select n.測試項目).Distinct().OrderBy(x => x).ToList();
            return result.ToDictionary(n => n, n => n);
        }
    }
}
