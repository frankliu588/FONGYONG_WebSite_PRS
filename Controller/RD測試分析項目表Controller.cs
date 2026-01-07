using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using PRSDataFactory;

namespace Controller
{
    public class RD測試分析項目表Controller
    {
        public static PRSEntities entity;

        /// <summary>
        /// 新增
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>
        public static int Add(RD測試分析項目表 obj)
        {
            PRSEntities entity;
            entity = new PRSEntities();
            entity.RD測試分析項目表.AddObject(obj);
            entity.SaveChanges();

            return obj.主鍵;
        }

        /// <summary>
        /// 新增多筆
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>    
        public static void AddList(List<RD測試分析項目表> list)
        {
            foreach (RD測試分析項目表 obj in list)
            {
                Add(obj);
            }
        }

        //刪除
        public static void DelRD測試分析項目表(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var deleteData =
                 from c in entities.RD測試分析項目表
                 where c.主鍵 == 主鍵
                 select c;

            foreach (var detail in deleteData)
            {
                entities.RD測試分析項目表.DeleteObject(detail);
            }
            entities.SaveChanges();
        }

        /// <summary>
        /// 修改
        /// </summary>
        /// <param name="obj"></param>
        public static int Update(PRSEntities entities, RD測試分析項目表 obj)
        {
            entities.SaveChanges();
            return obj.主鍵;
        }

        //依Id取得
        public static RD測試分析項目表 GetRD測試分析項目表(int 主鍵)
        {
            PRSEntities entities = new PRSEntities();

            var result =
                from c in entities.RD測試分析項目表
                where c.主鍵 == 主鍵
                select c;

            return result.FirstOrDefault();
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static RD測試分析項目表 Select(int 主鍵)
        {
            entity = new PRSEntities();
            var data = entity.RD測試分析項目表.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return data != null ? data : null;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static RD測試分析項目表 SelectBy主鍵(int 主鍵)
        {
            entity = new PRSEntities();
            RD測試分析項目表 Data = entity.RD測試分析項目表.Where(c => c.主鍵 == 主鍵).FirstOrDefault();
            return Data;
        }

        /// <summary>
        /// 取得
        /// </summary>
        /// <param name="obj"></param>
        public static RD測試分析項目表 SelectBy特性項目(string 特性項目)
        {
            entity = new PRSEntities();
            RD測試分析項目表 Data = entity.RD測試分析項目表.Where(c => c.特性項目 == 特性項目).FirstOrDefault();
            return Data;
        }

        public static IEnumerable<RD測試分析項目表> GetAll()
        {
            PRSEntities entities = new PRSEntities();
            var result = from n in entities.RD測試分析項目表
                         select n;
            return result.ToList();
        }
        public static IEnumerable<RD測試分析項目表> SelectListBy特性項目(string 特性項目 = null)
        {
            PRSEntities entities = new PRSEntities();
            var result = GetAll().ToList();
            if (!string.IsNullOrWhiteSpace(特性項目))
            {
                result = result.Where(x => x.特性項目.Contains(特性項目)).ToList();
            }
            return result.ToList();
        }
        public static IEnumerable<RD測試分析項目表> SelectListBy特性項目(IEnumerable<RD測試分析項目表> datalist, string 特性項目 = null)
        {
            var result = datalist;
            if (!string.IsNullOrWhiteSpace(特性項目))
            {
                result = result.Where(x => x.特性項目.Contains(特性項目)).ToList();
            }
            return result.ToList();
        }
        public static IEnumerable<RD測試分析項目表> SelectListBy英文代碼(string 英文代碼 = null)
        {
            PRSEntities entities = new PRSEntities();
            var result = GetAll().ToList();
            if (!string.IsNullOrWhiteSpace(英文代碼))
            {
                result = result.Where(x => x.英文代碼.Contains(英文代碼)).ToList();
            }
            return result.ToList();
        }
        public static IEnumerable<RD測試分析項目表> SelectListBy英文代碼(IEnumerable<RD測試分析項目表> datalist, string 英文代碼 = null)
        {
            var result = datalist;
            if (!string.IsNullOrWhiteSpace(英文代碼))
            {
                result = result.Where(x => x.英文代碼.Contains(英文代碼)).ToList();
            }
            return result.ToList();
        }
        public static IEnumerable<RD測試分析項目表> SelectListBy類別(string 類別 = null)
        {
            PRSEntities entities = new PRSEntities();
            var result = GetAll().ToList();
            if (!string.IsNullOrWhiteSpace(類別))
            {
                switch (類別)
                {
                    case "E":
                        result = result.Where(x => x.類別E == "1").ToList();
                        break;
                    case "O":
                        result = result.Where(x => x.類別O == "1").ToList();
                        break;
                    case "PU":
                        result = result.Where(x => x.類別PU == "1").ToList();
                        break;
                    case "S1":
                        result = result.Where(x => x.類別S1 == "1").ToList();
                        break;
                    case "S2":
                        result = result.Where(x => x.類別S2 == "1").ToList();
                        break;
                    case "SG":
                        result = result.Where(x => x.類別SG == "1").ToList();
                        break;
                    case "UV":
                        result = result.Where(x => x.類別UV == "1").ToList();
                        break;
                    default: return result;
                }
            }
            return result.ToList();
        }

        public static IEnumerable<RD測試分析項目表> SelectListBy類別(IEnumerable<RD測試分析項目表> datalist, string 類別 = null)
        {
            var result = datalist;
            if (!string.IsNullOrWhiteSpace(類別))
            {
                switch (類別)
                {
                    case "E":
                        result = result.Where(x => x.類別E == "1").ToList();
                        break;
                    case "O":
                        result = result.Where(x => x.類別O == "1").ToList();
                        break;
                    case "PU":
                        result = result.Where(x => x.類別PU == "1").ToList();
                        break;
                    case "S1":
                        result = result.Where(x => x.類別S1 == "1").ToList();
                        break;
                    case "S2":
                        result = result.Where(x => x.類別S2 == "1").ToList();
                        break;
                    case "SG":
                        result = result.Where(x => x.類別SG == "1").ToList();
                        break;
                    case "UV":
                        result = result.Where(x => x.類別UV == "1").ToList();
                        break;
                    default: return result;
                }
            }
            return result.ToList();
        }

        public static Dictionary<int, string> SelectTypeListBy類別(string 類別 = null)
        {
            var result = GetAll().ToList();
            Dictionary<int, string> dic = new Dictionary<int, string>();
            if (!string.IsNullOrWhiteSpace(類別))
            {
                switch (類別)
                {
                    case "E":
                        dic = result.Where(x => !string.IsNullOrWhiteSpace(x.類別E)).ToDictionary(x => x.主鍵, y => y.類別E);
                        break;
                    case "O":
                        dic = result.Where(x => !string.IsNullOrWhiteSpace(x.類別O)).ToDictionary(x => x.主鍵, y => y.類別O);
                        break;
                    case "PU":
                        dic = result.Where(x => !string.IsNullOrWhiteSpace(x.類別PU)).ToDictionary(x => x.主鍵, y => y.類別PU);
                        break;
                    case "S1":
                        dic = result.Where(x => !string.IsNullOrWhiteSpace(x.類別S1)).ToDictionary(x => x.主鍵, y => y.類別S1);
                        break;
                    case "S2":
                        dic = result.Where(x => !string.IsNullOrWhiteSpace(x.類別S2)).ToDictionary(x => x.主鍵, y => y.類別S2);
                        break;
                    case "SG":
                        dic = result.Where(x => !string.IsNullOrWhiteSpace(x.類別SG)).ToDictionary(x => x.主鍵, y => y.類別SG);
                        break;
                    case "UV":
                        dic = result.Where(x => !string.IsNullOrWhiteSpace(x.類別UV)).ToDictionary(x => x.主鍵, y => y.類別UV);
                        break;
                    default: return dic;
                }
            }
            return dic;
        }
    }
}
