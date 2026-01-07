using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;
using System.Web.UI.WebControls;

namespace Controller
{
    public class Funclass
    {
   
        public static List<Modelclass.PropDisplay> Assign(List<System.Web.UI.HtmlControls.HtmlGenericControl> hgc = null, List<RadioButtonList> rbl = null)
        {
            List<Modelclass.PropDisplay> DisplayList = new List<Modelclass.PropDisplay>();
            string[] data_idx = { "0", "1", "2", "3", "4"
                                , "5","6"
                                , "7","8"};
            DisplayList.Clear();
            try
            {
                if (hgc != null && (data_idx.Length != hgc.Count)) return DisplayList;
                if (rbl != null && (data_idx.Length != rbl.Count)) return DisplayList;
                for (int i = 0; i < data_idx.Length; i++)
                {
                    Modelclass.PropDisplay pd = new Modelclass.PropDisplay();
                    pd.lbl = hgc != null ? hgc[i] : null;
                    pd.rb = rbl != null ? rbl[i] : null;
                    pd.權限代碼 = data_idx[i];
                    DisplayList.Add(pd);
                }
                return DisplayList;
            }
            catch (Exception ex)
            {
                Log_Error_Controller.Log_Add("Funclass_Assign：" + ex.Source, ex.Message, ex.StackTrace, ex.InnerException != null ? ex.InnerException.Message : "", ex.HelpLink);
                return DisplayList;
            }
        }
    }
}
