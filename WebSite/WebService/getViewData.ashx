<%@ WebHandler Language="C#" Class="getViewData" %>

using System;
using System.Web;
using System.Linq;
using System.Data.SqlClient;
using System.Data;
using Controller;
using Newtonsoft.Json;
using System.Collections.Generic;
using System.Reflection;

public class getViewData : IHttpHandler
{

    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "text/plain";
        string t = context.Request["Type"];//ID


        int pageNo;
        int pageCur;
        bool bpageNo = int.TryParse(context.Request["pageNo"], out pageNo);
        bool bpageCur = int.TryParse(context.Request["pageCur"], out pageCur);
        string tb = "";
        string content = "";
        try
        {
            DataTable dt = new DataTable();

            dt = GetSearch(t);


            int Count = 0;
            DataTable dt1 = new DataTable();
            //if (bpageCur && bpageNo && dt != null && dt.Rows.Count > 0)
            //{
            //    Count = dt.Rows.Count;
            //    var rows = dt.AsEnumerable().Select(x => x); // optionally include .ToList();
            //    dt1 = rows.Any() ? rows.Cast<System.Data.DataRow>().Skip((pageCur) * pageNo).Take(pageNo).CopyToDataTable() : dt.Clone();
            //}


            string 測試分析結果 = dt.Rows[0]["測試分析結果"].ToString();
            if (!string.IsNullOrWhiteSpace(測試分析結果))
            {
                ResultData rd = JsonConvert.DeserializeObject<ResultData>(測試分析結果);

                System.Reflection.PropertyInfo[] pl = rd.GetType().GetProperties();

                foreach (PropertyInfo a in pl.Where(x => x.PropertyType.Name == "String"))
                {
                    content += "<tr>";
                    content += string.Format("<td>{0}</td>", a.Name);
                    content += string.Format("<td>{0}</td>", (string)a.GetValue(rd));
                    content += "</tr>";
                }

                foreach (PropertyInfo a in pl.Where(x => x.PropertyType.Name != "String"))
                {
                    content += "<tr>";
                    content += string.Format("<td>{0}</td>", a.Name);
                    //switch (a.Name)
                    //{
                    //    case "抗張強度":
                    //        content += string.Format("<td><table>");
                    //        for (int i = 0; i < rd.抗張強度.Count; i++)
                    //        {
                    //            content += string.Format("<tr>");
                    //            抗張強度欄位 mydata = rd.抗張強度[i];
                    //            System.Reflection.PropertyInfo[] data_pinfo = mydata.GetType().GetProperties();
                    //            foreach (PropertyInfo d in data_pinfo.Where(x => x.PropertyType.Name == "String"))
                    //            {
                    //                content += string.Format("<tr>");
                    //                content += string.Format("<td>{0}</td>", d.Name);
                    //                content += string.Format("<td>{0}</td>", (string)d.GetValue(mydata));
                    //                content += string.Format("</tr>");
                    //            }
                    //            content += string.Format("</tr>");
                    //        }
                    //        content += string.Format("</table>");
                    //        break;
                    //}
                    string GetData = string.Empty;
                    switch (a.Name)
                    {
                        case "黏度Viscosity":
                            GenericList<黏度欄位> ListViscosity = new GenericList<黏度欄位>();
                            GetData = ListViscosity.GetStr(rd.黏度Viscosity);
                            content += GetData;
                            break;
                        case "抗張強度":
                            GenericList<抗張強度欄位> List01 = new GenericList<抗張強度欄位>();
                            GetData = List01.GetStr(rd.抗張強度);
                            content += GetData;
                            break;
                        case "抗撕裂強度":
                            GenericList<抗撕裂強度欄位> List02 = new GenericList<抗撕裂強度欄位>();
                            GetData = List02.GetStr(rd.抗撕裂強度);
                            content += GetData;
                            break;
                        case "抗壓強度":
                            GenericList<抗壓強度欄位> List03 = new GenericList<抗壓強度欄位>();
                            GetData = List03.GetStr(rd.抗壓強度);
                            content += GetData;
                            break;
                        case "抗彎曲強度":
                            GenericList<抗彎曲強度欄位> List04 = new GenericList<抗彎曲強度欄位>();
                            GetData = List04.GetStr(rd.抗彎曲強度);
                            content += GetData;
                            break;
                        case "剪切接著強度":
                            GenericList<剪切接著強度欄位> List05 = new GenericList<剪切接著強度欄位>();
                            GetData = List05.GetStr(rd.剪切接著強度);
                            content += GetData;
                            break;
                        case "剝離接著強度":
                            GenericList<剝離接著強度欄位> List06 = new GenericList<剝離接著強度欄位>();
                            GetData = List06.GetStr(rd.剝離接著強度);
                            content += GetData;
                            break;
                        case "接著測試":
                            GenericList<接著測試欄位> List07 = new GenericList<接著測試欄位>();
                            GetData = List07.GetStr(rd.接著測試);
                            content += GetData;
                            break;
                        case "百格接著測試":
                            GenericList<百格接著測試欄位> List08 = new GenericList<百格接著測試欄位>();
                            GetData = List08.GetStr(rd.百格接著測試);
                            content += GetData;
                            break;
                        case "導熱率":
                            GenericList<導熱率欄位> List09 = new GenericList<導熱率欄位>();
                            GetData = List09.GetStr(rd.導熱率);
                            content += GetData;
                            break;
                        case "球壓測試":
                            GenericList<球壓測試欄位> List10 = new GenericList<球壓測試欄位>();
                            GetData = List10.GetStr(rd.球壓測試);
                            content += GetData;
                            break;
                        case "絕緣阻抗":
                            GenericList<絕緣阻抗欄位> List11 = new GenericList<絕緣阻抗欄位>();
                            GetData = List11.GetStr(rd.絕緣阻抗);
                            content += GetData;
                            break;
                        case "介電常數與逸散因子":
                            GenericList<介電常數與逸散因子欄位> List12 = new GenericList<介電常數與逸散因子欄位>();
                            GetData = List12.GetStr(rd.介電常數與逸散因子);
                            content += GetData;
                            break;
                        case "耐化性":
                            GenericList<耐化性欄位> List13 = new GenericList<耐化性欄位>();
                            GetData = List13.GetStr(rd.耐化性);
                            content += GetData;
                            break;
                        case "IP":
                            GenericList<IP欄位> List14 = new GenericList<IP欄位>();
                            GetData = List14.GetStr(rd.IP);
                            content += GetData;
                            break;

                    }

                    content += "</tr>";
                }
            }



            //for (int i = 0; i < dt1.Rows.Count; i++)
            //{
            //    content += string.Format(@"<td><div class='checkbox'>
            //                                <input id='{0}' class='{0}' type='checkbox' value='{0}' val2='{1}' onclick='SelectOne(this);' />
            //                                <label for='{0}' class='pos-ab'></label>                                           
            //                                </div></td>
            //                                ", dt1.Rows[i]["主鍵"].ToString(), dt1.Rows[i]["編號"].ToString());
            //    content += string.Format("<td>{0}</td>", pageNo * pageCur + (i + 1));
            //    content += string.Format("<td>{0}</td>", dt1.Rows[i]["編號"].ToString());
            //    content += string.Format("<td>{0}</td>", dt1.Rows[i]["名稱"].ToString());

            //    content += "</tr>";
            //}
            //context.Response.Write(content); 
            //組Table
            //tb += "<div class='titleResult' style='width:100%;background-position: 2px 14px;'>";
            //tb += "<table style='width:100%;'><tr style='background-color:white'><td style='text-align:left;width:50%;'>";
            //tb += "<div class='text-left text-primary icon-checkmark-circle'>";

            //tb += "</div></td>";
            //tb += "<td style='text-align:right;width:50%'><div class='submitBox'>";
            ////tb += "<input type='button' id='btnAll' value='全選' class='btn  btn-primary-line' onclick='SelectAll(true);' />";
            ////tb += "<input type='button' id='btnNone' value='全不選' class='btn  btn-primary-line' onclick='SelectAll(false);' />";
            //tb += "</div></td></tr></table>";
            //tb += "</div>";
            //tb += "<div class='clear'></div>";

            tb += "<table id='tb_JdSearch' class='table tb-multi' style='font-size: 15px;'>";
            tb += "<tr>";
            tb += "</tr>";
            tb += content;
            tb += "</table>";

            context.Response.Write(tb);
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("getViewData.ashx", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "getMaterialData[ProcessRequest]錯誤", null);
        }
    }

    private string GetClassData(string classname, System.Reflection.PropertyInfo[] pl)
    {
        string test = string.Empty;
        var aa = pl.Where(x => x.Name == classname).FirstOrDefault();

        var testtt = aa.GetValue(pl);

        return test;
    }

    private DataTable GetSearch(string M_ID)
    {
        System.Text.StringBuilder sb = new System.Text.StringBuilder();
        SqlCommand sqlComm = new SqlCommand();
        SqlCommand CountsqlComm = new SqlCommand();
        string sConnectionString = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["conn"].ToString();
        SqlConnection sqlConn = new SqlConnection(sConnectionString);

        sb.AppendLine(string.Format("SELECT * FROM　檢視_RD測試分析結果紀錄表 WHERE 1=1  "));
        if (!string.IsNullOrWhiteSpace(M_ID))
        {
            sb.AppendLine(string.Format(" and 主鍵 = {0} ", M_ID));
        }
        try
        {
            System.Text.StringBuilder Finalsb = new System.Text.StringBuilder();
            string ContainSQL = sb.ToString();
            sqlComm.CommandText = ContainSQL;
            sqlComm.Connection = sqlConn;
            sqlComm.CommandTimeout = 1200;
            SqlDataAdapter da = new SqlDataAdapter(sqlComm);
            using (DataTable dtReturn = new DataTable())
            {
                da.Fill(dtReturn);
                return dtReturn;
            }
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("getViewData.ashx", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "getMaterialData[GetSearch]錯誤", null);
            return null;
        }
        finally
        {
            if (sqlConn.State != ConnectionState.Closed) { sqlConn.Close(); }
        }
    }

    public class GenericList<T>
    {
        private List<T> list = new List<T>();

        //public void Add(T input) { }

        public string GetStr(List<T> alist)
        {
            if (alist == null) alist = new List<T>();
            string content = string.Empty;
            content += string.Format("<td><table>");
            for (int i = 0; i < alist.Count; i++)
            {
                content += string.Format("<tr>");
                T mydata = alist[i];
                System.Reflection.PropertyInfo[] data_pinfo = mydata.GetType().GetProperties();
                foreach (PropertyInfo d in data_pinfo.Where(x => x.PropertyType.Name == "String"))
                {
                    content += string.Format("<tr>");
                    content += string.Format("<td>{0}</td>", d.Name);
                    content += string.Format("<td>{0}</td>", (string)d.GetValue(mydata));
                    content += string.Format("</tr>");
                }
                content += string.Format("</tr>");

            }
            content += string.Format("</table>");
            return content;
        }
    }

    public bool IsReusable
    {
        get
        {
            return false;
        }
    }

}