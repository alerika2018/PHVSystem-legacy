using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;

// ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_NewArtist').modal('show');", true);

namespace PHVManagement
{
    public partial class Artists : System.Web.UI.Page
    {
        Conn conn = new Conn();
        SqlConnection oConSQL;                
        SqlCommand oCommand = new SqlCommand();
        SqlDataReader dr;
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack != false)
            {
                //Controles no soportados en mozilla firefox e Internet Explorer 
               if( Convert.ToString(Session["browser"])!= "InternetExplorer")// & Convert.ToString(Session["browser"]) != "Firefox")
                {
                    //divInitDateButton.Attributes["Class"] = "hidden";
                    //divEndDateButton.Attributes["Class"] = "hidden";
                    //divInitDateTextBox.Attributes["Class"]= "col-md-12";
                    //divEndDateTextBox.Attributes["Class"]= "col-md-12";

                    CalendarExtender1.TargetControlID = "hdnDateExtender";
                    CalendarExtender2.TargetControlID = "hdnDateExtender2";

                    divInitDateButton.Visible = false;
                    divEndDateButton.Visible = false;
                }
            }
        }

        protected void lnkUpSave_Click(object sender, EventArgs e)
        {
 string sMsg = Validations();
            if (sMsg != "")
            {
                lblmsgStatic.Text = sMsg;
                return;
            }
            else
            {
                try
                {
                    Int32 id_artist = 0;
                    if (hdn_id_artist.Value != "")
                    {
                        id_artist = Convert.ToInt32(hdn_id_artist.Value);
                    }
                    oConSQL = conn.SQLOpenConnection();                    
                    oCommand.Connection = oConSQL;
                    oCommand.CommandType = CommandType.StoredProcedure;
                    oCommand.CommandText = "Spd_BS_SaveArtist";

                    int i = 0;
                    string sHomeStores = "";
                    string sBirthday = "";
                    if (Convert.ToInt16(ddlMonth.Value) != 0 && Convert.ToInt16(ddlDay.Value) != 0)
                    {
                        sBirthday = Convert.ToString(ddlMonth.Value) + "/" + Convert.ToString(ddlDay.Value) + "/1900";
                    }

                    do
                    {
                        if (chkStudios.Items[i].Selected == true)
                        {
                            sHomeStores += chkStudios.Items[i].Text + ",";
                        }
                        i++;
                    } while (i < chkStudios.Items.Count);

                    oCommand.Parameters.AddWithValue("id_system", Session["id_system"]);
                    oCommand.Parameters.AddWithValue("id_Artist", id_artist);
                    oCommand.Parameters.AddWithValue("cNameArtist", txtName.Value);
                    oCommand.Parameters.AddWithValue("cCellPhone", txtMobile.Value);
                    oCommand.Parameters.AddWithValue("cAdress", txtAddress.Value);
                    oCommand.Parameters.AddWithValue("id_State", ddlStates.SelectedItem.Value);
                    oCommand.Parameters.AddWithValue("cCity", txtCity.Value);
                    oCommand.Parameters.AddWithValue("cCp", txtZipcode.Value);
                    oCommand.Parameters.AddWithValue("dInitDate", TxtBeginDate.Text);
                    oCommand.Parameters.AddWithValue("dFinalDate", txtEndDate.Text);
                    oCommand.Parameters.AddWithValue("id_position", 0);
                    oCommand.Parameters.AddWithValue("cmail", txtEmail.Text);
                    oCommand.Parameters.AddWithValue("dBirthday", sBirthday);
                    oCommand.Parameters.AddWithValue("HomeStores", sHomeStores);

                    dr = oCommand.ExecuteReader();
                    dr.Read();
                    string sMsgSaving = dr.GetString(0);
                    conn.SQLCloseConnection(oConSQL);
                    if (lblModalTitle.Text == "New artist" & sMsgSaving == "Artist saved")
                    {
                        CleanFields();
                        lblmsgStatic.Text = "Information saved";
                        //SqlDataSource1.DataBind();
                        //GridViewArtist.DataSourceID = null;
                        //GridViewArtist.DataSource = SqlDataSource1;
                        //GridViewArtist.DataBind();

                    }
                    else
                    {
                        lblmsgStatic.Text = sMsgSaving;
                    }

                    if (lblModalTitle.Text == "Edit artist information" & sMsgSaving == "Artist updated")
                    {
                        lblmsgStatic.Text = "Information updated";
                    }
                    else
                    {
                        lblmsgStatic.Text = sMsgSaving;
                    }
                }
                catch (Exception ex)
                {
                    if (oConSQL.State == ConnectionState.Open)
                    {
                        conn.SQLCloseConnection(oConSQL);
                    }
                    lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
            }
        }
        //protected void btnSave_Click(object sender, EventArgs e)
        //{            
           

        //}

        protected void btnInactive_Click(object sender, EventArgs e)
        {
            Response.Redirect("InactiveArtists");
        }
        protected void btnClose_Click(object sender, EventArgs e)
        {
            Response.Redirect("Artists");
        }

        protected void lnkEdit_Click(object sender, EventArgs e)
        {
            CleanFields();
            try
            {
                GridViewRow Row = ((LinkButton)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                lblModalTitle.Text = "Edit artist information";

                Label lblId = (GridViewArtist.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblid") as Label);
                hdn_id_artist.Value = lblId.Text;
                oConSQL = conn.SQLOpenConnection();
                string s = "Spd_BS_GetArtistPersonalData " + lblId.Text;
                dr = conn.SQLOpenRd(oConSQL, s);
                dr.Read();

                txtName.Value = Convert.ToString(dr["cnameartist"]);
                txtMobile.Value = Convert.ToString(dr["mobile"]);
                txtAddress.Value = Convert.ToString(dr["cadress"]);
                ddlStates.SelectedIndex = ddlStates.Items.IndexOf(ddlStates.Items.FindByValue(Convert.ToString(dr["id_state"])));
                txtZipcode.Value = Convert.ToString(dr["zipcode"]);
                txtCity.Value = Convert.ToString(dr["ccity"]);
                txtEmail.Text = Convert.ToString(dr["cmail"]);
                ddlMonth.SelectedIndex = ddlMonth.Items.IndexOf(ddlMonth.Items.FindByValue(Convert.ToString(dr["month"])));
                ddlDay.SelectedIndex = ddlDay.Items.IndexOf(ddlDay.Items.FindByValue(Convert.ToString(dr["month"])));
                if (Convert.ToString(Session["browser"]) != "InternetExplorer")
                {
                    if (dr["dinitdate"] != null && Convert.ToString(dr["dinitdate"]) != "")
                        TxtBeginDate.Text = Convert.ToString(Convert.ToDateTime(dr["dinitdate"]).ToString("yyyy-MM-dd"));
                    if (dr["dfinaldate"] != null && Convert.ToString(dr["dfinaldate"]) != "")
                        txtEndDate.Text = Convert.ToString(Convert.ToDateTime(dr["dfinaldate"]).ToString("yyyy-MM-dd"));
                }
                else
                {
                    TxtBeginDate.Text = Convert.ToString(dr["dinitdate"]);
                    txtEndDate.Text = Convert.ToString(dr["dfinaldate"]);
                }

                dr.NextResult();

                int i = 0;

                do
                {
                    chkStudios.Items[i].Selected = false;
                    i++;
                } while (i < chkStudios.Items.Count);


                while (dr.Read())
                {
                    i = 0;
                    do
                    {
                        if (chkStudios.Items[i].Text.ToLower() == Convert.ToString(dr["store"]))
                        {
                            chkStudios.Items[i].Selected = true;
                        }
                        i++;
                    } while (i <= chkStudios.Items.Count - 1);
                }

                dr.Close();
                conn.SQLCloseConnection(oConSQL);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
        //protected void btn_Edit_Click(object sender, EventArgs e)
        //{
            

        //}

        protected void GridViewArtist_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_NewArtist').modal('show');", true);
        }
                
        private string Validations ()
        {
            if (txtName.Value == "")
            {
                return ( "Insert the name");                
            }
            if (txtMobile.Value == "")
            {
                return( "Insert mobile phone");                
            }
            if (txtAddress.Value == "")
            {
                return ("Insert the address");                
            }
            if (Convert.ToString(ddlStates.SelectedItem.Value) == "")
            {
                return ("Select a state.");                
            }
            if (txtZipcode.Value == "")
            {
                return ("Insert zip code");                
            }
            if (txtCity.Value == "")
            {
                return ("Insert the city");                
            }
            if (txtEmail.Text == "")
            {
                return ("Insert email");                
            }        
            if (TxtBeginDate.Text == "")
            {
                return ("Insert initial date");                
            }
            if (txtEndDate.Text != "")
            {
                if (Convert.ToDateTime(TxtBeginDate.Text) > Convert.ToDateTime(txtEndDate.Text))
                {
                    return ("Plase correct the dates");                
                }
            }
      
            int i = 0;
            int ichecked = 0;
            do
            {
                if (chkStudios.Items[i].Selected)
                {
                    ichecked = 1;
                }
                i++;
            } while (i < chkStudios.Items.Count);

            if (ichecked == 0)
            {
                return ("Plase select at least one studio");                
            }
            return "";
        }
              
        protected void btnArtNew_Click(object sender, EventArgs e)
        {
            CleanFields();
            lblModalTitle.Text = "New artist";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_NewArtist').modal('show');", true);
        }

        protected void CleanFields()
        {
            lblmsgStatic.Text = "";
            hdn_id_artist.Value = "";
            txtName.Value = "";
            txtMobile.Value = "";
            txtAddress.Value = "";
            ddlStates.SelectedIndex = ddlStates.Items.IndexOf(ddlStates.Items.FindByValue(Convert.ToString("")));
            txtZipcode.Value = "";
            txtCity.Value = "";
            txtEmail.Text = "";
            ddlMonth.SelectedIndex = ddlMonth.Items.IndexOf(ddlMonth.Items.FindByValue(Convert.ToString(0)));
            ddlDay.SelectedIndex = ddlDay.Items.IndexOf(ddlDay.Items.FindByValue(Convert.ToString(0)));
            TxtBeginDate.Text = "";
            txtEndDate.Text = "";

            int i = 0;

            do
            {
                chkStudios.Items[i].Selected = false;
                i++;
            } while (i < chkStudios.Items.Count);

        }

        
    }
}