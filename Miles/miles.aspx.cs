using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using Miles.App_Code;
namespace Miles
{
    public partial class miles : System.Web.UI.Page
    {

        double costPerMile = .625; //before.58
        Functions func = new Functions();
        Conn conn = new Conn();
        string sSQL = "";
        SqlConnection oConSQL;
        SqlDataReader dr;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false)
            {
                //Controles no soportados en mozilla firefox e Internet Explorer 
                if (Convert.ToString(Session["browser"]) != "InternetExplorer")// & Convert.ToString(Session["browser"]) != "Firefox")
                {
                    divDateButton.Attributes.Remove("class");
                    divDateButton.Attributes.Add("class", "");
                    divDate.Attributes.Remove("Class");
                    divDate.Attributes.Add("class", "col-lg-5");
                    divDateButton.Visible = false;
                    CalendarExtender1.TargetControlID = "hdnDateExtender";
                }
               
               
            }
        }

        protected void cmdSaveTrip_Click(object sender, EventArgs e)
        {
            try
            {
                string sMsg = Validations();

                if (sMsg != "")
                {
                    lblMsgModal.Text = sMsg;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                oConSQL = conn.SQLOpenConnection();
             
                string id_user="0";
                Int32 iStartOdometer = 0;
                Int32 iEndOdometer = 0;
                Int32 iTotalMiles = 0;
                double dTotal = 0;

                if (Convert.ToString(Session["code_miles"]) == "2973")
                {
                    id_user = "1";
                }
                if (txtEndOdometer.Text != "" & txtStartOdometer.Text != "")
                {
                    if (txtEndOdometer.Text != "0" & txtStartOdometer.Text != "0")
                    {
                         iStartOdometer = Convert.ToInt32(txtStartOdometer.Text);
                         iEndOdometer = Convert.ToInt32(txtEndOdometer.Text);
                         iTotalMiles = iEndOdometer - iStartOdometer;
                         dTotal = iTotalMiles * costPerMile;                        
                    }                    
                }

                string sDate =Convert.ToDateTime(txtDate.Text).ToString("MM/dd/yyyy") + " " + ddlHour.SelectedItem.Value + ":" + ddlMinutes.SelectedItem.Value + ddlAMPM.SelectedItem.Value ;

                if (hdn_id_trip_update.Value == "0")
                {
                    sSQL = "Spd_Miles_SaveTrip 1,'" + sDate + "'," + ddlVehicle.SelectedItem.Value + "," + ddlOrigin.SelectedItem.Value + "," + ddlDestination.SelectedItem.Value;
                    sSQL += "," + ddlPurpose.SelectedItem.Value + ",'" + txtStartOdometer.Text + "','" + txtEndOdometer.Text + "','" + txtExpenses.Text + "','" + txtNotes.Text.Replace("'", "");
                    sSQL += "'," + iTotalMiles + "," + dTotal + "," + id_user + ",0";
                    lblMsgModal.Text = "Trip saved";
                }
                else
                {
                    sSQL = "Spd_Miles_SaveTrip 1,'" + sDate + "'," + ddlVehicle.SelectedItem.Value + "," + ddlOrigin.SelectedItem.Value + "," + ddlDestination.SelectedItem.Value;
                    sSQL += "," + ddlPurpose.SelectedItem.Value + ",'" + txtStartOdometer.Text + "','" + txtEndOdometer.Text + "','" + txtExpenses.Text + "','" + txtNotes.Text.Replace("'", "");
                    sSQL += "'," + +iTotalMiles + "," + dTotal + "," + id_user + "," + hdn_id_trip_update.Value;
                    lblMsgModal.Text = "Trip updated";
                }
                conn.SQLExecCommand(oConSQL, sSQL);
                conn.SQLCloseConnection(oConSQL);
                CancelTrip();
                
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);

                CancelTrip();
                ReLoadGrid();
                panel_trips.Visible = true;

            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected string Validations()
        {
            string sMsg = "";

            if (Session["code_miles"] == null)
            {
                sMsg = "Invalid Code. Unable to save.";                
            }
            else
            {
                
              
                    Int32 iStartOdometer=0, iEndOdometer=0;
                    if (txtStartOdometer.Text != "")
                    {
                        iStartOdometer = Convert.ToInt32(txtStartOdometer.Text);
                    }
                    if (txtEndOdometer.Text!= "")
                    {
                        iEndOdometer = Convert.ToInt32(txtEndOdometer.Text);
                    }
                    if ((txtStartOdometer.Text != "" & txtEndOdometer.Text != "") & (txtStartOdometer.Text != "0" & txtEndOdometer.Text != "0"))
                    {
                        if (iStartOdometer > iEndOdometer)
                        sMsg = "Incorrect Odometers";
                    }
                       
                
            }
            return sMsg;
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            if (txtCode.Text.Trim()=="") { return; }

            if (txtCode.Text.Trim() != "1989")   
            {
                lblMsgModal.Text = "Invalid code";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                return;
            }
            else
            {
                Session["code_miles"] = txtCode.Text.Trim();
            }

            ReLoadGrid();            
            panel_trips.Visible = true;
            CancelTrip();
        }

        protected void IncompleteRows()
        {
            foreach (GridViewRow row in GridViewTrips.Rows)
            {
                HiddenField hdn_start_Odometer = row.FindControl("hdn_start_Odometer") as HiddenField;
                HiddenField hdn_end_Odometer = row.FindControl("hdn_end_Odometer") as HiddenField;
                Label lblDate = row.FindControl("lblDate") as Label;
                Label lblVehicle = row.FindControl("lblVehicle") as Label;
                Label lblOrigin = row.FindControl("lblOrigin") as Label;
                Label lblDestination = row.FindControl("lblDestination") as Label;
                Label lblPurpose = row.FindControl("lblPurpose") as Label;
                Label lblExpenses = row.FindControl("lblExpenses") as Label;
                if (hdn_start_Odometer.Value == "" || hdn_start_Odometer.Value == "0" || hdn_end_Odometer.Value == "" || hdn_end_Odometer.Value == "0") 
                {
                    lblDate.ForeColor = System.Drawing.Color.Red;
                    lblVehicle.ForeColor = System.Drawing.Color.Red;
                    lblOrigin.ForeColor = System.Drawing.Color.Red;
                    lblDestination.ForeColor = System.Drawing.Color.Red;
                    lblPurpose.ForeColor = System.Drawing.Color.Red;
                    lblExpenses.ForeColor = System.Drawing.Color.Red;
                }
            }
        }
        protected void chkAll_CheckedChanged(object sender, EventArgs e)
        {
            ReLoadGrid();
        }

        protected void cmdNewTrip_Click(object sender, EventArgs e)
        {
            lblTrip.Text = "Add New Trip";
            if (Convert.ToString(Session["browser"]) != "InternetExplorer" & Convert.ToString(Session["browser"]) != "Firefox")
            {
                txtDate.Text = DateTime.Today.ToString("yyyy-MM-dd");
            }
            else
            {
                txtDate.Text = Convert.ToString(DateTime.Today);
            }
            ddlHour.SelectedIndex = ddlHour.Items.IndexOf(ddlHour.Items.FindByValue(Convert.ToString(((DateTime.Now.Hour + 11) % 12) + 1)));
            string sMinute = Convert.ToString(DateTime.Now.Minute);
            if (sMinute.Length == 1)
                sMinute = "0" + Convert.ToString(DateTime.Now.Minute);

            ddlMinutes.SelectedIndex = ddlMinutes.Items.IndexOf(ddlMinutes.Items.FindByValue(sMinute));

            if (DateTime.Now.Hour > 12)
            {
                ddlAMPM.SelectedIndex = ddlAMPM.Items.IndexOf(ddlAMPM.Items.FindByValue("PM"));
            }
            else
            {
                ddlAMPM.SelectedIndex = ddlAMPM.Items.IndexOf(ddlAMPM.Items.FindByValue("AM"));
            }

            panel_trips.Visible = false;
            panel_new_trip.Visible = true;
        }

        protected void cmdCancelTrip_Click(object sender, EventArgs e)
        {
            panel_trips.Visible = true;
            CancelTrip();
        }

        protected void CancelTrip()
        {
            CleanFields();
            panel_new_trip.Visible = false;
        }

        protected void CleanFields()
        {
            hdn_id_trip_update.Value = "0";
            ddlOrigin.SelectedIndex = ddlOrigin.Items.IndexOf(ddlOrigin.Items.FindByValue(Convert.ToString("")));
            ddlDestination.SelectedIndex = ddlDestination.Items.IndexOf(ddlDestination.Items.FindByValue(Convert.ToString("")));
            ddlPurpose.SelectedIndex = ddlPurpose.Items.IndexOf(ddlPurpose.Items.FindByValue(Convert.ToString("")));
            ddlVehicle.SelectedIndex = ddlVehicle.Items.IndexOf(ddlVehicle.Items.FindByValue(Convert.ToString("")));
            txtStartOdometer.Text = "";
            txtEndOdometer.Text = "";
            txtExpenses.Text = "0";
            txtNotes.Text = "";
            lblTotalMiles.Text = "";
        }

        protected void cmdDelete_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Delete').modal('show');", true);
        }

        protected void cmdConfirmDelete_Click(object sender, EventArgs e)
        {
            try
            {
                oConSQL = conn.SQLOpenConnection();
                HiddenField hdnId = GridViewTrips.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdn_id_trip") as HiddenField;
                sSQL = "Spd_Miles_DeleteTrip " + hdnId.Value;

                conn.SQLExecCommand(oConSQL, sSQL);
                conn.SQLCloseConnection(oConSQL);

                ReLoadGrid();
                lblMsgModal.Text = "Trip deleted"; 
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void ReLoadGrid()
        {
            SqlDataSourceTrips.DataBind();
            GridViewTrips.DataBind();
            IncompleteRows();
        }

        protected void cmdEditTrip_Click(object sender, EventArgs e)
        {
            try
            {
                lblTrip.Text = "Update trip";
                GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);
                HiddenField hdnId = GridViewTrips.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdn_id_trip") as HiddenField;
                sSQL = "Spd_MilesGetTripByID " + hdnId.Value;
                oConSQL = conn.SQLOpenConnection();
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();


               

                hdn_id_trip_update.Value = hdnId.Value;
                txtDate.Text = Convert.ToDateTime(dr["ddate"]).Date.ToString("yyyy-MM-dd");
                ddlHour.SelectedIndex = ddlHour.Items.IndexOf(ddlHour.Items.FindByValue(Convert.ToString((Convert.ToDateTime(dr["ddate"]).Hour + 11) % 12 + 1)));
                ddlMinutes.SelectedIndex = ddlMinutes.Items.IndexOf(ddlMinutes.Items.FindByValue(Convert.ToString(Convert.ToDateTime(dr["ddate"]).Minute)));
                if (Convert.ToDateTime(dr["ddate"]).Hour > 12)
                    ddlAMPM.SelectedIndex = ddlAMPM.Items.IndexOf(ddlAMPM.Items.FindByValue("PM"));
                else
                    ddlAMPM.SelectedIndex = ddlAMPM.Items.IndexOf(ddlAMPM.Items.FindByValue("AM"));

                ddlOrigin.SelectedIndex = ddlOrigin.Items.IndexOf(ddlOrigin.Items.FindByValue(Convert.ToString(dr["id_origin"])));
                ddlDestination.SelectedIndex = ddlDestination.Items.IndexOf(ddlDestination.Items.FindByValue(Convert.ToString(dr["id_destination"])));
                ddlVehicle.SelectedIndex = ddlVehicle.Items.IndexOf(ddlVehicle.Items.FindByValue(Convert.ToString(dr["id_vehicle"])));
                ddlPurpose.SelectedIndex = ddlPurpose.Items.IndexOf(ddlPurpose.Items.FindByValue(Convert.ToString(dr["id_purpose"])));
                txtExpenses.Text = Convert.ToString(dr["m_expenses"]);
                txtStartOdometer.Text = Convert.ToString(dr["i_start_odometer"]);
                txtEndOdometer.Text = Convert.ToString(dr["i_end_odometer"]);

                if (Convert.ToInt32(dr["i_start_odometer"]) != 0 & Convert.ToInt32(dr["i_end_odometer"]) != 0)
                {
                    Int32 iStartOdometer = Convert.ToInt32(txtStartOdometer.Text);
                    Int32 iEndOdometer = Convert.ToInt32(txtEndOdometer.Text);
                    Int32 iTotalMiles = iEndOdometer - iStartOdometer;
                    double dTotal = iTotalMiles * costPerMile;
                    lblTotalMiles.Text = "Total miles: " + Convert.ToString(iTotalMiles) + " - $" + Convert.ToString(dTotal);
                }
                else
                {
                    lblTotalMiles.Text = "";
                }
                txtNotes.Text = Convert.ToString(dr["cnotes"]);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);


                panel_trips.Visible = false;
                panel_new_trip.Visible = true;
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void txtStartOdometer_TextChanged(object sender, EventArgs e)
        {
            CalculatedMiles();
        }

        protected void txtEndOdometer_TextChanged(object sender, EventArgs e)
        {
            CalculatedMiles();
        }

        protected void CalculatedMiles()
        {
            if (txtEndOdometer.Text!="" & txtStartOdometer.Text!= "")
            {
                if (txtEndOdometer.Text != "0" & txtStartOdometer.Text != "0")
                {
                    Int32 iStartOdometer = Convert.ToInt32(txtStartOdometer.Text);
                    Int32 iEndOdometer = Convert.ToInt32(txtEndOdometer.Text);
                    Int32 iTotalMiles = iEndOdometer - iStartOdometer;
                    double dTotal = iTotalMiles * costPerMile;
                    lblTotalMiles.Text = "Total miles: " + Convert.ToString(iTotalMiles) + " - $" + Convert.ToString(dTotal);
                }
                else
                {
                    lblTotalMiles.Text=""; 
                }
            }
            else { lblTotalMiles.Text=""; }
        }

        protected void ddlVehicle_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                SqlDataReader dr;
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_Miles_GetMilesPerVehicle " + ddlVehicle.SelectedItem.Value;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                txtStartOdometer.Text = Convert.ToString(dr.GetInt32(0));
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void cmdtest_Click(object sender, EventArgs e)
        {
            lblMsgModal.Text = "Si Sirvo";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
        }

        protected void GridViewTrips_DataBinding(object sender, EventArgs e)
        {
           
           // btnSearch.Text = "Hello";
        }
    }
}