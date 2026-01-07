using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using PRSDataFactory;


namespace PCOController
{
    public class 應用目的表Controller
    {
        public static PRSEntities entity;

        /// <summary>
        /// 新增
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>
        public static int Add(應用目的表 obj)
        {
            PRSEntities entity;
            entity = new PRSEntities();
            entity.應用目的表.AddObject(obj);
            entity.SaveChanges();

            return obj.主鍵;
        }
        
        /// <summary>
        /// 新增多筆
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>    
        public static void AddList(List<應用目的表> list)
        {
            foreach (應用目的表 obj in list)
            {
                Add(obj);
            }
        }

        //刪除
        public static void Del(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.應用目的表
                 where c.主鍵 == 主鍵
                 select c;

            foreach (var detail in deleteData)
            {
                entities.應用目的表.DeleteObject(detail);
            }
            entities.SaveChanges();
        }

        /// <summary>
        /// 修改
        /// </summary>
        /// <param name="obj"></param>
        public static int Update(PRSEntities entities, 應用目的表 obj)
        {
            entities.SaveChanges();
            return obj.主鍵;
        }

        //依Id取得
        public static 應用目的表 Get(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var result =
                from c in entities.應用目的表
                where c.主鍵 == 主鍵
                select c;

            return result.FirstOrDefault();
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 應用目的表 Select(int 主鍵)
        {
            entity = new PRSEntities();
            var data = entity.應用目的表.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return data != null ? data : null;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        //public static 應用目的表 SelectBy主鍵(int 主鍵)
        //{
        //    entity = new PRSEntities();
        //    應用目的表 Data = entity.應用目的表.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
        //    return Data;
        //}

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        //public static 應用目的表 SelectBy應用目的(int 應用目的)
        //{
        //    entity = new PRSEntities();
        //    應用目的表 Data = entity.應用目的表.Where(c => c.應用目的 == 應用目的).FirstOrDefault();
        //    return Data;
        //}

        public static IEnumerable<應用目的表> GetAll()
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.應用目的表
                         select n;
            return result.ToList();
        }

    }
}
