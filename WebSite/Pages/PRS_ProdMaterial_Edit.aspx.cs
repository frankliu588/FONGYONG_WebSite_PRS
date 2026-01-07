using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Controller;
using PCOController;
using PRSDataFactory;

public partial class PRS_ProdMaterial_Edit : System.Web.UI.Page
{
    protected static string 頁面名稱 = "原料維護編輯";
    private static string 程式編號 = "2";
    PRSEntities entities = new PRSEntities();

    int oid;
    string REMOTE_DISK = System.Web.Configuration.WebConfigurationManager.AppSettings["REMOTE_DISK"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            lbl使用者.Text = (string)Session["UserName"];
            lbl程式版本.Text = Sqlclass.取得程式版本();
            LoadData();
        }
        Session["CodeIDX"] = 程式編號;
    }


    private void LoadData()
    {
        if (Request.QueryString["oid"] != null)//edit
        {
            string oid = HttpUtility.HtmlDecode(Request.QueryString["oid"]);
            if (!string.IsNullOrWhiteSpace(oid) && oid != "0")
            {
                int Gid = Convert.ToInt32(oid);
                UploadFormdata.Visible = true;
                Load產品原料(Gid);
                LoadFile(Gid);
            }
            //else
            //    UploadFormdata.Visible = false;
        }
    }

    private void Load產品原料(int oid)
    {
        產品原料表 data = 產品原料表Controller.Select(oid);
        if (data != null)
        {
            txt編號.Text = HttpUtility.HtmlDecode(data.編號);
            txt名稱.Text = HttpUtility.HtmlDecode(data.名稱);
            //txt排序.Text = HttpUtility.HtmlDecode(data.排序.ToString());
            txt備註.Text = HttpUtility.HtmlDecode(data.備註);

            txt規格.Text = HttpUtility.HtmlDecode(data.規格);

            if (!string.IsNullOrWhiteSpace(data.主類別))
            {
                ddl主類別.SelectedValue = data.主類別;
                Checkddl次類別(data.主類別);

                //判斷是否存在次類別
                List<string> dlist = SelectItem(data.主類別);
                List<string> dicGlueSub = 產品原料表Controller.Get次類別By主類別(data.主類別);
                if (dicGlueSub.Count > 0)
                {
                    dlist.AddRange(dicGlueSub);//固定,與後面變動合併
                }
                if (dlist.Any(x => x.Contains(data.次類別)))
                {
                    ddl次類別.SelectedValue = HttpUtility.HtmlDecode(data.次類別);
                }
                else
                {
                    ddl次類別.SelectedValue = "Others";
                    txt次類別.Text = HttpUtility.HtmlDecode(data.次類別);
                }
            }
        }
    }

    protected void btn_CaseConfirm(object sender, EventArgs e)
    {
        try
        {
            儲存資料();
            ShowMsg_DirectPage("Save Success!");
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
            //判斷是否有重複[原料編號][原料名稱]
            string 編號 = HttpUtility.HtmlEncode(txt編號.Text);
            if (!string.IsNullOrWhiteSpace(編號))
            {
                if (oid == "0")//如果一開始資料庫內沒相同資料
                {
                    var 編號lst = 產品原料表Controller.GetAllItems().Select(x => x.編號).ToList();
                    var 名稱lst = 產品原料表Controller.GetAllItems().Select(x => x.名稱).ToList();
                    if (編號lst.Any(x => x.Contains(編號)) || 名稱lst.Any(x => x.Contains(編號)))
                    {
                        throw new Exception("[Raw Material Number] Duplicate!");
                    }
                }
                else//如果現有資料修改,判斷ID是否一致
                {
                    var 編號data = 產品原料表Controller.SelectBy編號(編號);
                    var 名稱data = 產品原料表Controller.GetAllItems().Where(x => x.名稱 == 編號).FirstOrDefault();
                    if ((編號data != null && 編號data.主鍵.ToString() != oid) || (名稱data != null && 名稱data.主鍵.ToString() != oid))//有存在DB，但與此筆不相同
                    {
                        throw new Exception("[Raw Material Number] Duplicate!");
                    }
                }
            }
            ID = Save產品原料維護(Convert.ToInt32(oid));
        }
    }

    #region 儲存
    private int Save產品原料維護(int oid)
    {
        try
        {
            產品原料表 Data = 產品原料表Controller.Select(oid);
            產品原料表 主表 = null;
            if (Data != null)
            {
                主表 = Data;
            }
            else
            {
                主表 = new 產品原料表();
                主表.修改時間 = DateTime.Now;
                主表.修改人員 = (string)Session["ID"].ToString();
                主表.是否刪除 = "N";
            }

            主表.編號 = HttpUtility.HtmlEncode(txt編號.Text);
            主表.名稱 = HttpUtility.HtmlEncode(txt名稱.Text);
            //主表.排序 = string.IsNullOrWhiteSpace(txt排序.Text) ? 0 : Convert.ToInt32(HttpUtility.HtmlEncode(txt排序.Text));
            主表.備註 = HttpUtility.HtmlEncode(txt備註.Text);
            主表.修改時間 = DateTime.Now;
            主表.修改人員 = (string)Session["ID"].ToString();

            主表.主類別 = ddl主類別.SelectedValue;
            if (ddl次類別.SelectedValue == "Others")
            {
                主表.次類別 = HttpUtility.HtmlEncode(txt次類別.Text);
            }
            else
            {
                主表.次類別 = ddl次類別.SelectedValue;
            }
            主表.規格 = HttpUtility.HtmlEncode(txt規格.Text);
            if (!string.IsNullOrEmpty(HidFileName.Value))
            {
                主表.檔案名稱 = HidFileName.Value;
            }

            int ID = 0;
            if (Data != null)
            {
                ID = 產品原料表Controller.Update(產品原料表Controller.entity, 主表);
            }
            else
            {
                ID = 產品原料表Controller.Add(主表);
            }
            return 0;
        }
        catch (Exception ce)
        {
            throw ce;
        }
    }

    #endregion

    private void ShowMsg_DirectPage(string msgstr, string direct_option = "y")
    {
        string just_direct = "location.href='../Pages/PRS_ProdMaterial.aspx?k=1';";
        string just_back = "history.back();";
        msgstr = msgstr.Replace("'", "").Replace('"', '”').Replace("(", "（").Replace(")", "）").Replace(";", "；");
        Response.Write(string.Format("<script language='javascript'>alert('{0}!!');{1}</script>", msgstr.ToString(), direct_option == "y" ? just_direct : just_back)); Response.End();
    }
    #region 
    private void LoadFile(int oid)
    {
        var 檔案lst = 產品原料表Controller.SelectListBy主鍵(oid);
        if (檔案lst.FirstOrDefault() != null && !string.IsNullOrEmpty(檔案lst.FirstOrDefault().檔案名稱))
        {
            HidFileName.Value = 檔案lst.FirstOrDefault().檔案名稱;
            Repeater.DataSource = 檔案lst;
            Repeater.DataBind();
        }
        else
        {
            Repeater.DataSource = null;
            Repeater.DataBind();
        }
    }
    protected void Upload_ItemCommand(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                //產品原料表Controller.Del(id);
                //int oid = Convert.ToInt32(Request.QueryString["oid"]);
                var data = 產品原料表Controller.Select(id);
                data.檔案名稱 = null;
                HidFileName.Value = null;
                產品原料表Controller.Update(產品原料表Controller.entity, data);
                LoadFile(id);
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                //DownloadFile(dlid);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload.HasFile)
            {
                //if (FileUpload.FileName.Length >= 100) throw new Exception("FileName Limit 100。");
                //if (產品原料表Controller.CheckSameFileNameExist(REMOTE_DISK, FileUpload)) throw new Exception("Exist Same File ! Please Change FileName Then Try Again!");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (oid != 0)
                {
                    var data = 產品原料表Controller.Select(oid);
                    data.檔案名稱 = FileUpload.FileName;
                    產品原料表Controller.Update(產品原料表Controller.entity, data);

                    //產品原料表Controller.AddFileToServer(REMOTE_DISK, FileUpload);

                    //HidFileName.Value = FileUpload.FileName;
                    //lbl.Text = Server.MapPath(REMOTE_DISK);
                    LoadFile(oid);
                }
                else
                {
                    HidFileName.Value = FileUpload.FileName;

                    AddFileToServer(REMOTE_DISK, FileUpload);
                    List<產品原料表> alist = new List<產品原料表>();
                    產品原料表 a = new 產品原料表();
                    a.檔案名稱 = FileUpload.FileName;
                    a.主鍵 = 0;
                    alist.Add(a);

                    Repeater.DataSource = alist;
                    Repeater.DataBind();
                }
       
                //throw new Exception("Please Input Data First,Then Add File!");

            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            ShowMsg_DirectPage(ce.Message, "n");
        }
    }

    protected void DownloadFileInServer(object id)
    {
        try
        {
            int downId = Convert.ToInt32(id);
            產品原料表 Pdata = 產品原料表Controller.Select(downId);
            if (!string.IsNullOrEmpty(Pdata.檔案名稱))
            {
                string FullFileName = string.Format("{0}\\_RM\\{1}", REMOTE_DISK, Pdata.檔案名稱);
                FileInfo fi = new FileInfo(FullFileName);
                if (fi.Exists)
                {
                    byte[] data = System.IO.File.ReadAllBytes(FullFileName);
                    Response.ClearContent();
                    Response.ClearHeaders();
                    Response.AddHeader("Content-Disposition", "attachment; filename=" + HttpUtility.UrlEncode(Pdata.檔案名稱));
                    Response.BinaryWrite(data);
                    Response.Flush();
                    Response.End();
                }
            }
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("DownloadFileInServer", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "Edit Raw Materials Data[DownloadFileInServer]錯誤", null);
        }
    }
    protected void DelFileInServer(object id)
    {
        try
        {
            int downId = Convert.ToInt32(id);
            產品原料表 data = 產品原料表Controller.Select(downId);
            if (!string.IsNullOrEmpty(data.檔案名稱))
            {
                string FolderPath = System.Web.Hosting.HostingEnvironment.MapPath("/Attachment");
                string FullFileName = string.Format("{0}//_RM//{1}", FolderPath, data.檔案名稱);
                FileInfo fi = new FileInfo(FullFileName);
                if (fi.Exists)
                {
                    fi.Delete();
                }
            }
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("DelFileInServer", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "Edit Raw Materials Data[DelFileInServer]錯誤", null);
        }

    }


    protected void ddl主類別_SelectedIndexChanged(object sender, EventArgs e)
    {
        string 主類別data = ddl主類別.SelectedValue;
        //ddl次類別.Items.Clear();
        //if (!string.IsNullOrWhiteSpace(主類別data))
        //{
        //    List<string> lst = SelectItem(主類別data);
        //    lst.Add("Others");
        //    List<string> dicGlueSub = 產品原料表Controller.Get次類別By主類別(主類別data);
        //    if (dicGlueSub != null)
        //    {
        //        lst.AddRange(dicGlueSub);//固定,與後面變動合併
        //        ddl次類別.DataSource = lst.Distinct();
        //        ddl次類別.DataBind();
        //    }
        //}
        //ddl次類別.Items.Insert(0, new ListItem("Select", ""));
        Checkddl次類別(主類別data);
    }
    private List<string> SelectItem(string 主類別data)
    {
        List<string> lst = new List<string>();

        switch (主類別data.ToLower())
        {
            case "liquid":
                lst.Add("Epoxy");
                lst.Add("PU");
                lst.Add("Silicone");
                lst.Add("UV");
                lst.Add("Acrylate");
                break;
            case "solid":
                lst.Add("Aluminum Oxide");
                lst.Add("Aluminum Trihydrate");
                lst.Add("Calcium Carbonate");
                lst.Add("Carbon Black");
                lst.Add("Calcium Silicate");
                break;
        }
        return lst;
    }

    private void Checkddl次類別(string 主類別data)
    {
        ddl次類別.Items.Clear();
        if (!string.IsNullOrWhiteSpace(主類別data))
        {
            List<string> lst = SelectItem(主類別data);
            lst.Add("Others");
            List<string> dicGlueSub = 產品原料表Controller.Get次類別By主類別(主類別data);
            if (dicGlueSub != null)
            {
                lst.AddRange(dicGlueSub);//固定,與後面變動合併
                ddl次類別.DataSource = lst.Distinct();
                ddl次類別.DataBind();
            }
        }
        ddl次類別.Items.Insert(0, new ListItem("Select", ""));
    }
    #endregion

    //為了除錯確認外部磁碟法無法寫入原因，獨立出來撰寫測試。
    //2025.01.25確認為NAS沒加入IIS_IUSRS權限，故無法寫入，等確認後再修改後續，新需求先行上版
    public void AddFileToServer(string Remote_Disk, FileUpload fu)
    {
        try
        {
            //string serPath = Server.MapPath("~/Attachment");
            string FolderPath = System.Web.Hosting.HostingEnvironment.MapPath("/Attachment");
            //txt備註.Text = serPath;
            if (!string.IsNullOrEmpty(Remote_Disk) && fu.FileBytes.Length > 0)
            {
                string PathName = string.Format("{0}//_RM//", FolderPath);
                string FullFileName = string.Format("{0}//_RM//{1}", FolderPath, fu.FileName);
                if (!Directory.Exists(PathName))
                {
                    Directory.CreateDirectory(PathName);
                }
                byte[] data = fu.FileBytes;
                FileInfo fi = new FileInfo(FullFileName);
                if (!fi.Exists)
                {
                    FileStream fs = new FileStream(FullFileName, FileMode.Create);
                    fs.Write(data, 0, data.Length);
                    fs.Close();
                    //fi.CopyTo(FullFileName);
                }
            }
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("LoadData", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "AddFileToServer[LoadData]錯誤", null);
        }
    }



}