using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
//using System.Transactions;
using PRSDataFactory;

namespace Controller
{
    public class 使用者資料表Controller
    {
        public static PRSEntities entity;

        /// <summary>
        /// 新增
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>
        public static string Add(使用者資料表 obj)
        {
            PRSEntities entity;
            entity = new PRSEntities();
            entity.使用者資料表.AddObject(obj);
            entity.SaveChanges();

            return obj.使用者編號;
        }

        /// <summary>
        /// 新增多筆
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>    
        //public static void AddList(List<使用者資料表> list)
        //{
        //    foreach (使用者資料表 obj in list)
        //    {
        //        Add(obj);
        //    }
        //}

        ////刪除
        //public static void Del使用者資料表(int 使用者編號)
        //{
        //    FDA_PCOEntities entities = new FDA_PCOEntities();

        //    var deleteData =
        //         from c in entities.使用者資料表
        //         where c.使用者編號 == 使用者編號
        //         select c;

        //    foreach (var detail in deleteData)
        //    {
        //        entities.使用者資料表.DeleteObject(detail);
        //    }
        //    entities.SaveChanges();
        //}

        ///// <summary>
        ///// 修改
        ///// </summary>
        ///// <param name="obj"></param>
        public static string Update(PRSEntities entities, 使用者資料表 obj)
        {
            entities.SaveChanges();
            return obj.使用者編號;
        }

        //依Id取得
        public static 使用者資料表 Getby帳號(string 帳號)
        {
            PRSEntities entities = new PRSEntities();

            var result =
                from c in entities.使用者資料表
                where c.帳號 == 帳號
                select c;

            return result.FirstOrDefault();
        }

        public static bool LoginCheck(string 帳號, string Pw)
        {
            PRSEntities entities = new PRSEntities();
            string EncKey = PRSEntities.DesEncrypt(Pw);
            var result =
                (from c in entities.使用者資料表
                 where c.帳號 == 帳號 && c.密碼 == EncKey
                 select c).FirstOrDefault();
            return result != null ? true : false;
        }
        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 使用者資料表 Select(string 使用者編號)
        {
            entity = new PRSEntities();
            var data = entity.使用者資料表.Where(c => c.使用者編號 == 使用者編號).FirstOrDefault();
            return data != null ? data : null;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 使用者資料表 SelectBy帳號(string 帳號)
        {
            entity = new PRSEntities();
            使用者資料表 Data = entity.使用者資料表.Where(c => c.帳號 == 帳號).FirstOrDefault();
            return Data;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static 使用者資料表 SelectBy姓名(string 姓名)
        {
            entity = new PRSEntities();
            使用者資料表 Data = entity.使用者資料表.Where(c => c.姓名 == 姓名).FirstOrDefault();
            return Data;
        }

        public static IEnumerable<使用者資料表> SelectListBy姓名(string 姓名)
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.使用者資料表
                         where n.姓名 == 姓名
                         select n;
            return result.ToList();
        }

        public static Dictionary<string, string> GetUserList()
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.使用者資料表
                         select n;
            return result.ToDictionary(n => n.使用者編號, n => n.姓名);
        }

        public static string GetNewUserID()
        {
            PRSEntities entities = new PRSEntities();
            var 使用者編號max = entities.使用者資料表.OrderByDescending(x => x.使用者編號).Select(x => x.使用者編號).First();
            if (使用者編號max == null) 使用者編號max = "0";
            int max_idx = Convert.ToInt32(使用者編號max.Replace("A", ""));
            string IdxNew = string.Format("A{0}", (max_idx + 1).ToString().PadLeft(7, '0'));
            return IdxNew;
        }
    }
}
