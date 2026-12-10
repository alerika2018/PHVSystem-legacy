using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;
using System.Globalization;

namespace PHVManagement
{
    public partial class Bonus : System.Web.UI.Page
    {
        Functions func = new Functions();
        Conn conn = new Conn();
        string sSQL = "";
        SqlConnection oConSQL;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false)
            {
                //Controles no soportados en mozilla firefox e Internet Explorer 
                if (Convert.ToString(Session["browser"]) != "InternetExplorer" )// & Convert.ToString(Session["browser"]) != "Firefox")
                {
                    divDateButton.Attributes.Remove("class");
                    divDateButton.Attributes.Add("class", "");
                    divDate.Attributes.Remove("Class");
                    divDate.Attributes.Add("class", "col-lg-12");
                    divDateButton.Visible = false;
                    CalendarExtender1.TargetControlID = "hdnDateExtender";
                }

                if (Convert.ToBoolean(Session["ViewEveryoneInfo"]) == true)
                {
                    ddlArtist.Enabled = true;
                    ddlArtist.SelectedIndex = ddlArtist.Items.IndexOf(ddlArtist.Items.FindByValue(Convert.ToString("")));
                }
                else
                {
                    SqlDataSourceArtist.DataBind();
                    ddlArtist.DataBind();
                    ddlArtist.SelectedIndex = ddlArtist.Items.IndexOf(ddlArtist.Items.FindByValue(Convert.ToString(Session["id_Artist_checkin"])));
                    ddlArtist.Enabled = false;
                }
            }
        }

        protected void cmdConfirmDelete_Click(object sender, EventArgs e)
        {
            try
            {                
                 oConSQL = conn.SQLOpenConnection();
                HiddenField hdnId = GridViewBonus.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnId") as HiddenField;                

                sSQL = "Spd_DeleteArtistBonus " + hdnId.Value + "," + Session["id_user"];

                conn.SQLExecCommand(oConSQL, sSQL);
                conn.SQLCloseConnection(oConSQL);

                SqlDataSourceBonus.DataBind();
                GridViewBonus.DataBind();

                lblMsgModal.Text = "Bonus has been deleted.";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
      
        protected void CleanForm()
        {
            ddlArtist.SelectedIndex = ddlArtist.Items.IndexOf(ddlArtist.Items.FindByValue(Convert.ToString("")));
            ddlStudio.SelectedIndex = ddlStudio.Items.IndexOf(ddlStudio.Items.FindByValue(Convert.ToString("")));
            txtDate.Text = "";
            txtAmount.Text = "";
            txtDescription.Text = "";
        }

        protected string CheckInfo()
        {
            if (Convert.ToInt32(ddlArtist.SelectedItem.Value) == 0)
            {
                return "Select an artist";
            }
            if (Convert.ToInt32(ddlStudio.SelectedItem.Value) == 0)
            {
                return "Select an studio";
            }
            CultureInfo enUS = new CultureInfo("en-US");
            //string dateString;
            DateTime dateValue;
            if (Convert.ToString(Session["browser"]) != "InternetExplorer")
            { 
                if (DateTime.TryParseExact(Convert.ToDateTime(txtDate.Text).ToString("MM/dd/yyyy"), "MM/dd/yyyy", enUS, DateTimeStyles.None, out dateValue) == false)
                {
                    return "Select a valid date using mm/dd/yyyy format";
                }
            }
            else
            {
                if (DateTime.TryParseExact(txtDate.Text, "MM/dd/yyyy", enUS, DateTimeStyles.None, out dateValue) == false)
                {
                    return "Select a valid date using mm/dd/yyyy format";
                }
            }
            if (txtDescription.Text.Trim()=="")
            {
                return "Insert a description";
            }
            return "";
        }

        protected void lnkUpSaveBonus_Click(object sender, EventArgs e)
        {
 try
            {
                string sMsg = CheckInfo();                
                if (sMsg != "")
                {
                    lblMsgModal.Text = sMsg;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                               
                SqlConnection oConSQL = conn.SQLOpenConnection();

                sSQL = "Spd_AddBonus " + ddlArtist.SelectedItem.Value + "," + ddlStudio.SelectedItem.Value + ",'";
                sSQL += txtDate.Text + "','" + txtAmount.Text + "','" + txtDescription.Text.Trim().Replace("'", "") + "'," + Session["id_user"];

                conn.SQLExecCommand(oConSQL, sSQL);
                conn.SQLCloseConnection(oConSQL);

                CleanForm();
                SqlDataSourceBonus.DataBind();
                GridViewBonus.DataBind();
                lblMsgModal.Text = "Bonus has been saved.";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
        protected void lnkDelete_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((LinkButton)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Delete').modal('show');", true);
        }
    }
}