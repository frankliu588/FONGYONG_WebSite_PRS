using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using PRSDataFactory;

namespace Controller
{
    public class RD測試分析結果紀錄表Controller
    {
        public static PRSEntities entity;

        /// <summary>
        /// 新增
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>
        public static int Add(RD測試分析結果紀錄表 obj)
        {
            PRSEntities entity;
            entity = new PRSEntities();
            entity.RD測試分析結果紀錄表.AddObject(obj);
            entity.SaveChanges();

            return obj.主鍵;
        }
        
        /// <summary>
        /// 新增多筆
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>    
        public static void AddList(List<RD測試分析結果紀錄表> list)
        {
            foreach (RD測試分析結果紀錄表 obj in list)
            {
                Add(obj);
            }
        }

        //刪除
        public static void Del(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.RD測試分析結果紀錄表
                 where c.主鍵 == 主鍵
                 select c;

            foreach (var detail in deleteData)
            {
                entities.RD測試分析結果紀錄表.DeleteObject(detail);
            }
            entities.SaveChanges();
        }

        public static void DelBy實驗記錄表主鍵(int 實驗記錄表主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.RD測試分析結果紀錄表
                 where c.實驗記錄表主鍵 == 實驗記錄表主鍵
                 select c;

            foreach (var detail in deleteData)
            {
                entities.RD測試分析結果紀錄表.DeleteObject(detail);
            }
            entities.SaveChanges();
        }
        /// <summary>
        /// 修改
        /// </summary>
        /// <param name="obj"></param>
        public static int Update(PRSEntities entities, RD測試分析結果紀錄表 obj)
        {
            entities.SaveChanges();
            return obj.主鍵;
        }

        //依Id取得
        public static RD測試分析結果紀錄表 Get(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var result =
                from c in entities.RD測試分析結果紀錄表
                where c.主鍵 == 主鍵
                select c;

            return result.FirstOrDefault();
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static RD測試分析結果紀錄表 Select(int 主鍵)
        {
            entity = new PRSEntities();
            var data = entity.RD測試分析結果紀錄表.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return data != null ? data : null;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static RD測試分析結果紀錄表 SelectBy記錄表主鍵(int 實驗記錄表主鍵)
        {
            entity = new PRSEntities();
            RD測試分析結果紀錄表 Data = entity.RD測試分析結果紀錄表.Where(c => c.實驗記錄表主鍵 == 實驗記錄表主鍵).FirstOrDefault();
            return Data;
        }
        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static RD測試分析結果紀錄表 SelectBy配方編號(string 配方編號)
        {
            PRSEntities entities = new PRSEntities();
            var result =
                from c in entities.RD測試分析結果紀錄表
                where c.配方編號 == 配方編號
                select c;
            return result.FirstOrDefault();
        }
        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        //public static RD測試分析結果紀錄表 SelectBy日期(int 日期)
        //{
        //    entity = new PRSEntities();
        //    RD測試分析結果紀錄表 Data = entity.RD測試分析結果紀錄表.Where(c => c.日期 == 日期).FirstOrDefault();
        //    return Data;
        //}

        //public static IEnumerable<RD測試分析結果紀錄表> SelectListBy日期(int 日期)
        //{
        //    FDA_PCOEntities entities = new PRSEntities();
        //    var result = from n in entities.RD測試分析結果紀錄表
        //                 where n.日期 == 日期
        //                 select n;
        //    return result.ToList();
        //}         

    }
}
