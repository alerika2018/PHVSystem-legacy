using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;
using System.IO;
using OfficeOpenXml;

namespace PHVManagement
{
    public partial class MilesReport : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        SqlDataReader dr;
        Conn conn = new Conn();
        string sSQL;
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {
            Session["InitDate_PayRoll"] = null;
            Session["EndDate_PayRoll"] = null;

            if (Page.IsPostBack == false)
            {
                if (Convert.ToString(Session["browser"]) != "InternetExplorer") 
                {
                    divInitButtonDate.Attributes.Remove("class");
                    divInitButtonDate.Attributes.Add("class", "");
                    divEndButtonDate.Attributes.Remove("class");
                    divEndButtonDate.Attributes.Add("class", "");

                    divInitDate.Attributes.Remove("Class");
                    divInitDate.Attributes.Add("class", "col-lg-4");
                    divEndDate.Attributes.Remove("Class");
                    divEndDate.Attributes.Add("class", "col-lg-4");

                    divInitButtonDate.Visible = false;
                    divEndButtonDate.Visible = false;
                    CalendarExtender1.TargetControlID = "hdnInitDateExtender";
                    CalendarExtender2.TargetControlID = "hdnEndDateExtender";
                }
            }
        }

        protected void cmdSearch_Click(object sender, EventArgs e)
        {
            try
            {
                string sMsg = ValidateDates();

                if (sMsg != "")
                {
                    lblMsgModal.Text = sMsg;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                Session["InitDate_PayRoll"] = txtInitDate.Text;
                Session["EndDate_PayRoll"] = txtEndDate.Text;

                SqlDataSourceMiles.DataBind();
                GVMiles.DataBind();
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected string ValidateDates()
        {

            if (txtInitDate.Text.Trim() == "" || txtEndDate.Text.Trim() == "")
            {
                return "Select dates.";
            }
            else
            {
                if (Convert.ToDateTime(txtInitDate.Text.Trim()) > Convert.ToDateTime(txtEndDate.Text.Trim()))
                {
                    return "Invalid dates.";
                }
                else
                {
                    return "";
                }
            }
        }
        protected void imgPrint_ServerClick(object sender, EventArgs e)
        {
            try
            {
                string sMsg = ValidateDates();

                if (sMsg != "")
                {
                    lblMsgModal.Text = sMsg;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                string nombreArch = "MilesReport-" + txtInitDate.Text.Replace("/", "") + "-" + txtEndDate.Text.Replace("/", "");
                string s = GenerateMilesXLDFile(nombreArch);
                if (s != "File created")
                {
                    lblMsgModal.Text = s;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected string GenerateMilesXLDFile(string nombreArch)
        {
            try
            {
                string sInitDate = txtInitDate.Text.Trim();
                string sEndDate = txtEndDate.Text.Trim();
                string s = System.AppDomain.CurrentDomain.BaseDirectory;
                string sBack = @"\";
                string sFile = s + "xlsFiles" + sBack + nombreArch;
                FileInfo fileInfo = new FileInfo(sFile);
                string sFileName = s + "xlsFiles" + sBack + nombreArch + ".xls";
                ExcelPackage xlPackage = new ExcelPackage(fileInfo);
                Int32 i;
                SqlDataReader dr;
                
                oConSQL = conn.SQLOpenConnection();

                if (File.Exists(sFile) == true)
                {
                    File.Delete(sFile);
                }
                
                ExcelWorksheet newWorksheetGenMiles = xlPackage.Workbook.Worksheets.Add("mile_report");
                newWorksheetGenMiles.Cells.AutoFitColumns();
                newWorksheetGenMiles.Cells[1,1].Value="Mile Trip Report " + sInitDate + " - " + sEndDate;
                newWorksheetGenMiles.SelectedRange[1, 1, 1, 3].Merge = true;
                newWorksheetGenMiles.Cells[3, 1].Value = "Summary";

                newWorksheetGenMiles.Cells[5, 5].Value = "Deduction";

                newWorksheetGenMiles.Cells[6, 1].Value = "Business";
                newWorksheetGenMiles.Cells[6, 2].Value = "Rate";
                newWorksheetGenMiles.Cells[6, 3].Value = "Vehicle";
                newWorksheetGenMiles.Cells[6, 4].Value = "Miles";
                newWorksheetGenMiles.Cells[6, 5].Value = "Miles";
                newWorksheetGenMiles.Cells[6, 6].Value = "Expenses";
                newWorksheetGenMiles.Cells[6, 7].Value = "Total";

                newWorksheetGenMiles.Cells[7, 1].Value = "Painting with a Twist";
                newWorksheetGenMiles.Cells[7, 2].Value = "Business(0.625)";


                sSQL = "Spd_Miles_GetTrips_ByDates_SumByVehicles '" + txtInitDate.Text + "','" + txtEndDate.Text + "'";
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                i = 7;
                double iTotalMiles=0;
                double iTotalAmount = 0;
                double iTotalExpenses = 0;
                double iGranTotal = 0;

                while (dr.Read())
                {
                    newWorksheetGenMiles.Cells[i, 3].Value = dr["Vehicle"];
                    newWorksheetGenMiles.Cells[i, 4].Value = dr["Total Miles"];
                    newWorksheetGenMiles.Cells[i, 5].Value = dr["$"];
                    newWorksheetGenMiles.Cells[i, 6].Value = dr["Expenses"];
                    newWorksheetGenMiles.Cells[i, 7].Value = dr["Total"];

                    newWorksheetGenMiles.Cells[i, 5].Style.Numberformat.Format = "$0.00";
                    newWorksheetGenMiles.Cells[i, 6].Style.Numberformat.Format = "$0.00";
                    newWorksheetGenMiles.Cells[i, 7].Style.Numberformat.Format = "$0.00";

                    iTotalMiles += Convert.ToDouble(dr["Total Miles"]);
                    iTotalAmount += Convert.ToDouble(dr["$"]);
                    iTotalExpenses += Convert.ToDouble(dr["Expenses"]);
                    iGranTotal += Convert.ToDouble(dr["Total"]);
                    i += 1;
                }
                dr.Close();

                newWorksheetGenMiles.Cells[i, 4].Value = iTotalMiles;
                newWorksheetGenMiles.Cells[i, 5].Value = iTotalAmount;
                newWorksheetGenMiles.Cells[i, 6].Value = iTotalExpenses;
                newWorksheetGenMiles.Cells[i, 7].Value = iGranTotal;
                newWorksheetGenMiles.Cells[i, 5].Style.Numberformat.Format = "$0.00";
                newWorksheetGenMiles.Cells[i, 6].Style.Numberformat.Format = "$0.00";
                newWorksheetGenMiles.Cells[i, 7].Style.Numberformat.Format = "$0.00";

                i += 3;

                newWorksheetGenMiles.Cells[i, 1].Value = "Details";

                i += 2;

                newWorksheetGenMiles.Cells[i, 8].Value = "Odometer";
                newWorksheetGenMiles.SelectedRange[i, 8, i, 9].Merge = true;
                newWorksheetGenMiles.SelectedRange[i, 8, i, 9].Style.HorizontalAlignment = OfficeOpenXml.Style.ExcelHorizontalAlignment.Center;

                newWorksheetGenMiles.Cells[i, 11].Value = "Deduction";
                newWorksheetGenMiles.SelectedRange[i, 11, i, 12].Merge = true;
                newWorksheetGenMiles.SelectedRange[i, 11, i, 12].Style.HorizontalAlignment = OfficeOpenXml.Style.ExcelHorizontalAlignment.Center;
                i += 1;
                newWorksheetGenMiles.Cells[i, 1].Value = "Date";
                newWorksheetGenMiles.Cells[i, 2].Value = "Time";
                newWorksheetGenMiles.Cells[i, 3].Value = "Business";
                newWorksheetGenMiles.Cells[i, 4].Value = "Origin";
                newWorksheetGenMiles.Cells[i, 5].Value = "Destination";
                newWorksheetGenMiles.Cells[i, 6].Value = "Purpose";
                newWorksheetGenMiles.Cells[i, 7].Value = "Vehicle";
                newWorksheetGenMiles.Cells[i, 8].Value = "Start";
                newWorksheetGenMiles.Cells[i, 9].Value = "End";
                newWorksheetGenMiles.Cells[i, 10].Value = "Miles";
                newWorksheetGenMiles.Cells[i, 11].Value = "Miles";
                newWorksheetGenMiles.Cells[i, 12].Value = "Expenses";
                
                newWorksheetGenMiles.Cells[i, 14].Value = "Total";
                newWorksheetGenMiles.Cells[i, 15].Value = "Type";
                newWorksheetGenMiles.Cells[i, 16].Value = "Notes";

                i += 1;
                Int32 j = 15;
                foreach (GridViewRow row in GVMiles.Rows)
                {
                    newWorksheetGenMiles.Cells[i, 1].Value = row.Cells[0].Text; //Date
                    newWorksheetGenMiles.Cells[i, 1].AutoFitColumns();
                    newWorksheetGenMiles.Cells[i, 2].Value = row.Cells[1].Text; //Time
                    newWorksheetGenMiles.Cells[i, 2].AutoFitColumns();
                    newWorksheetGenMiles.Cells[i, 3].Value = "Painting with a Twist ALBERTO HADDAD";
                    newWorksheetGenMiles.Cells[i, 3].AutoFitColumns();
                    newWorksheetGenMiles.Cells[i, 4].Value = row.Cells[2].Text; //Origin
                    newWorksheetGenMiles.Cells[i, 4].AutoFitColumns();
                    newWorksheetGenMiles.Cells[i, 5].Value = row.Cells[3].Text; //Destination
                    newWorksheetGenMiles.Cells[i, 5].AutoFitColumns();
                    newWorksheetGenMiles.Cells[i, 6].Value = row.Cells[4].Text; //Purpose
                    newWorksheetGenMiles.Cells[i, 6].AutoFitColumns();
                    newWorksheetGenMiles.Cells[i, 7].Value = row.Cells[5].Text; //Vehicle
                    newWorksheetGenMiles.Cells[i, 7].AutoFitColumns();
                    newWorksheetGenMiles.Cells[i, 8].Value = Convert.ToInt32(row.Cells[6].Text); //Start
                    newWorksheetGenMiles.Cells[i, 9].Value = Convert.ToInt32(row.Cells[7].Text); //End
                    newWorksheetGenMiles.Cells[i, 10].Value = Convert.ToInt32(row.Cells[8].Text); //Miles
                    double c9 = Convert.ToDouble( row.Cells[9].Text.Replace("$",""));
                    newWorksheetGenMiles.Cells[i, 11].Value = Convert.ToDouble(row.Cells[9].Text.Replace("$", "")); ; //Total Miles $  
                    newWorksheetGenMiles.Cells[i, 12].Value = Convert.ToDouble(row.Cells[10].Text.Replace("$", "")); ; //Expenses  
                    newWorksheetGenMiles.Cells[i, 11].Style.Numberformat.Format = "$0.00";
                    newWorksheetGenMiles.Cells[i, 12].Style.Numberformat.Format = "$0.00";
                    
                    newWorksheetGenMiles.Cells[i, 14].Formula = "=SUM(K" + Convert.ToString(j) + ":L" + Convert.ToString(j) + ")"; //Total Miles + Expenses
                    newWorksheetGenMiles.Cells[i, 14].Calculate();
                    newWorksheetGenMiles.Cells[i, 14].Style.Numberformat.Format = "$0.00";
                    newWorksheetGenMiles.Cells[i, 15].Value = "B"; //Type
                    Label lblNotes = (Label)row.FindControl("lblNotes");
                    newWorksheetGenMiles.Cells[i, 16].Value = lblNotes.Text; //Notes
                    newWorksheetGenMiles.Cells[i, 16].AutoFitColumns();
                    j += 1;
                    i += 1;
                }
                newWorksheetGenMiles.Cells[i, 14].Formula = "SUM(N15:N" + Convert.ToString(i-1) + ")";

                newWorksheetGenMiles.Cells[i, 14].Calculate();

                

                ExcelWorksheet newWorksheetGen1 = xlPackage.Workbook.Worksheets.Add("By Destination");

                newWorksheetGen1.Cells[1, 1].Value = "Date";
                newWorksheetGen1.Cells[1, 2].Value = "Time";                
                newWorksheetGen1.Cells[1, 3].Value = "Origin";
                newWorksheetGen1.Cells[1, 4].Value = "Destination";
                newWorksheetGen1.Cells[1, 5].Value = "Purpose";
                newWorksheetGen1.Cells[1, 6].Value = "Vehicle";
                newWorksheetGen1.Cells[1, 7].Value = "Start";
                newWorksheetGen1.Cells[1, 8].Value = "End";
                newWorksheetGen1.Cells[1, 9].Value = "Miles";
                newWorksheetGen1.Cells[1, 10].Value = "Miles";
                newWorksheetGen1.Cells[1, 11].Value = "Expenses";
                newWorksheetGen1.Cells[1, 12].Value = "Total";                
                
                sSQL = "Spd_Miles_GetTrips_ByDates_Destination '" + txtInitDate.Text + "','" + txtEndDate.Text + "'";
                dr = conn.SQLOpenRd(oConSQL,sSQL);

                i = 2;
                string sDestination="";
                double iTotalbyDest = 0;
                double iGranTotal2 = 0;

                while (dr.Read())
                {
                    string sDest = Convert.ToString(dr["Destination"]);
                    if (sDestination != sDest )
                    {
                        if (i != 2)
                        {
                            newWorksheetGen1.Cells[i - 1, 13].Value = iTotalbyDest;
                            iGranTotal2 += iTotalbyDest;
                            newWorksheetGen1.Cells[i - 1, 13].Style.Numberformat.Format = "$0.00";
                            i += 1;
                            iTotalbyDest = 0;
                            
                        }
                        
                    }

                    newWorksheetGen1.Cells[i, 1].Value = dr["Date"];
                    newWorksheetGen1.Cells[i, 1].AutoFitColumns();
                    newWorksheetGen1.Cells[i, 2].Value = dr["Time"];
                    newWorksheetGen1.Cells[i, 2].AutoFitColumns();
                    newWorksheetGen1.Cells[i, 3].Value = dr["Origin"];
                    newWorksheetGen1.Cells[i, 3].AutoFitColumns();
                    newWorksheetGen1.Cells[i, 4].Value = dr["Destination"];
                    newWorksheetGen1.Cells[i, 4].AutoFitColumns();
                    newWorksheetGen1.Cells[i, 5].Value = dr["Purpose"];
                    newWorksheetGen1.Cells[i, 5].AutoFitColumns();
                    newWorksheetGen1.Cells[i, 6].Value = dr["Vehicle"];
                    newWorksheetGen1.Cells[i, 6].AutoFitColumns();
                    newWorksheetGen1.Cells[i, 7].Value = dr["Start"];
                    newWorksheetGen1.Cells[i, 8].Value = dr["End"];
                    newWorksheetGen1.Cells[i, 9].Value = dr["Total Miles"];
                    newWorksheetGen1.Cells[i, 10].Value = dr["$"];
                    newWorksheetGen1.Cells[i, 11].Value = dr["Expenses"];
                    newWorksheetGen1.Cells[i, 12].Value = dr["Total"];
                    newWorksheetGen1.Cells[i, 10].Style.Numberformat.Format = "$0.00";
                    newWorksheetGen1.Cells[i, 11].Style.Numberformat.Format = "$0.00";
                    newWorksheetGen1.Cells[i, 12].Style.Numberformat.Format = "$0.00";

                    sDestination = Convert.ToString(dr["Destination"]);

                    iTotalbyDest += Convert.ToDouble(dr["Total"]);
                    i += 1;
                }
                dr.Close();
                iGranTotal2 += iTotalbyDest;
                newWorksheetGen1.Cells[i - 1, 13].Value = iTotalbyDest;
                newWorksheetGen1.Cells[i, 13].Value = iGranTotal2;
                newWorksheetGen1.Cells[i-1, 13].Style.Numberformat.Format = "$0.00";
                newWorksheetGen1.Cells[i, 13].Style.Numberformat.Format = "$0.00";
                conn.SQLCloseConnection(oConSQL);

                string sfile = s + "xlsFiles" + sBack + nombreArch;

                xlPackage.Save();
                newWorksheetGenMiles.Dispose();
                newWorksheetGen1.Dispose();
                xlPackage.Dispose();
                

                FileInfo file = new FileInfo(sfile);
                Response.Clear();
                Response.ClearHeaders();
                Response.ClearContent();
                Response.AddHeader("content-disposition", "attachment; filename=" + nombreArch + ".xls");
                Response.AddHeader("Content-Type", "application/Excel");
                Response.ContentType = "application/vnd.xls";
                Response.AddHeader("Content-Length", file.Length.ToString());
                Response.WriteFile(file.FullName);
                Response.End();

                return "File created";
            }
            catch (Exception ex)
            {
                conn.SQLCloseConnection(oConSQL);                
                return ex.Message;
            }
        }
    }
}