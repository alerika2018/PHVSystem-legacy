using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Net.Mail;
using PHVSystem.App_Code;
using iTextSharp.text;
using iTextSharp.text.pdf;
using System.Web.UI.HtmlControls;

namespace PHVManagement
{
    public partial class PayrollNotifications : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        SqlDataReader dr;
        Conn conn = new Conn();
        string sSQL;
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false)
            {
                if (Convert.ToString(Session["browser"]) != "InternetExplorer" ) //& Convert.ToString(Session["browser"]) != "Firefox")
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

                SqlDataReader dr;
                Int32 iExist;
                oConSQL = conn.SQLOpenConnection();
                string  sInitDate = Convert.ToDateTime(txtInitDate.Text).ToString("MM/dd/yyyy");
                string sEndDate = Convert.ToDateTime(txtEndDate.Text).ToString("MM/dd/yyyy");
                sSQL = "Spd_BS_ExistsPayRollByDates '" + sInitDate + "','" + sEndDate + "'," + Session["id_system"];
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                iExist = dr.GetInt32(0);
                dr.Close();
                
                if (iExist == 0)
                {
                    lblMsgModal.Text = "No records found for payroll on selected dates to generate pdfs files.";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                sSQL = "Spd_BS_ArtistsNames_Pdfs '" + sInitDate + "','" + sEndDate + "'," + Session["id_system"];
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                while (dr.Read())
                {
                    Int32 iRows = dr.GetInt32(1);
                    if (iRows > 0)
                    {
                        CreatePdf(dr.GetString(0), iRows, dr.GetString(2), dr.GetInt32(3), sInitDate, sEndDate);
                    }
                }
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
                LoadGridNotifications();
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
        protected void LoadGridNotifications()
        {
            SqlDataSourceNotifications.DataBind();
            GridViewNotifications.DataBind();
        }
        protected void CreatePdf (string ArtistName, int iRows, string Mail, int id_artist, string sInitDate, string sEndDate)
        {
            Rectangle pgSize = new Rectangle(576, 756);           
            Document doc1 = new Document(PageSize.LETTER.Rotate(), 20, 20, 20, 20);
            String sNameFile;
            String sName;
            String path = Server.MapPath("PayRoll_Pdfs");

            BaseFont bfTimes = BaseFont.CreateFont(BaseFont.TIMES_ROMAN, BaseFont.CP1252, false);
            Font timesBlackBold = new Font(bfTimes, 9, Font.BOLD, BaseColor.BLACK);
            Font timesBlackBoldBig = new Font(bfTimes, 12, Font.BOLD, BaseColor.BLACK);
            Font timesBlack = new Font(bfTimes, 9, Font.NORMAL, BaseColor.BLACK);
            Font timesBlackRed = new Font(bfTimes, 9, Font.BOLD, BaseColor.RED);
            Paragraph Salto = new Paragraph(" ");
            Paragraph pTitle = new Paragraph("Classes " + txtInitDate.Text + "-" + txtEndDate.Text, timesBlackBold);
            PdfPTable Table = new PdfPTable(10);
            Paragraph pNameArtist = new Paragraph("Contractor: " + ArtistName, timesBlackBoldBig);
            Paragraph pCustomer = new Paragraph("Customer: Painting With a Twist", timesBlackBoldBig);
            Paragraph pBill = new Paragraph("Bill", timesBlackBoldBig);

            try
            {
                string sBack = @"\";
                sNameFile = path + sBack + "Classes-" + sInitDate.Replace("/", "").Replace("-","") + "-" + sEndDate.Replace("/", "").Replace("-","") + "-" + ArtistName + ".pdf";
                sName = "Classes-" + sInitDate.Replace("/", "").Replace("-", "") + "-" + sEndDate.Replace("/", "").Replace("-", "") + "-" + ArtistName + ".pdf";
                PdfWriter.GetInstance(doc1, new FileStream(sNameFile, FileMode.Create));
                doc1.Open();

                pNameArtist.Alignment = Element.ALIGN_LEFT;
                pCustomer.Alignment = Element.ALIGN_LEFT;
                pBill.Alignment = Element.ALIGN_RIGHT;

                doc1.Add(pBill);
                doc1.Add(pNameArtist);
                doc1.Add(Salto);
                doc1.Add(pCustomer);
                doc1.Add(Salto);

                pTitle.Alignment = Element.ALIGN_CENTER;
                doc1.Add(Salto);
                doc1.Add(pTitle);
                doc1.Add(Salto);

                oConSQL = conn.SQLOpenConnection();

                decimal iGrandTotal = 0;
                sSQL = "Spd_BS_PayRoll_Pdf_by_Artist '" + ArtistName + "','" + sInitDate + "','" + sEndDate + "'," + Session["id_system"];
                dr = conn.SQLOpenRd(oConSQL, sSQL);

                Table.WidthPercentage = 100;
                Table.AddCell("Store");
                Table.AddCell("Date");
                Table.AddCell("Painting/Assisting/Bonus");
                Table.AddCell("Payment");
                Table.AddCell("PrePaint/PreSketch");
                Table.AddCell("Offsite Extra Hours");
                Table.AddCell("Offsite Extra Hours Payment");
                Table.AddCell("Sub Total");
                Table.AddCell("Total by Painting/Assisting/Bonus");
                Table.AddCell("Total by Store");
                
                while (dr.Read())
                 {
                    Paragraph p0 = new Paragraph(dr.GetString(0), timesBlack);
                    Paragraph p1 = new Paragraph(dr.GetString(1), timesBlack);
                    Paragraph p2 = new Paragraph(dr.GetString(2), timesBlack);
                    Paragraph p3 = new Paragraph("$" + Convert.ToString(dr.GetDecimal(3)), timesBlack);
                    Paragraph p4 = new Paragraph("$" + Convert.ToString(dr.GetDecimal(4)), timesBlack);

                    Paragraph p5 = new Paragraph("$" + Convert.ToString(dr.GetDecimal(8)), timesBlack);
                    Paragraph p6 = new Paragraph("$" + Convert.ToString(dr.GetDecimal(9)), timesBlack);

                    Paragraph p7 = new Paragraph("$" + Convert.ToString(dr.GetDecimal(5)), timesBlack);
                    Paragraph p8 = new Paragraph("$" + Convert.ToString(dr.GetDecimal(6)), timesBlackRed);
                    Paragraph p9 = new Paragraph("$" + Convert.ToString(dr.GetDecimal(7)), timesBlackRed);

                    if (dr.GetDecimal(8) > 0)
                    {
                        iGrandTotal = iGrandTotal + dr.GetDecimal(8);
                    }

                    Table.AddCell(p0);
                    Table.AddCell(p1);
                    Table.AddCell(p2);

                    if (dr.GetDecimal(3) > 0)
                    {
                        Table.AddCell(p3);
                    }
                    else
                    {
                        Table.AddCell("");
                    }

                    if (dr.GetDecimal(4) > 0)
                    {
                        Table.AddCell(p4);
                    }
                    else
                    {
                        Table.AddCell("");
                    }

                    if (dr.GetDecimal(9) > 0)
                    {
                        Table.AddCell(p5);
                    }
                    else
                    {
                        Table.AddCell("");
                    }

                    if (dr.GetDecimal(10) > 0)
                    {
                        Table.AddCell(p6);
                    }
                    else
                    {
                        Table.AddCell("");
                    }

                    if (dr.GetDecimal(5) > 0)
                    {
                        Table.AddCell(p7);
                    }
                    else
                    {
                        Table.AddCell("");
                    }

                    if (dr.GetDecimal(6) > 0)
                    {
                        Table.AddCell(p8);
                    }
                    else
                    {
                        Table.AddCell("");
                    }

                    if (dr.GetDecimal(7) > 0)
                    {
                        Table.AddCell(p9);
                    }
                    else
                    {
                        Table.AddCell("");
                    }                                     
                }

                dr.Close();

                Table.AddCell("");
                Table.AddCell("");
                Table.AddCell("");
                Table.AddCell("");
                Table.AddCell("");
                Table.AddCell("");
                Table.AddCell("");

                Table.AddCell("");
                Table.AddCell("");

                Paragraph p10 = new Paragraph("$" + Convert.ToString(iGrandTotal), timesBlackRed);
                Table.AddCell(p10);

                doc1.Add(Table);

                doc1.Close();


                sSQL = "Spd_BS_SavePayroll_Notification '" + sInitDate + "','" + sEndDate + "'," + id_artist;
                sSQL += ",'" + sName + "','" + Mail + "','',-1," + Session["id_system"];
                conn.SQLExecCommand(oConSQL, sSQL);
                conn.SQLCloseConnection(oConSQL);
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

     
        protected void imgDownload_ServerClick(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((HtmlControl)sender).Parent.Parent as GridViewRow;
                hdnRowNotification.Value = Convert.ToString(Row.RowIndex);           

                String sFile = GridViewNotifications.Rows[Convert.ToInt32(hdnRowNotification.Value)].Cells[3].Text;
                if (sFile == "" || sFile == "&nbsp;")
                {
                    return;
                }
                string sBack = @"\";
                string path = Server.MapPath("PayRoll_Pdfs" + sBack + sFile);
                Response.ContentType = "Application/pdf";
                Response.AppendHeader("Content-Disposition", "attachment; filename=" + sFile);
                Response.TransmitFile(path);
                Response.End();
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
          
        }

        protected void imgMail_ServerClick(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((HtmlControl)sender).Parent.Parent as GridViewRow;
                hdnRowNotification.Value = Convert.ToString(Row.RowIndex);
                string sMessage = SendNotificationByRow(Convert.ToInt32(hdnRowNotification.Value));
                LoadGridNotifications();
                lblMsgModal.Text = "Mail Sent";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void imgSendAll_ServerClick(object sender, EventArgs e)
        {
            try
            {
                Int32 iRow;
                Int32 i = 0;
                iRow = GridViewNotifications.Rows.Count;

                for (i = 0; i < iRow; i++)
                {
                    SendNotificationByRow(i);
                }

                LoadGridNotifications();
                lblMsgModal.Text = "Notifications have been sent";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);             
            }
        }

        protected string SendNotificationByRow(Int32 iRow)
        {
            try {
                string sBack = @"\";
                string nl = System.Environment.NewLine;

                Functions func = new Functions();
                TextBox txtMail = (GridViewNotifications.Rows[iRow].FindControl("txtMail") as TextBox);
                string sMail = txtMail.Text.Trim();
                String sFile = Server.MapPath("PayRoll_Pdfs") + sBack + GridViewNotifications.Rows[iRow].Cells[3].Text;
                String sFileName = GridViewNotifications.Rows[iRow].Cells[3].Text;
                String sArtistName = GridViewNotifications.Rows[iRow].Cells[2].Text;
                String sBody = "<font color=#336699><b>Hi " + sArtistName + " </b> </font>";
                sBody += nl + nl + "<br></br> <b>Attached payroll file</b></b></b></b></b></b></b>";
                sBody += nl + nl + "<br></br><br></br> <br></br> <br></br> <br></br> <br></br>  <b>With Kindest Regards,</b>";
                sBody += nl + nl + "<br></br> <b>Painting With a Twist!</b>";
                string sSubject = "";
                string sInitDate, sEndDate;   
                sInitDate = Convert.ToDateTime(txtInitDate.Text).ToString("MM/dd/yyyy");
                sEndDate = Convert.ToDateTime(txtEndDate.Text).ToString("MM/dd/yyyy");
                sSubject = "Classes " + sInitDate+ " - " + sEndDate;

                //sMail = "alerika@hotmail.com";
                string sMessageSent="";    
                    sMessageSent = func.SendPayrollNotificationEmailWithAttach(sArtistName, sMail, sSubject, sBody, "", sFile, Convert.ToInt32(Session["id_system"]));

                string sDateSuccess = DateTime.Now.ToString("MM/dd/yyyy HH:mm");
                Int32 id_artist = 0;
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_Get_id_artist_by_name '" + sArtistName + "'," + Convert.ToString(Session["id_system"]);
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                id_artist = dr.GetInt32(0);
                dr.Close();
                Int32 iSuccess = 0;
                if (sMessageSent == "Success")
                {
                    iSuccess = 1;
                }
                sSQL = "Spd_BS_SavePayroll_Notification '" + sInitDate + "','" + sEndDate + "'," + Convert.ToString(id_artist) + ",'" + sFileName + "','" + sMail + "','" + sDateSuccess + "'," + iSuccess + "," + Convert.ToString(Session["id_system"]);
                conn.SQLExecCommand(oConSQL, sSQL);

                conn.SQLCloseConnection(oConSQL);
                return sMessageSent;
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                return ex.Message;
            }
        }
    }
}