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
    public partial class Payroll : System.Web.UI.Page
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
                if (Convert.ToString(Session["browser"]) != "InternetExplorer") // & Convert.ToString(Session["browser"]) != "Firefox")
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

        protected void imgPrint_Click(object sender,EventArgs e)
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
                                
                Int32 iExist;
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_ExistsPayRollByDates '" + txtInitDate.Text + "','" + txtEndDate.Text + "'," + Session["id_system"];
                dr = conn.SQLOpenRd(oConSQL, sSQL);                
                dr.Read();
                iExist = dr.GetInt32(0);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
                if (iExist == 0)
                {
                    Calculate();
                    SavePayRoll();
                }                
                
                Int32 iCountArtist=0;
                Int32 i = 0;
                                
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_AllArtistinPayRollByDates_count '" + txtInitDate.Text + "','" + txtEndDate.Text + "'," + Session["id_system"];
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                iCountArtist = dr.GetInt32(0);
                dr.Close();
                string[] artist_array = new string[iCountArtist];
                sSQL = "Spd_BS_AllArtistinPayRollByDates '" + txtInitDate.Text + "','" + txtEndDate.Text + "'," + Session["id_system"];
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                
                while ( dr.Read())
                {
                    artist_array[i] = dr.GetString(0);
                    i += 1;
                }
                dr.Close();
                conn.SQLCloseConnection(oConSQL);

                string nombreArch = "Payroll-" + txtInitDate.Text.Replace("/", "") + "-" + txtEndDate.Text.Replace("/", "");
                string s = GeneratePayrollXLDFile(nombreArch, artist_array, iCountArtist);
                if (s!= "File created")
                {
                    lblMsgModal.Text = s;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }

            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected string GeneratePayrollXLDFile(string nombreArch, string[] artist_array, Int32 iCountArtist)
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
                SqlDataReader dr;

                if (File.Exists(sFile)==true)
                {
                    File.Delete(sFile);
                }

                oConSQL = conn.SQLOpenConnection();
                ExcelWorksheet newWorksheetPay = xlPackage.Workbook.Worksheets.Add("PayRoll");
                newWorksheetPay.Cells[1, 1].Value = "Store";
                newWorksheetPay.Cells[1, 2].Value = "Artist";
                newWorksheetPay.Cells[1, 3].Value = "Date";
                newWorksheetPay.Cells[1, 4].Value = "Hour";
                newWorksheetPay.Cells[1, 5].Value = "Instructor / Asisting / Bonus";
                newWorksheetPay.Cells[1, 6].Value = "Type";
                newWorksheetPay.Cells[1, 7].Value = "Payment";
                newWorksheetPay.Cells[1, 8].Value = "Pre-Sketch Payment";
                newWorksheetPay.Cells[1, 9].Value = "Pre-Paint Payment";
                newWorksheetPay.Cells[1, 10].Value = "Offsite Extra Hours";
                newWorksheetPay.Cells[1, 11].Value = "Offsite Extra Hours Payment";
                newWorksheetPay.Cells[1, 12].Value = "SubTotal";
                newWorksheetPay.Cells[1, 13].Value = "Total by Instructor / Asisting / Bonus";
                newWorksheetPay.Cells[1, 14].Value = "Total by Store and Artist";
                newWorksheetPay.Cells[1, 15].Value = "Total by Artist";

                foreach (GridViewRow row in GVPayroll.Rows)
                {
                    newWorksheetPay.Cells[row.RowIndex + 2, 1].Value = row.Cells[0].Text; //; //Store
                    newWorksheetPay.Cells[row.RowIndex + 2, 2].Value = row.Cells[1].Text; // 'Artist
                    newWorksheetPay.Cells[row.RowIndex + 2, 3].Value = row.Cells[2].Text; // 'Date
                    newWorksheetPay.Cells[row.RowIndex + 2, 4].Value = row.Cells[3].Text; // 'Hour
                    newWorksheetPay.Cells[row.RowIndex + 2, 5].Value = row.Cells[4].Text; // 'Painting/Asisting/Bonus
                    newWorksheetPay.Cells[row.RowIndex + 2, 6].Value = row.Cells[5].Text; // 'Type
                    newWorksheetPay.Cells[row.RowIndex + 2, 7].Value = row.Cells[6].Text; // 'Payment
                    newWorksheetPay.Cells[row.RowIndex + 2, 8].Value = row.Cells[7].Text; // 'Pre-SKetch Payment
                    newWorksheetPay.Cells[row.RowIndex + 2, 9].Value = row.Cells[8].Text; // 'Pre-Paint Payment
                    newWorksheetPay.Cells[row.RowIndex + 2, 10].Value = row.Cells[9].Text; // 'Offsite Extra Hours
                    newWorksheetPay.Cells[row.RowIndex + 2, 11].Value = row.Cells[10].Text; // 'Offsite Extra Hours Payment
                    newWorksheetPay.Cells[row.RowIndex + 2, 12].Value = row.Cells[11].Text; // 'SubTotal newWorksheetPay.Cells[row.RowIndex + 2, 1].Value = row.Cells[0].Text; // 'Store
                    newWorksheetPay.Cells[row.RowIndex + 2, 2].Value = row.Cells[1].Text; // 'Artist
                    newWorksheetPay.Cells[row.RowIndex + 2, 3].Value = row.Cells[2].Text; // 'Date
                    newWorksheetPay.Cells[row.RowIndex + 2, 4].Value = row.Cells[3].Text; // 'Hour
                    newWorksheetPay.Cells[row.RowIndex + 2, 5].Value = row.Cells[4].Text; // 'Painting/Asisting/Bonus
                    newWorksheetPay.Cells[row.RowIndex + 2, 6].Value = row.Cells[5].Text; // 'Type
                    newWorksheetPay.Cells[row.RowIndex + 2, 7].Value = row.Cells[6].Text; // 'Payment
                    newWorksheetPay.Cells[row.RowIndex + 2, 8].Value = row.Cells[7].Text; // 'Pre-SKetch Payment
                    newWorksheetPay.Cells[row.RowIndex + 2, 9].Value = row.Cells[8].Text; // 'Pre-Paint Payment
                    newWorksheetPay.Cells[row.RowIndex + 2, 10].Value = row.Cells[9].Text; // 'Offsite Extra Hours
                    newWorksheetPay.Cells[row.RowIndex + 2, 11].Value = row.Cells[10].Text; // 'Offsite Extra Hours Payment
                    newWorksheetPay.Cells[row.RowIndex + 2, 12].Value = row.Cells[11].Text; // 'SubTotal

                    Label lblTotalByPainting_Artisting_Bonus = row.FindControl("lblTotalByPainting_Artisting_Bonus") as Label;
                    Label lblTotalByStore = row.FindControl("lblTotalByStore") as Label;
                    Label lblTotalArtist = row.FindControl("lblTotalArtist") as Label;

                    newWorksheetPay.Cells[row.RowIndex + 2, 13].Value = lblTotalByPainting_Artisting_Bonus.Text;// 'Total by Painting/Asisting/Bonus
                    newWorksheetPay.Cells[row.RowIndex + 2, 14].Value = lblTotalByStore.Text; //'Total by Store and Artist
                    newWorksheetPay.Cells[row.RowIndex + 2, 15].Value = lblTotalArtist.Text;// 'Total by Artist
                }

                Label lblGranTotalArtist = GVPayroll.FooterRow.FindControl("lblGranTotalArtist") as Label;
                newWorksheetPay.Cells[GVPayroll.Rows.Count + 2, 15].Value = lblGranTotalArtist.Text;
                oConSQL = conn.SQLOpenConnection();

                for (Int32 i=0; i<= iCountArtist -1; i++)
                {
                    ExcelWorksheet newWorksheet = xlPackage.Workbook.Worksheets.Add(artist_array[i].ToString());

                    newWorksheet.Cells[1, 1].Value = "Contractor: ";
                    newWorksheet.Cells[1, 2].Value = artist_array[i].ToString();

                    //'Column names
                    newWorksheet.Cells[4, 1].Value = "Store";
                    newWorksheet.Cells[4, 2].Value = "Date";
                    newWorksheet.Cells[4, 3].Value = "Hour";
                    newWorksheet.Cells[4, 4].Value = "Instructor / Asisting / Bonus";
                    newWorksheet.Cells[4, 5].Value = "Type";
                    newWorksheet.Cells[4, 6].Value = "Payment";
                    newWorksheet.Cells[4, 7].Value = "PreSketch/PrePaint";
                    newWorksheet.Cells[4, 8].Value = "Offsite Extra Hours";
                    newWorksheet.Cells[4, 9].Value = "Offsite Extra Hours Payment";
                    newWorksheet.Cells[4, 10].Value = "SubTotal";
                    newWorksheet.Cells[4, 11].Value = "Total by Instructor / Assisting / Bonus";
                    newWorksheet.Cells[4, 12].Value = "Total by Store";
                    sSQL = "Spd_BS_GetPayRollByArtistAndDates '" + sInitDate + "','" + sEndDate + "','" + artist_array[i].ToString() + "'," + Session["id_system"];
                    dr = conn.SQLOpenRd(oConSQL, sSQL);

                    Int32 ii = 5;
                    while (dr.Read())
                    {
                        newWorksheet.Cells[ii, 1].Value = dr.GetString(0);// 'Store
                        newWorksheet.Cells[ii, 2].Value = dr.GetString(2); // 'Date
                        newWorksheet.Cells[ii, 3].Value = dr.GetString(3); // 'Hour
                        newWorksheet.Cells[ii, 4].Value = dr.GetString(4); // 'Instructor / Asisting / Bonus
                        newWorksheet.Cells[ii, 5].Value = dr.GetString(5); // 'Type
                        newWorksheet.Cells[ii, 6].Value =Convert.ToDecimal(dr.GetString(6)); //  'Payment    
                        
                        if (dr.GetString(8) == "" & dr.GetString(7) == "")
                        {
                            newWorksheet.Cells[ii, 7].Value = "";
                        }
                        if (dr.GetString(8) == "" & dr.GetString(7) != "")
                        {
                            newWorksheet.Cells[ii, 7].Value = Convert.ToDecimal(dr.GetString(7));
                        }
                        if (dr.GetString(8) != "" & dr.GetString(7) == "")
                        {
                            newWorksheet.Cells[ii, 7].Value = Convert.ToDecimal(dr.GetString(8));
                        }
                        if (dr.GetString(8) != "" & dr.GetString(7) != "")
                        {
                            newWorksheet.Cells[ii, 7].Value = Convert.ToDecimal(dr.GetString(8)) + Convert.ToDecimal(dr.GetString(7)); //  'PreSketch/PrePain
                        }
                        
                        newWorksheet.Cells[ii, 8].Value = dr.GetString(12);// 'Offsite Extra Hours
                        if (dr.GetString(13) != "")
                        {
                            newWorksheet.Cells[ii, 9].Value = Convert.ToDecimal(dr.GetString(13));// 'Offsite Extra Hours Payment
                        }
                        else
                        {
                            newWorksheet.Cells[ii, 9].Value = dr.GetString(13);// 'Offsite Extra Hours Payment
                        }
                        if (dr.GetString(9) != "")
                        {
                            newWorksheet.Cells[ii, 10].Value = Convert.ToDecimal(dr.GetString(9)); // 'SubTotal
                        }
                        else
                        {
                            newWorksheet.Cells[ii, 10].Value = dr.GetString(9); // 'SubTotal
                        }
                        if (dr.GetString(10) != "")
                        {
                            newWorksheet.Cells[ii, 11].Value = Convert.ToDecimal(dr.GetString(10)); // 'Total by Instructor / Asisting / Bonus
                        }
                        else
                        {
                            newWorksheet.Cells[ii, 11].Value = dr.GetString(10); // 'Total by Instructor / Asisting / Bonus
                        }
                        if (dr.GetString(11) != "")
                        {
                            newWorksheet.Cells[ii, 12].Value = Convert.ToDecimal(dr.GetString(11)); // 'Total by Store                    
                        }
                        else
                        {
                            newWorksheet.Cells[ii, 12].Value = dr.GetString(11); // 'Total by Store                    
                        }
                        ii += 1;
                    }
                    newWorksheet.Cells[ii, 12].Formula = "=SUM(L5:L" + Convert.ToString(ii - 1) + ")";
                    dr.Close();
                                       
                }

                //Get store names
                Int32 iTotalStores = 0;
                sSQL = "Spd_BS_GetStoreNamesById_System " + Session["id_system"];
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                iTotalStores = dr.GetInt32(0);
                dr.NextResult();                
                string[] array_stores = new string[iTotalStores];
                Int16 iCount =0;
                while(dr.Read())
                {
                    array_stores[iCount] = dr.GetString(0);
                    iCount += 1;
                }
                dr.Close();


                for (Int32 i = 0; i <= iCountArtist - 1; i++)
                {
                    Int32 iColumn = 15;                    
                    ExcelWorksheet newWorksheet = xlPackage.Workbook.Worksheets [artist_array[i].ToString()];
                    Int32[] array_stores_columns = new Int32[iTotalStores];

                    for (Int16 ii = 0; ii<= iTotalStores - 1; ii++)
                    {
                        //Studio names
                        newWorksheet.Cells[4, iColumn].Value = array_stores[ii];
                        array_stores_columns[ii] = iColumn;
                        iColumn += 1;                    
                    }

                    newWorksheet.Cells[5, 14].Value = "Bonus";
                    newWorksheet.Cells[6, 14].Value = "Assistant";
                    newWorksheet.Cells[7, 14].Value = "Instructor";

                    sSQL = "Spd_BS_GetPayRollByArtistAndDatesTotals '" + sInitDate + "','" + sEndDate + "','" + artist_array[i].ToString() + "'," + Session["id_system"];
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    while (dr.Read())
                    {                        
                        Int32 store_position = Array.IndexOf(array_stores, dr.GetString(0));
                        Int32 iColumnStore = array_stores_columns[store_position];                        
                        string sBAI = dr.GetString(1).ToString().Trim();
                        //Bonus, Assistant or Instuctor
                        if (sBAI == "Bonus")
                        {
                            newWorksheet.Cells[5, iColumnStore].Value = Convert.ToDecimal(dr.GetString(2)); 
                        }
                        if (sBAI == "Assistant")
                        {
                            newWorksheet.Cells[6, iColumnStore].Value = Convert.ToDecimal(dr.GetString(2));
                        }
                        if (sBAI == "Instructor")
                        {
                            newWorksheet.Cells[7, iColumnStore].Value = Convert.ToDecimal(dr.GetString(2));
                        }
                        
                        if (dr.GetString(3)!= "")
                        {
                            newWorksheet.Cells[8, iColumnStore].Value = Convert.ToDecimal(dr.GetString(3));
                        }
                    }
                    dr.Close();

                    newWorksheet.Cells[8, 14].Value = "Total";
                    newWorksheet.Cells[9, iColumn-1].Value = "Gran Total";
                    newWorksheet.Cells[4, iColumn ].Value = "Total";

                    newWorksheet.Cells[5, 22].Formula = "= SUM(O5:U5)"; //Total by Bono;
                    newWorksheet.Cells[6, 22].Formula = "= SUM(O6:U6)"; //Total by Assistant;
                    newWorksheet.Cells[7, 22].Formula = "= SUM(O7:U7)"; //Total by Instructor;
                    newWorksheet.Cells[9, 22].Formula = "= SUM(V5:V7)";                    
                }

                xlPackage.Save();
                xlPackage.Dispose();
                sSQL = "Spd_BS_SavePayrollFile '" + nombreArch + ".xls" + "','" + sInitDate + "','" + sEndDate + "'," + Session["id_system"];
                conn.SQLExecCommand(oConSQL, sSQL);

                conn.SQLCloseConnection(oConSQL);

                string sfile = s + "xlsFiles" + sBack + nombreArch ;
                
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
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                return ex.Message;
            }
        }
        protected void imgSave_Click(object sender, EventArgs e)
        {
            string sMsg = ValidateDates();

            if (sMsg != "")
            {
                lblMsgModal.Text = sMsg;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                return;
            }
            SavePayRoll();
            lblMsgModal.Text = "Payroll Saved";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
        }

        protected void cmdDuplicated_Click(object sender,EventArgs e)
        {

        }

        protected void Calculate()
        {
          

            Session["InitDate_PayRoll"] = txtInitDate.Text;
            Session["EndDate_PayRoll"] = txtEndDate.Text;

            SqlDataSourcePayroll.DataBind();
            GVPayroll.DataBind();

            Label lblTotalArtist;
            decimal Total = 0;

            foreach (GridViewRow row in GVPayroll.Rows)
            {
                lblTotalArtist = row.FindControl("lblTotalArtist") as Label;
                if (lblTotalArtist.Text != "")
                {
                    decimal totalTemp = Convert.ToDecimal(lblTotalArtist.Text.Replace("$", ""));
                    Total += totalTemp;
                }

            }
            if (GVPayroll.Rows.Count > 0)
            {
                Label lbl = GVPayroll.FooterRow.FindControl("lblGranTotalArtist") as Label;
                lbl.Text = "$" + Total.ToString();

                GenerateUniqueData();
            }
        }

        protected void cmdCalculate_Click(object sender, EventArgs e)
        {
            string sMsg = ValidateDates();

            if (sMsg != "")
            {
                lblMsgModal.Text = sMsg;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                return;
            }

            Calculate();
        }

        protected void GenerateUniqueData()
        {
            string initialnamevalue = GVPayroll.Rows[0].Cells[1].Text;
            Int32 iTotalRows = GVPayroll.Rows.Count - 1;
            string sCss = "table-active";

            for (Int32 i = 1; i<=iTotalRows;  i++)
            {
                if(GVPayroll.Rows[i].Cells[1].Text == initialnamevalue)
                {
                    GVPayroll.Rows[i].CssClass = sCss;
                    GVPayroll.Rows[i-1].CssClass = sCss;
                }
                else
                {
                    initialnamevalue = GVPayroll.Rows[i].Cells[1].Text;
                    if (GVPayroll.Rows[i-1].CssClass == "table-active")
                    {
                        sCss = "table-info";
                    }
                    else
                    {
                        sCss = "table-active";
                    }
                }
            }
        }

        protected string ValidateDates() {

            if (txtInitDate.Text.Trim()=="" || txtEndDate.Text.Trim() == "")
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
        protected void SavePayRoll()
        {
            try
            {               
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_DeletePayrollbyDates '" + txtInitDate.Text + "','" + txtEndDate.Text + "'," + Session["id_system"];
                conn.SQLExecCommand(oConSQL, sSQL);

                foreach (GridViewRow row in GVPayroll.Rows)
                {
                    Label lblTotalByPainting_Artisting_Bonus = row.Cells[10].FindControl("lblTotalByPainting_Artisting_Bonus") as Label;
                    Label lblTotalByStore  = row.Cells[11].FindControl("lblTotalByStore") as Label;
                    Label lblTotalArtist = row.Cells[11].FindControl("lblTotalArtist") as Label;
                    sSQL = "Spd_BS_SavePayrollWithOffsiteHours '" + txtInitDate.Text + "','" + txtEndDate.Text + "','" + row.Cells[0].Text + "','";
                    sSQL += row.Cells[1].Text + "','" + row.Cells[2].Text + "','" + row.Cells[3].Text + "','" + row.Cells[4].Text + "','";
                    sSQL += row.Cells[5].Text + "','" + row.Cells[6].Text + "','" + row.Cells[7].Text + "','" + row.Cells[8].Text + "','";
                    sSQL += row.Cells[11].Text + "','" + lblTotalByPainting_Artisting_Bonus.Text + "','" + lblTotalByStore.Text + "','" + lblTotalArtist.Text + "','";
                    sSQL += row.Cells[9].Text + "','" + row.Cells[10].Text + "'," + Convert.ToString(Session["id_system"]);
                    conn.SQLExecCommand(oConSQL, sSQL);
                }

                Calculate();                
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        
    }

    
}
