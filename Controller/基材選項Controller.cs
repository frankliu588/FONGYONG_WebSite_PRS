using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using PRSDataFactory;

namespace Controller
{
    public class 基材選項Controller
    {
        public static PRSEntities entity;

        /// <summary>
        /// 新增
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>
        public static int Add(基材選項 obj)
        {
            PRSEntities entity;
            entity = new PRSEntities();
            entity.基材選項.AddObject(obj);
            entity.SaveChanges();

            return obj.主鍵;
        }

        /// <summary>
        /// 新增多筆
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>    
        public static void AddList(List<基材選項> list)
        {
            foreach (基材選項 obj in list)
            {
                Add(obj);
            }
        }

        //刪除
        public static void Del(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.基材選項
                 where c.主鍵 == 主鍵
                 select c;

            foreach (var detail in deleteData)
            {
                entities.基材選項.DeleteObject(detail);
            }
            entities.SaveChanges();
        }

        /// <summary>
        /// 修改
        /// </summary>
        /// <param name="obj"></param>
        public static int Update(PRSEntities entities, 基材選項 obj)
        {
            entities.SaveChanges();
            return obj.主鍵;
        }

        //依Id取得
        public static 基材選項 Get基材選項(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var result =
                from c in entities.基材選項
                where c.主鍵 == 主鍵
                select c;

            return result.FirstOrDefault();
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 基材選項 Select(int 主鍵)
        {
            entity = new PRSEntities();
            var data = entity.基材選項.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return data != null ? data : null;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 基材選項 SelectBy主鍵(int 主鍵)
        {
            entity = new PRSEntities();
            基材選項 Data = entity.基材選項.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return Data;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 基材選項 SelectBy類型(int 類型)
        {
            entity = new PRSEntities();
            基材選項 Data = entity.基材選項.Where(c => c.類型 == 類型).FirstOrDefault();
            return Data;
        }

        public static IEnumerable<基材選項> SelectListBy類型(int 類型)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.基材選項
                         where n.類型 == 類型
                         select n;
            return result.ToList();
        }
        public static IEnumerable<基材選項> GetAll()
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.基材選項
                         select n;
            return result.ToList();
        }
        public static IEnumerable<基材選項> Get類型AllData(int type = 0)//0:基本材料,1:剪切材料
        {
            PRSEntities entities = new PRSEntities();
            var result = (from n in entities.基材選項
                         where n.類型 == type
                         select n);
            return result.ToList();
        }
        public static Dictionary<string, string> GetAllby類型(int type = 0)//0:基本材料,1:剪切材料
        {
            PRSEntities entities = new PRSEntities();
            var result = (from n in entities.基材選項
                          where n.類型 == type
                          select n).Distinct().OrderBy(x => x.排序).ToList();
            return result.ToDictionary(n => n.主鍵.ToString(), n => n.材料);
        }
    }
}
