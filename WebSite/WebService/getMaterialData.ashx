<%@ WebHandler Language="C#" Class="getMaterialData" %>

using System;
using System.Web;
using System.Linq;
using System.Data.SqlClient;
using System.Data;
using Controller;

public class getMaterialData : IHttpHandler
{

    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "text/plain";
        string Type = context.Request["Type"];
        string M_ID = context.Request["M_ID"];
        string M_NAME = context.Request["M_NAME"];

        int pageNo;
        int pageCur;
        bool bpageNo = int.TryParse(context.Request["pageNo"], out pageNo);
        bool bpageCur = int.TryParse(context.Request["pageCur"], out pageCur);
        string tb = "";
        string content = "";
        try
        {
            DataTable dt = new DataTable();
            if (Type == "1")
            {
                dt = GetSearch(M_ID, M_NAME);
            }
            else
            {
                dt = GetProdSearch(M_ID, M_NAME);
            }

            int Count = 0;
            DataTable dt1 = new DataTable();
            if (bpageCur && bpageNo && dt != null && dt.Rows.Count > 0)
            {
                Count = dt.Rows.Count;
                var rows = dt.AsEnumerable().Select(x => x); // optionally include .ToList();
                dt1 = rows.Any() ? rows.Cast<System.Data.DataRow>().Skip((pageCur) * pageNo).Take(pageNo).CopyToDataTable() : dt.Clone();

                //result = result.OrderByDescending(r => r.專案名稱代碼表主鍵).Skip(pageNo * pageCur).Take(pageNo);
                //context.Response.Write("B" + result.Count().ToString());
            }

            for (int i = 0; i < dt1.Rows.Count; i++)
            {
                content += string.Format(@"<td><div class='checkbox'>
                                            <input id='{0}' class='{0}' type='checkbox' value='{0}' val2='{1}' onclick='SelectOne(this);' />
                                            <label for='{0}' class='pos-ab'></label>                                           
                                            </div></td>
                                            ", dt1.Rows[i]["主鍵"].ToString(), dt1.Rows[i]["編號"].ToString());
                content += string.Format("<td>{0}</td>", pageNo * pageCur + (i + 1));
                content += string.Format("<td>{0}</td>", dt1.Rows[i]["編號"].ToString());
                content += string.Format("<td>{0}</td>", dt1.Rows[i]["名稱"].ToString());
                content += string.Format("<td></td>");
                content += "</tr>";
            }
            //context.Response.Write(content); 
            //組Table
            tb += "<div class='titleResult' style='width:100%;background-position: 2px 14px;'>";
            tb += "<table style='width:100%;'><tr style='background-color:white'><td style='text-align:left;width:50%;'>";
            tb += "<div class='text-left text-primary icon-checkmark-circle'>";
            tb += string.Format("Total <font id='Jdfcount'>{0}</font> of Search<br/><br/>", Count);
            tb += "</div></td>";
            tb += "<td style='text-align:right;width:50%'><div class='submitBox'>";
            //tb += "<input type='button' id='btnAll' value='全選' class='btn  btn-primary-line' onclick='SelectAll(true);' />";
            //tb += "<input type='button' id='btnNone' value='全不選' class='btn  btn-primary-line' onclick='SelectAll(false);' />";
            tb += "</div></td></tr></table>";
            tb += "</div>";
            tb += "<div class='clear'></div>";
            tb += string.Format("<input type='hidden' id='JdCount' value='{0}' />", Count);
            tb += "<table id='tb_JdSearch' class='table tb-multi' style='font-size: 15px;'>";
            tb += "<tr>";
            if (Type == "1")
            {
                tb += "<th align='center'>Select</th><th align='center'>Item</th><th align='center'>RM No.</th><th align='center'>RM Name</th><th align='center'>Specification</th>";
            }
            else
            {
                tb += "<th align='center'>Select</th><th align='center'>Item</th><th align='center'>Product Number</th><th align='center'>Product Name</th><th align='center'>Specification</th>";
            }
            tb += "</tr>";
            tb += content;
            tb += "</table>";

            context.Response.Write(tb);
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("getMaterialData.ashx", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "getMaterialData[ProcessRequest]錯誤", null);
        }
    }

    private DataTable GetSearch(string M_ID, string M_NAME)
    {
        System.Text.StringBuilder sb = new System.Text.StringBuilder();
        SqlCommand sqlComm = new SqlCommand();
        SqlCommand CountsqlComm = new SqlCommand();
        string sConnectionString = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["conn"].ToString();
        SqlConnection sqlConn = new SqlConnection(sConnectionString);

        sb.AppendLine(string.Format("SELECT * FROM　產品原料表 WHERE 1=1 AND 是否刪除='N' "));

        if (!string.IsNullOrWhiteSpace(M_ID))
        {
            sb.AppendLine(string.Format(" and 編號 like '%{0}%' ", M_ID));
        }
        if (!string.IsNullOrWhiteSpace(M_NAME))
        {
            sb.AppendLine(string.Format(" and 名稱 like '%{0}%' ", M_NAME));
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
            Log_Error_Controller.Log_Add("getMaterialData.ashx", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "getMaterialData[GetSearch]錯誤", null);
            return null;
        }
        finally
        {
            if (sqlConn.State != ConnectionState.Closed) { sqlConn.Close(); }
        }
    }
    private DataTable GetProdSearch(string M_ID, string M_NAME)
    {
        System.Text.StringBuilder sb = new System.Text.StringBuilder();
        SqlCommand sqlComm = new SqlCommand();
        SqlCommand CountsqlComm = new SqlCommand();
        string sConnectionString = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["conn"].ToString();
        SqlConnection sqlConn = new SqlConnection(sConnectionString);

        sb.AppendLine(string.Format("SELECT * FROM　產品資料表 WHERE 1=1 AND 是否刪除='N' "));

        if (!string.IsNullOrWhiteSpace(M_ID))
        {
            sb.AppendLine(string.Format(" and 編號 like '%{0}%' ", M_ID));
        }
        if (!string.IsNullOrWhiteSpace(M_NAME))
        {
            sb.AppendLine(string.Format(" and 名稱 like '%{0}%' ", M_NAME));
        }
         sb.AppendLine(string.Format(" order by 排序 "));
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
            Log_Error_Controller.Log_Add("getMaterialData.ashx", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "getMaterialData[GetSearch]錯誤", null);
            return null;
        }
        finally
        {
            if (sqlConn.State != ConnectionState.Closed) { sqlConn.Close(); }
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