using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;
using System.Web.UI.HtmlControls;


namespace PHVManagement
{
    public partial class Stores : System.Web.UI.Page
    {
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void btnUpdate_Click(object sender, ImageClickEventArgs e)
        {
            
            GridViewRow Row = ((ImageButton)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
        }

        protected void GridStores_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            Conn Conn = new Conn();
            SqlConnection oConSQL;
            oConSQL = Conn.SQLOpenConnection();
            try
            {   
                DropDownList ddlStates = (GridStores.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("ddlStates") as DropDownList);
                if (Convert.ToInt32(ddlStates.SelectedItem.Value) == 0)
                {                    
                    lblMsgModal.Text = "Select a state.";                   
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                Label lblStore = (GridStores.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblStore") as Label);
                HtmlTextArea txtaddress = (GridStores.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtaddress") as HtmlTextArea);
                HtmlInputControl txtCity = (GridStores.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtCity") as HtmlInputControl);
                TextBox txtZip = (GridStores.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtZip") as TextBox);
                HtmlInputControl txtPhone = (GridStores.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtPhone") as HtmlInputControl);
                TextBox txtMail = (GridStores.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtMail") as TextBox);
                
                SqlCommand sCommandSQL = new SqlCommand();               

                sCommandSQL.CommandType = CommandType.StoredProcedure;
                sCommandSQL.Connection = oConSQL;
                sCommandSQL.CommandText = "Spd_UpdateStores";

                sCommandSQL.Parameters.AddWithValue("cname", lblStore.Text);
                sCommandSQL.Parameters.AddWithValue("cAdress", txtaddress.Value);
                sCommandSQL.Parameters.AddWithValue("id_state", ddlStates.SelectedItem.Value);
                sCommandSQL.Parameters.AddWithValue("cCity", txtCity.Value);
                sCommandSQL.Parameters.AddWithValue("zip", txtZip.Text);
                sCommandSQL.Parameters.AddWithValue("phone", txtPhone.Value);
                sCommandSQL.Parameters.AddWithValue("mail", txtMail.Text);

                sCommandSQL.ExecuteNonQuery();

                Conn.SQLCloseConnection(oConSQL);
                lblMsgModal.Text= "Updated";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);           
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

       
    }
}