using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Security.Cryptography;
using System.Configuration;

namespace PRSDataFactory
{
    public partial class PRSEntities
    {
        public static string GetEncryptConnectStr()
        {
            //設定檔之連線字串應加密
            var EncryptStr = ConfigurationManager.ConnectionStrings["PRSEntities"].ConnectionString;
            //如果明碼就不解密
            if (!EncryptStr.Contains("metadata"))
            {
                EncryptStr = DesDecrypt(EncryptStr).Replace("&quot;","\"");//解回字串有雙引號需轉回
            }
            return EncryptStr;
        }

        //如果需要不同區段加密再另外處理
        //private static string GetEncryptConnectStr()
        //{
        //    var cnStr = ConfigurationManager.AppSettings["PRSEntities"];
        //    String dbCatalog = TPE_DTPEntities.DesDecrypt(ConfigurationManager.AppSettings["db_Catalog"]);
        //    String dbUser = TPE_DTPEntities.DesDecrypt(ConfigurationManager.AppSettings["db_User"]);
        //    String dbPwd = TPE_DTPEntities.DesDecrypt(ConfigurationManager.AppSettings["db_Pwd"]);
        //    string dbConnectionStr = string.Format(ConfigurationManager.AppSettings["TPE_DTPEntities"], dbCatalog, dbUser, dbPwd);
        //    return dbConnectionStr;
        //}

        private static string GET3DESKEY()
        {
            string Mykey = "FGFABBTMM406G9NA2P3F0NNJ";
            return Mykey;
        }
        private static readonly string Mykey = GET3DESKEY();

        public static string DesDecrypt(string input)
        {
            byte[] inputArray = Convert.FromBase64String(input);
            TripleDESCryptoServiceProvider tripleDES = new TripleDESCryptoServiceProvider();
            tripleDES.Key = Encoding.UTF8.GetBytes(Mykey);
            tripleDES.Mode = CipherMode.ECB;
            tripleDES.Padding = PaddingMode.PKCS7;
            ICryptoTransform cTransform = tripleDES.CreateDecryptor();
            byte[] resultArray = cTransform.TransformFinalBlock(inputArray, 0, inputArray.Length);
            tripleDES.Clear();
            return Encoding.UTF8.GetString(resultArray);
        }

        public static string DesEncrypt(string input)
        {
            byte[] inputArray = Encoding.UTF8.GetBytes(input);
            var tripleDES = TripleDES.Create();
            var byteKey = Encoding.UTF8.GetBytes(Mykey);
            tripleDES.Key = byteKey;
            tripleDES.Mode = CipherMode.ECB;
            tripleDES.Padding = PaddingMode.PKCS7;
            ICryptoTransform cTransform = tripleDES.CreateEncryptor();
            byte[] resultArray = cTransform.TransformFinalBlock(inputArray, 0, inputArray.Length);
            return Convert.ToBase64String(resultArray, 0, resultArray.Length);
        }
    }
}
