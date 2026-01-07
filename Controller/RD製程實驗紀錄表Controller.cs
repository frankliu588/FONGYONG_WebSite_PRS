using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using PRSDataFactory;

namespace Controller
{
    public class RD製程實驗紀錄表Controller
    {
        public static PRSEntities entity;

        /// <summary>
        /// 新增
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>
        public static int Add(RD製程實驗紀錄表 obj)
        {
            PRSEntities entity;
            entity = new PRSEntities();
            entity.RD製程實驗紀錄表.AddObject(obj);
            entity.SaveChanges();

            return obj.主鍵;
        }

        /// <summary>
        /// 新增多筆
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>    
        public static void AddList(List<RD製程實驗紀錄表> list)
        {
            foreach (RD製程實驗紀錄表 obj in list)
            {
                Add(obj);
            }
        }

        //刪除
        public static void DelRD製程實驗紀錄表(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.RD製程實驗紀錄表
                 where c.主鍵 == 主鍵
                 select c;

            foreach (var detail in deleteData)
            {
                entities.RD製程實驗紀錄表.DeleteObject(detail);
            }
            entities.SaveChanges();
        }

        /// <summary>
        /// 修改
        /// </summary>
        /// <param name="obj"></param>
        public static int Update(PRSEntities entities, RD製程實驗紀錄表 obj)
        {
            entities.SaveChanges();
            return obj.主鍵;
        }

        //依Id取得
        public static RD製程實驗紀錄表 Get(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var result =
                from c in entities.RD製程實驗紀錄表
                where c.主鍵 == 主鍵
                select c;

            return result.FirstOrDefault();
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static RD製程實驗紀錄表 Select(int 主鍵)
        {
            entity = new PRSEntities();
            var data = entity.RD製程實驗紀錄表.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return data != null ? data : null;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static RD製程實驗紀錄表 SelectBy主鍵(int 主鍵)
        {
            entity = new PRSEntities();
            RD製程實驗紀錄表 Data = entity.RD製程實驗紀錄表.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return Data;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static RD製程實驗紀錄表 SelectBy實驗編號(string 實驗編號)
        {
            entity = new PRSEntities();
            RD製程實驗紀錄表 Data = entity.RD製程實驗紀錄表.Where(c => c.實驗編號 == 實驗編號).FirstOrDefault();
            return Data;
        }

        public static Dictionary<string, string> SelectListBy實驗編號(string 實驗編號 = "")
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.RD製程實驗紀錄表
                         where n.實驗編號.Length > 0
                         select n;
            if (!string.IsNullOrWhiteSpace(實驗編號))
            {
                result = result.Where(x => x.實驗編號 == 實驗編號);
            }
            return result.ToDictionary(x => x.主鍵.ToString(), y => y.實驗編號);
        }

        //舊編碼取消，因加入複製功能，改為日期_4碼序號
        //public static string GetNewCustID(string subType)//subType:E1,S1,S2....
        //{
        //    int max_idx = 0;
        //    PRSEntities entities = new PRSEntities();
        //    var PrefixData = entities.RD製程實驗紀錄表.Where(x => x.實驗編號.StartsWith(subType + "_")).ToList();
        //    string 實驗編號max = string.Empty;
        //    if (PrefixData.Count > 0)
        //    {
        //        實驗編號max = PrefixData.OrderByDescending(x => x.實驗編號).Select(x => x.實驗編號).First();
        //    }
        //    if (string.IsNullOrWhiteSpace(實驗編號max)) 實驗編號max = "0";
        //    max_idx = Convert.ToInt32(實驗編號max.Replace(subType + "_", ""));
        //    string IdxNew = string.Format("{0}_{1}", subType, (max_idx + 1).ToString().PadLeft(6, '0'));
        //    return IdxNew;
        //}

        public static string GetNewCustID(string expDate = "")//expDate:2025/01/24
        {
            int max_idx = 0;
            PRSEntities entities = new PRSEntities();
            string prefixtitle = string.Empty;
            //由系統產生序號，改為由實驗日期產生序號
            if (string.IsNullOrWhiteSpace(expDate))
            {
                prefixtitle = DateTime.Now.ToString("yyyyMMdd") + "_";
            }
            else
            {
                //check dateformat
                DateTime Getdt = new DateTime();
                if (DateTime.TryParse(expDate, out Getdt))
                {
                    prefixtitle = Getdt.ToString("yyyyMMdd") + "_";
                }
            }
            var PrefixData = entities.RD製程實驗紀錄表.Where(x => x.實驗編號.StartsWith(prefixtitle)).ToList();
            string 實驗編號max = "0";
            if (PrefixData.Count > 0)
            {
                實驗編號max = PrefixData.OrderByDescending(x => x.實驗編號).Select(x => x.實驗編號).First();
            }
            if (string.IsNullOrWhiteSpace(實驗編號max)) { 實驗編號max = "0"; }
            max_idx = Convert.ToInt32(實驗編號max.Replace(prefixtitle, ""));
            string IdxNew = string.Format("{0}{1}", prefixtitle, (max_idx + 1).ToString().PadLeft(4, '0'));
            return IdxNew;
        }

    }
}
