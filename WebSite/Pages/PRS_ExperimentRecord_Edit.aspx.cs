using System;
using System.Collections.Generic;
//using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using PCOController;
using System.Data;
using System.Text;
using System.Data.SqlClient;
using System.IO;
using NPOI.HSSF.UserModel;
using NPOI.SS.UserModel;
using NPOI.SS.Util;
using NPOI.HSSF.Util;
using NPOI.HPSF;
using NPOI.POIFS.FileSystem;
using PRSDataFactory;
using System.Linq;
using Controller;
using Microsoft.Ajax.Utilities;
using NPOI.SS.Formula.Functions;
using System.Security.Cryptography;
using System.Net;
using System.Xml.Linq;
using Newtonsoft.Json;
using Org.BouncyCastle.Asn1.Pkcs;
using Newtonsoft.Json.Linq;
using System.Globalization;

//目前此頁沒使用，已經整併到data_input內

public partial class PRS_ExperimentRecord_Edit : System.Web.UI.Page
{
    protected static string 頁面名稱 = "實驗參數編輯";
    private static string 程式編號 = "1";
    PRSEntities entities = new PRSEntities();
    public int PageSize = 10;
    //string sConnectionString = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["conn"].ToString();
    #region 頁面載入-事件
    protected void Page_Load(object sender, EventArgs e)
    {
        Control SubmitSender = getPostBackControl();
        //cp = (CustomPrincipal)Context.User;
        if (!IsPostBack)
        {
            lbl使用者.Text = (string)Session["UserName"];
            lbl程式版本.Text = Sqlclass.取得程式版本();
            init_component();
            LoadData();
        }
        else
        {
            if (SubmitSender.GetType().ToString().IndexOf("Button") >= 0)
            {
                if (SubmitSender.ID.IndexOf("cmdSearch") >= 0)
                {
                    //GetGridViewData(10, ucPager.PageIndex);
                }
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "DSourceChange", "", true);
            }
        }

        Session["CodeIDX"] = 程式編號;
    }
    #endregion

    #region 設定初始項目
    private void init_component()
    {
        //Dictionary<string, string> dicGlue = 固化結果Controller.GetAll外觀結果();
        //ddl基材.Items.Insert(0, new ListItem("全部", ""));
        Dictionary<string, string> dicGlue = 膠材類別維護Controller.GetAll主類別();
        ddl主類別.DataSource = dicGlue;
        ddl主類別.DataValueField = "Key";
        ddl主類別.DataTextField = "Value";
        ddl主類別.DataBind();
        ddl主類別.Items.Insert(0, new ListItem("請選擇", ""));

        Dictionary<string, string> dicProd = 產品原料表Controller.GetAll();
        ddl原料.DataSource = dicProd;
        ddl原料.DataValueField = "Key";
        ddl原料.DataTextField = "Value";
        ddl原料.DataBind();
        ddl原料.Items.Insert(0, new ListItem("請選擇", ""));

        txt實驗日期.Text = DateTime.Now.ToString("yyyy/MM/dd");

    }
    private void LoadData()
    {
        if (Request.QueryString["oid"] != null)//edit
        {
            int oid = Convert.ToInt32(Request.QueryString["oid"]);
            if (oid == 0) return;

            //編輯時，實驗編號與主次類別不允許修改
            //如果沒有實驗編號，就可開啟
            if (!string.IsNullOrWhiteSpace(txt實驗編號.Text))
            {
                txt實驗編號.Enabled = false;
                ddl主類別.Enabled = false;
                ddl次類別.Enabled = false;
            }

            RD製程實驗紀錄表 data = RD製程實驗紀錄表Controller.Get(oid);

            txt實驗日期.Text = data.日期.HasValue ? data.日期.Value.ToString("yyyy/MM/dd") : "";
            txt溫度.Text = data.溫度;
            txt濕度.Text = data.濕度;

            ddl主類別.Items.Clear();
            Dictionary<string, string> dicGlue = 膠材類別維護Controller.GetAll主類別();
            ddl主類別.DataSource = dicGlue;
            ddl主類別.DataValueField = "Key";
            ddl主類別.DataTextField = "Value";
            ddl主類別.DataBind();
            ddl主類別.Items.Insert(0, new ListItem("請選擇", ""));
            ddl主類別.SelectedValue = data.主類別;

            List<string> dicGlueSub = 膠材類別維護Controller.SelectListBy主類別(data.主類別).Select(x => x.次類別).ToList();
            if (dicGlueSub != null)
            {
                ddl次類別.DataSource = dicGlueSub;
                ddl次類別.DataBind();
            }
            ddl次類別.Items.Insert(0, new ListItem("請選擇", ""));
            ddl次類別.SelectedValue = data.次類別;

            txt實驗編號.Text = data.實驗編號;
            string 實驗步驟 = data.實驗步驟;
            //List<string> dlist = new List<string>();
            List<實驗區欄位> 實驗區list = new List<實驗區欄位>();
            if (!string.IsNullOrWhiteSpace(實驗步驟))
            {
                List<實驗區欄位> dlist = JsonConvert.DeserializeObject<List<實驗區欄位>>(實驗步驟);

                實驗區列表.DataSource = dlist;
                實驗區列表.DataBind();

                取得實驗區Total(dlist);
            }
        }
    }
    #endregion

    private void 取得實驗區Total(List<實驗區欄位> dlist)
    {
        //計算總和
        List<實驗區欄位> totallist = new List<實驗區欄位>();
        實驗區欄位 total = new 實驗區欄位();
        int 比例 = 0;
        int 秤重 = 0;
        foreach (實驗區欄位 a in dlist)
        {
            if (!string.IsNullOrWhiteSpace(a.比例) && !string.IsNullOrWhiteSpace(a.秤重量))
            {
                比例 += Convert.ToInt32(a.比例);
                秤重 += Convert.ToInt32(a.秤重量);
            }
        }
        total.比例 = 比例.ToString();
        total.秤重量 = 秤重.ToString();
        totallist.Add(total);

        Repeater1.DataSource = totallist;
        Repeater1.DataBind();
    }
    #region 取得PostBack控制項
    private Control getPostBackControl()
    {
        Control control = null;
        //first we will check the "__EVENTTARGET" because if post back made by       the controls
        //which used "_doPostBack" function also available in Request.Form collection.
        string ctrlname = Page.Request.Params["__EVENTTARGET"];
        if (ctrlname != null && ctrlname != String.Empty)
        {
            control = Page.FindControl(ctrlname);
        }
        // if __EVENTTARGET is null, the control is a button type and we need to
        // iterate over the form collection to find it
        else
        {
            string ctrlStr = String.Empty;
            Control c = null;
            foreach (string ctl in Page.Request.Form)
            {
                //handle ImageButton they having an additional "quasi-property" in their Id which identifies
                //mouse x and y coordinates
                if (ctl.EndsWith(".x") || ctl.EndsWith(".y"))
                {
                    ctrlStr = ctl.Substring(0, ctl.Length - 2);
                    c = Page.FindControl(ctrlStr);
                }
                else
                {
                    c = Page.FindControl(ctl);
                }
                if (c is System.Web.UI.WebControls.Button ||
                         c is System.Web.UI.WebControls.ImageButton)
                {
                    control = c;
                    break;
                }
            }
        }
        if (control != null)
            return control;
        else
            return null;

    }

    protected void ddl主類別_SelectedIndexChanged(object sender, EventArgs e)
    {
        string 主類別data = ddl主類別.SelectedValue;
        ddl次類別.Items.Clear();
        if (!string.IsNullOrWhiteSpace(主類別data))
        {
            List<string> dicGlueSub = 膠材類別維護Controller.SelectListBy主類別(主類別data).Select(x => x.次類別).ToList();
            if (dicGlueSub != null)
            {
                ddl次類別.DataSource = dicGlueSub;
                //ddl主類別.DataValueField = "Key";
                //ddl主類別.DataTextField = "Value";
                ddl次類別.DataBind();
            }
        }
        ddl次類別.Items.Insert(0, new ListItem("請選擇", ""));
    }
    protected void ddl次類別_SelectedIndexChanged(object sender, EventArgs e)
    {
        string 次類別data = ddl次類別.SelectedValue;
        int oid = Convert.ToInt32(Request.QueryString["oid"]);
        //第一次新增才指定實驗編號，其他編輯就維持，且無法修改。
        if (oid == 0)
        {
            //取得各類別最新一碼實驗編號
            txt實驗編號.Text = RD製程實驗紀錄表Controller.GetNewCustID(次類別data);
        }
    }
    #endregion


    //protected void GridView2_OnRowDataBound(object sender, GridViewRowEventArgs e)
    //{
    //    if (e.Row.RowType == DataControlRowType.DataRow)
    //    {
    //        if (!string.IsNullOrEmpty(e.Row.Cells[6].Text))//主鍵
    //        {
    //            Button 編輯按鈕 = (Button)e.Row.FindControl("編輯");

    //            編輯按鈕.OnClientClick = string.Format("location.href='../Pages/PRS_BaseMaterial_Edit.aspx?oid={0}'", e.Row.Cells[6].Text);


    //            HiddenField hf類型 = (HiddenField)e.Row.FindControl("hf類型");
    //            Label lbl = (Label)e.Row.FindControl("lbl類型");

    //            lbl.Text = hf類型.Value == "0" ? "基本材料" : "剪切測試基材";
    //        }


    //    }
    //}

    //protected void GridView2_RowDeleting(object sender, GridViewDeleteEventArgs e)
    //{
    //    if (e.Values["主鍵"] != null)
    //    {
    //        string ID = e.Values["主鍵"].ToString();
    //        if (!string.IsNullOrEmpty(ID))
    //        {
    //            //基材選項Controller.Del(Convert.ToInt32(ID));
    //            //GetGridViewData(PageSize, ucPager.PageIndex);
    //        }
    //    }
    //}

    //#region 取得頁數和綁定grid
    //protected void PagerChanged(object sender, EventArgs e)
    //{
    //    //PageSize = ucPager.PageSize;
    //    //GetGridViewData(PageSize, ucPager.PageIndex);
    //}
    //#endregion


    //protected void btnNewAdd_Click(object sender, EventArgs e)
    //{
    //    Response.Redirect("../Pages/PRS_BaseMaterial_Edit.aspx?oid=0");
    //}

    //#region 取得資料(GvgetData)
    //public void GetGridViewData(int pSize, int pIndex)
    //{
    //    //DataSet ds = 取得搜尋資料(pSize, pIndex);
    //    //var TotalCustDlist = 基材選項Controller.GetAll();

    //    //if (!string.IsNullOrWhiteSpace(ddl基材.SelectedValue))
    //    //{
    //    //    int 基材 = Convert.ToInt32(ddl基材.SelectedValue);
    //    //    TotalCustDlist = TotalCustDlist.Where(x => x.類型 == 基材);
    //    //}

    //    //if (!string.IsNullOrWhiteSpace(ddl材料.SelectedValue))
    //    //{
    //    //    string 材料 = ddl材料.SelectedValue;
    //    //    TotalCustDlist = TotalCustDlist.Where(x => x.材料.Contains(材料));
    //    //}

    //    ////CustDlist = CustDlist.Skip(ucPager.PageIndex * ucPager.PageSize).Take(ucPager.PageSize);
    //    //var CustDlist = TotalCustDlist.Skip(pIndex * pSize).Take(pSize);

    //    //GridView2.DataSource = CustDlist;
    //    //GridView2.DataBind();
    //    ////----------------------
    //    //int TotalColumns = TotalCustDlist.Count();
    //    //this.hidgvPageIndex.Value = Convert.ToString(pIndex);
    //    //docNo.Value = TotalColumns.ToString();
    //    //hidVirtualItemCount.Value = TotalColumns.ToString();

    //    //lit查詢總數.Text = TotalColumns.ToString();
    //    //ucPager.ItemTotal = TotalColumns;
    //    //ucPager.PageIndex = pIndex;
    //    //ucPager.LoadPager();
    //    //ucPager.Visible = true;

    //}
    //#endregion

    private class 實驗區欄位
    {
        public bool itemchk { get; set; }
        public int 序號 { get; set; }
        public string 原料名稱 { get; set; }
        public string 比例 { get; set; }
        public string 秤重量 { get; set; }
        public string 批號 { get; set; }
        public string 內容資料 { get; set; }


    }

    private List<實驗區欄位> 取得現有實驗區列表畫面資料()
    {
        Repeater[] rep = { 實驗區列表 };
        //CheckBox[] ck = { itemchk };
        string[] colum = { "實驗區_原料名稱", "實驗區_比例", "實驗區_秤重量", "實驗區_批號", "實驗區_內容資料" };//固定顯示欄位
        Label[] _lbl = new Label[colum.Length];

        List<實驗區欄位> List = new List<實驗區欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < colum.Length; x++)
                {
                    _lbl[x] = (Label)rep[i].Items[j].FindControl(colum[x].ToString());
                }
                CheckBox ck = (CheckBox)rep[i].Items[j].FindControl("itemchk");
                //隱藏欄位
                //HiddenField 違反法條編號 = (HiddenField)rep[i].Items[j].FindControl("違反法條編號");
                //HiddenField 違反法條_其他內容 = (HiddenField)rep[i].Items[j].FindControl("違反法條_其他內容");

                實驗區欄位 p = new 實驗區欄位();
                p.itemchk = ck.Checked;
                p.序號 = j;
                p.原料名稱 = _lbl[0].Text;
                p.比例 = _lbl[1].Text;
                p.秤重量 = _lbl[2].Text;
                p.批號 = _lbl[3].Text;
                p.內容資料 = _lbl[4].Text;

                List.Add(p);
            }
        }
        return List;
    }
    //-------------------
    protected void 實驗區修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        string[] colum = { "實驗區_原料名稱", "實驗區_比例", "實驗區_秤重量", "實驗區_批號", "實驗區_內容資料" };
        Label[] _lbl = new Label[colum.Length];

        List<實驗區欄位> qList = 取得現有實驗區列表畫面資料().ToList();
        Repeater rep = 實驗區列表;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    string script = string.Format("div實驗區Add('{0}','{1}','{2}','{3}','{4}','{5}');"
                        , selindex
                        , data.原料名稱
                        , data.比例
                        , data.秤重量
                        , data.批號
                        , data.內容資料
                        );
                    ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", script, true);
                }
                break;
        }
    }


    protected void 原料新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = 實驗區列表.Items.Count;
        List<實驗區欄位> qList = 取得現有實驗區列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid_實驗區editidx.Value))
        {
            int index = Int32.Parse(hid_實驗區editidx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.原料名稱 = hid_txt實驗區_原料名稱.Value;
                data.比例 = hid_txt實驗區_比例.Value;
                data.秤重量 = hid_txt實驗區_秤重量.Value;
                data.批號 = hid_txt實驗區_批號.Value;
                data.內容資料 = hid_txt實驗區_內容資料.Value;
            }
        }
        else
        {
            實驗區欄位 p = new 實驗區欄位();
            p.序號 = j++;
            p.原料名稱 = hid_txt實驗區_原料名稱.Value;
            p.比例 = hid_txt實驗區_比例.Value;
            p.秤重量 = hid_txt實驗區_秤重量.Value;
            p.批號 = hid_txt實驗區_批號.Value;
            p.內容資料 = hid_txt實驗區_內容資料.Value;

            qList.Add(p);
        }

        實驗區列表.DataSource = qList;
        實驗區列表.DataBind();

        取得實驗區Total(qList);

    }

    protected void 混合新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = 實驗區列表.Items.Count;
        List<實驗區欄位> qList = 取得現有實驗區列表畫面資料();
        //編輯模式
        if (!string.IsNullOrWhiteSpace(hid_實驗區editidx.Value))
        {
            int index = Int32.Parse(hid_實驗區editidx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.原料名稱 = hid_txt實驗區_原料名稱.Value;
                data.比例 = hid_txt實驗區_比例.Value;
                data.秤重量 = hid_txt實驗區_秤重量.Value;
                data.批號 = hid_txt實驗區_批號.Value;
                data.內容資料 = hid_txt實驗區_內容資料.Value;
            }
        }
        else
        {
            //string[] ary = ["Area手攪拌混合",
            //    "Area混合機D",
            //    "Area混合機H",
            //    "Area混合機PD",
            //    "Area混練機M",
            //    "Area混練機R",
            //    "Area混練機K",
            //    "Area混合機MT" ,
            //    "Area真空攪拌混合",
            //    "Area抽真空"];
            實驗區欄位 p = new 實驗區欄位();
            p.序號 = j++;
            p.原料名稱 = hid_txt實驗區_原料名稱.Value;
            p.比例 = "";
            p.秤重量 = "";
            p.批號 = "";
            p.內容資料 = hid_txt實驗區_內容資料.Value;

            qList.Add(p);
        }

        實驗區列表.DataSource = qList;
        實驗區列表.DataBind();
    }
    protected void 加熱新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = 實驗區列表.Items.Count;
        List<實驗區欄位> qList = 取得現有實驗區列表畫面資料();
        //編輯模式
        if (!string.IsNullOrWhiteSpace(hid_實驗區editidx.Value))
        {
            int index = Int32.Parse(hid_實驗區editidx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.原料名稱 = hid_txt實驗區_原料名稱.Value;
                data.比例 = hid_txt實驗區_比例.Value;
                data.秤重量 = hid_txt實驗區_秤重量.Value;
                data.批號 = hid_txt實驗區_批號.Value;
                data.內容資料 = hid_txt實驗區_內容資料.Value;
            }
        }
        else if (qList.Any(x => x.itemchk == true))//如果有任何一個有勾選
        {
            var datalst = qList.Where(x => x.itemchk == true).ToList();
            foreach (實驗區欄位 data in datalst)
            {
                data.內容資料 = hid_txt實驗區_內容資料.Value;
            }
        }
        else
        {
            實驗區欄位 p = new 實驗區欄位();
            p.序號 = j++;
            p.原料名稱 = "加熱";
            p.比例 = "";
            p.秤重量 = "";
            p.批號 = "";
            p.內容資料 = hid_txt實驗區_內容資料.Value;

            qList.Add(p);
        }

        實驗區列表.DataSource = qList;
        實驗區列表.DataBind();
    }

    protected void 冷卻新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = 實驗區列表.Items.Count;
        List<實驗區欄位> qList = 取得現有實驗區列表畫面資料();
        //編輯模式
        if (!string.IsNullOrWhiteSpace(hid_實驗區editidx.Value))
        {
            int index = Int32.Parse(hid_實驗區editidx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.原料名稱 = hid_txt實驗區_原料名稱.Value;
                data.比例 = hid_txt實驗區_比例.Value;
                data.秤重量 = hid_txt實驗區_秤重量.Value;
                data.批號 = hid_txt實驗區_批號.Value;
                data.內容資料 = hid_txt實驗區_內容資料.Value;
            }
        }
        else
        {
            實驗區欄位 p = new 實驗區欄位();
            p.序號 = j++;
            p.原料名稱 = "冷卻";
            p.比例 = "";
            p.秤重量 = "";
            p.批號 = "";
            p.內容資料 = hid_txt實驗區_內容資料.Value;

            qList.Add(p);
        }

        實驗區列表.DataSource = qList;
        實驗區列表.DataBind();
    }
    protected void 過濾新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = 實驗區列表.Items.Count;
        List<實驗區欄位> qList = 取得現有實驗區列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid_實驗區editidx.Value))
        {
            int index = Int32.Parse(hid_實驗區editidx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.原料名稱 = hid_txt實驗區_原料名稱.Value;
                data.比例 = hid_txt實驗區_比例.Value;
                data.秤重量 = hid_txt實驗區_秤重量.Value;
                data.批號 = hid_txt實驗區_批號.Value;
                data.內容資料 = hid_txt實驗區_內容資料.Value;
            }
        }
        else
        {
            實驗區欄位 p = new 實驗區欄位();
            p.序號 = j++;
            p.原料名稱 = "過濾";
            p.比例 = "";
            p.秤重量 = "";
            p.批號 = "";
            p.內容資料 = hid_txt實驗區_內容資料.Value;

            qList.Add(p);
        }

        實驗區列表.DataSource = qList;
        實驗區列表.DataBind();
    }


    protected void 實驗區新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = 實驗區列表.Items.Count;
        List<實驗區欄位> qList = 取得現有實驗區列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid_實驗區editidx.Value))
        {
            int index = Int32.Parse(hid_實驗區editidx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.原料名稱 = hid_txt實驗區_原料名稱.Value;
                data.比例 = hid_txt實驗區_比例.Value;
                data.秤重量 = hid_txt實驗區_秤重量.Value;
                data.批號 = hid_txt實驗區_批號.Value;
                data.內容資料 = hid_txt實驗區_內容資料.Value;
            }
        }
        //else
        //{
        //    實驗區欄位 p = new 實驗區欄位();
        //    p.序號 = j++;
        //    p.原料名稱 = "過濾";
        //    p.比例 = "";
        //    p.秤重量 = "";
        //    p.內容資料 = hid_txt實驗區_內容資料.Value;

        //    qList.Add(p);
        //}

        實驗區列表.DataSource = qList;
        實驗區列表.DataBind();
    }

    protected void btnSaveData_Click(object sender, EventArgs e)
    {
        try
        {
            儲存資料();
            ShowMsg_DirectPage("資料儲存成功!");
        }
        catch (Exception ce)
        {
            ShowMsg_DirectPage(ce.Message);
        }

    }

    private void 儲存資料()
    {
        int ID = 0;
        string oid = HttpUtility.HtmlDecode(Request.QueryString["oid"]);
        if (!string.IsNullOrWhiteSpace(oid))
        {
            ID = Save實驗記錄(Convert.ToInt32(oid));
        }
    }
    private int Save實驗記錄(int oid)
    {
        try
        {
            RD製程實驗紀錄表 Data = RD製程實驗紀錄表Controller.Select(oid);
            RD製程實驗紀錄表 主表 = null;
            if (Data != null)
            {
                主表 = Data;
            }
            else
            {
                主表 = new RD製程實驗紀錄表();
                主表.建立時間 = DateTime.Now;
                主表.建立人員 = (string)Session["ID"].ToString();
            }

            DateTime 實驗日期 = new DateTime();
            if (DateTime.TryParse(txt實驗日期.Text, out 實驗日期))
            {
                主表.日期 = 實驗日期;
            }

            主表.溫度 = HttpUtility.HtmlEncode(txt溫度.Text);
            主表.濕度 = HttpUtility.HtmlEncode(txt濕度.Text);
            主表.主類別 = HttpUtility.HtmlEncode(ddl主類別.SelectedValue);
            主表.次類別 = HttpUtility.HtmlEncode(ddl次類別.SelectedValue);
            主表.實驗編號 = HttpUtility.HtmlEncode(txt實驗編號.Text);

            List<實驗區欄位> qList = 取得現有實驗區列表畫面資料();
            主表.實驗步驟 = JsonConvert.SerializeObject(qList);

            主表.備註 = "";
            主表.修改時間 = DateTime.Now;
            主表.修改人員 = (string)Session["ID"].ToString();

            int ID = 0;
            if (Data != null)
            {
                ID = RD製程實驗紀錄表Controller.Update(RD製程實驗紀錄表Controller.entity, 主表);
            }
            else
            {
                ID = RD製程實驗紀錄表Controller.Add(主表);
            }
            return 0;
        }
        catch (Exception ce)
        {
            throw ce;
        }
    }
    private void ShowMsg_DirectPage(string msgstr, string direct_option = "y")
    {
        string just_direct = "location.href='../Pages/Menu.aspx';";
        string just_back = "history.back();";
        msgstr = msgstr.Replace("'", "").Replace('"', '”').Replace("(", "（").Replace(")", "）").Replace(";", "；");
        Response.Write(string.Format("<script language='javascript'>alert('{0}!!');{1}</script>", msgstr.ToString(), direct_option == "y" ? just_direct : just_back)); Response.End();
    }

    protected void cmdCancle_Click(object sender, EventArgs e)
    {
        Response.Redirect("../Pages/PRS_ExperimentRecord.aspx");
    }

    protected void cmdTest_Click(object sender, EventArgs e)
    {
        string test = mytest("987123.456", "{0:##.#}");
        string a = string.Empty;
    }
    public string mytest(string m_value, string format)
    {
        double value = Convert.ToDouble(m_value);
        return string.Format(CultureInfo.InvariantCulture, format, value);
    }

}

//public class test
//{
//    public string ToString(string? format)
//    {
//        return Number.FormatDouble(m_value, format, NumberFormatInfo.CurrentInfo);
//    }
//}