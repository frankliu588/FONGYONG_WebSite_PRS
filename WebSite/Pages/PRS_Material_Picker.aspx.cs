using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Controller;
using System.Data;
using System.Data.SqlClient;
using System.Collections;
using System.Web.UI.HtmlControls;
using System.Web.Script.Services;


public partial class PRS_Material_Picker : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }
    protected void 選取材料完畢後更新_Trigger(object sender, EventArgs e)
    {
        int t = 0;
        bool existtype = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["t"]), out t);
        if (!string.IsNullOrWhiteSpace(hid_JudgeMainID.Value))
        {

            int 主鍵 = Convert.ToInt32(hid_JudgeMainID.Value);

            var data = 產品原料表Controller.Select(主鍵);
            if (data != null)
            {
                hid_原料名稱.Value = data.名稱;
                hid_原料編號.Value = data.編號;
            }
            string script = string.Format("Return_WinClose({0});", t);
            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
        }
    }

    protected void cmdAddMaterial_Click(object sender, EventArgs e)
    {
        //判斷是否已有新增過
        //int type = 0, oid = 0;
        //int check_id = 0;
        //bool existtype = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["type"]), out type);
        //bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
        //bool existcheck_id = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["check_id"]), out check_id);//自動轉入業者資料用
        //int transid = 0;
        //bool exist_tvid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["transid"]), out transid);

        //string just_direct = string.Format("location.href='../Check/Judgement_New.aspx?nodeID=625&cid=0&type={0}&typeID={1}&check_id={2}{3}';"
        //        , type, oid, check_id
        //        , exist_tvid ? string.Format("&transid={0}", transid) : "");
        //Response.Write(string.Format("<script language='javascript'>{0}</script>", just_direct)); Response.End();

    }
}

