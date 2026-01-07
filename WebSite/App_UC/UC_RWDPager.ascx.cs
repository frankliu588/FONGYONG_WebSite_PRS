using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
//robbiewu 2019.10
public partial class App_UC_UC_RWDPager : System.Web.UI.UserControl
{
    public event EventHandler ExecCommand;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (dlPageSize.Items.Count == 0)
        {
            SetPageSize();
        }
    }

    public void SetPageSize()
    {
        //設定一開始有一頁，之後會更新
        SetdlPageSize();
        dlPageIndex.Items.Add(new ListItem("1", "1"));
        //LoadPager();//讓一開始就Load一次，當有資料時可以順利設定頁面下拉選單選項 by-how
    }
    //--------------------
    public void SetdlPageIndex()
    {
        int Cnt = Convert.ToInt16(hidPageCnt.Value);
        dlPageIndex.Items.Clear();
        for (int i = 1; i <= Cnt; i++)
        {
            dlPageIndex.Items.Add(new ListItem(i.ToString(), i.ToString()));
        }
    }
    private void SetdlPageSize()
    {
        //string[] PageSize = { "10", "20", "30", "40" };
        string[] PageSize = { "10", "20", "50", "100" };
        dlPageSize.Items.Clear();
        foreach (string size in PageSize)
        {
            dlPageSize.Items.Add(new ListItem(size, size));
        }
        dlPageSize.SelectedIndex = 0;
        hidPageSize.Value = dlPageSize.SelectedValue;
    }
    //--------------------
    protected void PageIndexChanged(object sender, CommandEventArgs e)
    {
        //換分頁  
        try
        {
            switch (e.CommandArgument.ToString())
            {
                case "First":
                    hidPageIndex.Value = "0";
                    dlPageIndex.SelectedIndex = 0;
                    break;

                case "Prev":
                    // int ipage =
                    if (Convert.ToInt16(hidPageIndex.Value) > 0)
                    {
                        hidPageIndex.Value = (Convert.ToInt16(hidPageIndex.Value) - 1).ToString();
                        dlPageIndex.SelectedIndex = Convert.ToInt16(hidPageIndex.Value);
                    }
                    break;

                case "Next":
                    if (Convert.ToInt16(hidPageCnt.Value) > (Convert.ToInt16(hidPageIndex.Value) + 1))
                    {
                        hidPageIndex.Value = (Convert.ToInt16(hidPageIndex.Value) + 1).ToString();
                        dlPageIndex.SelectedIndex = Convert.ToInt16(hidPageIndex.Value);
                    }
                    break;

                case "Last":
                    hidPageIndex.Value = (Convert.ToInt16(hidPageCnt.Value) - 1).ToString();
                    dlPageIndex.SelectedIndex = dlPageIndex.Items.Count - 1;
                    break;
                default:
                    hidPageIndex.Value = (Convert.ToInt16(e.CommandArgument) - 1).ToString();
                    dlPageIndex.SelectedIndex = Convert.ToInt16(e.CommandArgument) - 1;
                    break;
            }
        }
        catch (Exception ex)
        {
            string why = ex.Message;
        }

        if (ExecCommand != null)
        {
            ExecCommand(this, EventArgs.Empty);
        }
        LoadPager();
    }

    public void LoadPager()
    {
        int iTotal = Convert.ToInt32(hidItemTotal.Value);
        int iPageSize = Convert.ToInt16(hidPageSize.Value);
        int iPageIndex = Convert.ToInt16(hidPageIndex.Value);

        iPageSize = iPageSize == 0 ? 1 : iPageSize;
        int iPageCnt = (iTotal / iPageSize) + ((iTotal % iPageSize) == 0 ? 0 : 1);// Convert.ToInt16(hidPageCnt.Value);
        hidPageCnt.Value = iPageCnt.ToString();

        if (iPageIndex == 0 && iPageCnt != 0)
        {
            SetdlPageIndex();
            dlPageIndex.SelectedIndex = 0;
        }
    }

    protected void dlPageIndex_SelectedIndexChanged(object sender, EventArgs e)
    {
        hidPageIndex.Value = (Convert.ToInt16(dlPageIndex.SelectedValue) - 1).ToString();
        if (ExecCommand != null)
        {
            ExecCommand(this, EventArgs.Empty);
        }
        LoadPager();
    }
    protected void dlPageSize_SelectedIndexChanged(object sender, EventArgs e)
    {
        hidPageSize.Value = dlPageSize.SelectedValue.ToString();
        hidPageIndex.Value = "0";
        if (ExecCommand != null)
        {
            ExecCommand(this, EventArgs.Empty);
        }
        //robbiewu PAGE變化同步變更INDEX
        LoadPager();
        SetdlPageIndex();
    }

    public int PageCnt
    {
        set { hidPageCnt.Value = value.ToString(); }
        get { return Convert.ToInt16(hidPageCnt.Value); }
    }

    public int PageSize
    {
        set { hidPageSize.Value = value.ToString(); }
        get { return Convert.ToInt16(hidPageSize.Value); }
    }

    public int ItemTotal
    {
        set { hidItemTotal.Value = value.ToString(); }
    }

    public int PageIndex
    {
        set { hidPageIndex.Value = value.ToString(); }
        get { return Convert.ToInt16(hidPageIndex.Value); }
    }

}