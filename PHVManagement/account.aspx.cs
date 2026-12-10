using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;

namespace PHVManagement
{
    public partial class account : System.Web.UI.Page
    {
        public SqlConnection oConSQL;        
        public Conn conn = new Conn();
        public string sSQL = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                SqlDataReader dr;
                try
                {
                    SQDSStates.DataBind();
                    ddlStates.DataBind();
                    oConSQL = conn.SQLOpenConnection();
                    sSQL = "Spd_GetInfoAccountUser " + Session["id_user"];
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();

                    lblUser.Text = Convert.ToString(dr["cuser"]);
                    txtName.Text = Convert.ToString(dr["cnameuser"]);
                    txtMail.Text = Convert.ToString(dr["cmail"]);
                    txtMobile.Text = Convert.ToString(dr["ccellphone"]);
                    if (dr["day"] != System.DBNull.Value)
                    {
                        ddlDay.SelectedIndex = ddlDay.Items.IndexOf(ddlDay.Items.FindByValue(Convert.ToString(dr["day"])));
                    }
                    if (dr["month"] != System.DBNull.Value)
                    { 

                        ddlMonth.SelectedIndex = ddlMonth.Items.IndexOf(ddlMonth.Items.FindByValue(Convert.ToString(dr["month"])));
                    }
                    if (Convert.ToInt32(dr["id_artist"])!= 0)
                    {
                        PanelAddress.Visible = true;
                        if (dr["cadress"] != System.DBNull.Value)
                        {
                            txtAddress.Text = Convert.ToString(dr["cadress"]);
                        }
                        if (dr["id_state"] != System.DBNull.Value)
                        {
                            ddlStates.SelectedIndex = ddlStates.Items.IndexOf(ddlStates.Items.FindByValue(Convert.ToString(dr["id_state"])));
                        }
                        if (dr["ccity"] != System.DBNull.Value)
                        {
                            txtCity.Text = Convert.ToString( dr["ccity"]);
                        }
                        if (dr["ccp"] != System.DBNull.Value)
                        {
                            txtZipcode.Text = Convert.ToString(dr["ccp"]);
                        }
                    }
                    else
                    {
                        PanelAddress.Visible = false;
                    }
                    dr.Close();
                    conn.SQLCloseConnection(oConSQL);
                }
                catch (Exception ex)
                {
                    if (oConSQL.State == ConnectionState.Open)
                    {
                        conn.SQLCloseConnection(oConSQL);
                    }
                    lblMsg.Text = ex.Message;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_message').modal('show');", true);
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                string sBirthday="";
                oConSQL = conn.SQLOpenConnection();

                if (ddlDay.SelectedItem.Value != "" & ddlMonth.SelectedItem.Value != "")
                {
                    sBirthday = Convert.ToString(ddlMonth.SelectedItem.Value) + "/" + Convert.ToString(ddlDay.SelectedItem.Value) + "/1900";
                }
                sSQL = "Spd_updateAccount '" + lblUser.Text.Trim() + "','" + txtName.Text.Trim() + "','" + txtMail.Text.Trim() + "','" + txtMobile.Text.Trim();
                sSQL += "','" + sBirthday + "','" + txtAddress.Text.Trim().Replace("'", "") + "'," + ddlStates.SelectedItem.Value + ",'";
                sSQL += txtCity.Text.Trim().Replace("'", "") + "','" + txtZipcode.Text + "'";
                conn.SQLExecCommand(oConSQL, sSQL);
                lblMsg.Text = "Information Updated";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_message').modal('show');", true);
            }
            catch(Exception ex)
            {
                if (oConSQL.State == ConnectionState.Open)
                {
                    conn.SQLCloseConnection(oConSQL);
                }
                lblMsg.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_message').modal('show');", true);
            }
            
        }
    }
}