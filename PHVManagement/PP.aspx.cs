using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using CreditCardValidator;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;
using iTextSharp.text;
using iTextSharp.text.pdf;
using System.IO;
using Image = iTextSharp.text.Image;

namespace PHVManagement
{

    public partial class PP : System.Web.UI.Page
    {
        Functions func = new Functions();
        SqlConnection oConSQL;
        public SqlDataReader dr;
        public Conn conn = new Conn();
        string sSQL;
        string sBack = @"\";
        string nl = System.Environment.NewLine;
        string sDate = Convert.ToString(DateTime.Now.Month) + Convert.ToString(DateTime.Now.Day) + Convert.ToString(DateTime.Now.Year);
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                ddlStates.SelectedIndex = ddlStates.Items.IndexOf(ddlStates.Items.FindByText("TX - Texas"));
                ddlEventState.SelectedIndex = ddlEventState.Items.IndexOf(ddlEventState.Items.FindByText("TX - Texas"));
                OffsiteControls(0);

                Int32 year = DateTime.Now.Year;

                for (Int32 i = 1; i <= 8; i++)
                {
                    ddlExpirationDateYear.Items.Insert(i, Convert.ToString(year));
                    year += 1;
                }
                if (Convert.ToString(Session["browser"]) != "InternetExplorer" ) //& Convert.ToString(Session["browser"]) != "Firefox")
                {
                    CalendarExtender1.TargetControlID = "hdnDateExtender";
                    divDateButton.Attributes.Remove("class");
                    divDateButton.Attributes.Add("class", "");
                    divDate.Attributes.Remove("Class");
                    divDate.Attributes.Add("class", "col-lg-12");
                    divDateButton.Visible = false;                    
                }
            }          
        }

        protected void chkPP_CheckedChanged(object sender, EventArgs e)
        {
            if (chkPP.Checked)
            {
                OffsiteControls(1);
            }
            else
            {
                OffsiteControls(0);
            }
        }

        protected void OffsiteControls(Int16 iChecked)
        {
            if (iChecked == 1)
            {
                card_EventAdress.Visible = true;
                card_row_billing1.Visible = true;
                card_row_billing2.Visible = true;
                line_Event.Visible = true;
                company_row.Visible = true;
            }
            else
            {
                line_Event.Visible = false;
                company_row.Visible = false;
                txtCompany.Text = "";
                card_EventAdress.Visible = false;
                txtEventAddress.Text = "";
                txtEventAddress2.Text = "";
                txtEventCity.Text = "";
                ddlEventState.SelectedIndex = ddlEventState.Items.IndexOf(ddlEventState.Items.FindByText("TX - Texas"));
                txtEventZipCode.Text = "";
                chkUseSameAddress.Checked = false;

                card_row_billing1.Visible = false;
                card_row_billing2.Visible = false;
                txtBillingAddress.Text = "";
                txtBillingAddress2.Text = "";
                txtBillingCity.Text = "";
                ddlStates.SelectedIndex = ddlStates.Items.IndexOf(ddlStates.Items.FindByText("TX - Texas"));
            }
        }

        protected void InSiteControls()
        {
            ddlStores.SelectedIndex = ddlStores.Items.IndexOf(ddlStores.Items.FindByValue(""));
            txtFirstName.Text = "";
            txtLastName.Text = "";
            txtPhone.Text = "";
            txtMail.Text = "";
            ddlTypeClass.SelectedIndex = ddlTypeClass.Items.IndexOf(ddlTypeClass.Items.FindByValue(""));
            txtDate.Text = "";
            ddlHour.SelectedIndex = ddlHour.Items.IndexOf(ddlHour.Items.FindByValue(""));
            txtGuests.Text = "";
            txtPasscode.Text = "";
            txtPartyOccasion.Text = "";
            OpArtType.Items[0].Selected = true;
            txtNameCard.Text = "";
            txtNumberCard.Text = "";
            txtSecurityCode.Text = "";
            ddlExpirationCardMonth.SelectedIndex = ddlExpirationCardMonth.Items.IndexOf(ddlExpirationCardMonth.Items.FindByValue(""));
            ddlExpirationDateYear.SelectedIndex = ddlExpirationDateYear.Items.IndexOf(ddlExpirationDateYear.Items.FindByValue(""));
            txtZipCode.Text = "";
            txtComents.Text = "";
        }

        protected void cmdSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                oConSQL = conn.SQLOpenConnection();
                string sDateEvent = txtDate.Text + " " + ddlHour.SelectedItem.Text;
                Int32 iCustomArt = 0;
                string sAttached1="", sAttached2="";

                if (OpArtType.Items[1].Selected) { iCustomArt = 1; }

                //In-site PP
                if (!chkPP.Checked)
                {
                    sSQL = "Spd_BS_SaveNewPrivateParty ''," + ddlStores.SelectedItem.Value + ",'" + txtFirstName.Text.Trim().Replace("'", "");
                    sSQL += "','" + txtLastName.Text.Trim().Replace("'", "") + "','" + txtPhone.Text.Trim() + "','" + txtMail.Text.Trim() + "','" + sDateEvent + "'," + txtGuests.Text;
                    sSQL += ",'" + txtPasscode.Text.Trim().Replace("'", "") + "','" + txtPartyOccasion.Text.Trim().Replace("'", "") + "'," + ddlTypeClass.SelectedItem.Value + "," + iCustomArt + ",'";
                    sSQL += txtNumberCard.Text.Trim().Replace("'", "") + "','" + ddlExpirationCardMonth.SelectedItem.Value + "','" + ddlExpirationDateYear.SelectedItem.Text + "','";
                    sSQL += txtZipCode.Text.Trim().Substring(0,5) + "','" + txtNameCard.Text.Trim().Replace("'", "") + "','" + txtComents.Text.Trim().Replace("'", "") + "',";
                    sSQL += Convert.ToString(Session["id_Artist_checkin"]) + "," + Convert.ToString(Session["id_user"]) + "," + Session["id_system"];
                }
                else
                {
                    //OffSite PP
                    sAttached1 = GeneratePDFContract();
                    if (sAttached1.Contains("Error")==true)
                    {
                        lblMsgModal.Text = sAttached1 + nl + "PDF Contract Files could not be created at this time. Private Party Information was not saved.";
                        if (oConSQL.State == ConnectionState.Open)
                        {
                            conn.SQLCloseConnection(oConSQL);
                        }
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                        return;
                    }                    
                    sAttached2 = GeneratePDFHoldMarmless();
                    if (sAttached2.Contains("Error")==true)
                    {
                        if (oConSQL.State == ConnectionState.Open)
                        {
                            conn.SQLCloseConnection(oConSQL);
                        }
                        lblMsgModal.Text = sAttached2 + nl + "PDF Contract Files could not be created at this time. Private Party Information was not saved.";
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                        return;
                    }
                    
                    sSQL = "Spd_BS_SaveNewPrivatePartyOffSite " + ddlStores.SelectedItem.Value + ",'" + txtFirstName.Text.Trim().Replace("'", "");
                    sSQL += "','" + txtLastName.Text.Trim().Replace("'", "") + "','" + txtCompany.Text.Trim().Replace("'", "") + "','" + txtPhone.Text + "','" + txtMail.Text.Trim();
                    sSQL += "','" + sDateEvent + "'," + txtGuests.Text + ",'" + txtPartyOccasion.Text.Trim().Replace("'", "") + "','" + txtPasscode.Text.Trim().Replace("'", "") + "',";
                    sSQL += ddlTypeClass.SelectedItem.Value + "," + iCustomArt + ",'" + txtNumberCard.Text.Trim().Replace("'", "") + "','" + ddlExpirationCardMonth.SelectedItem.Text;
                    sSQL += "','" + ddlExpirationDateYear.SelectedItem.Text + "','" + txtSecurityCode.Text.Trim() + "','";
                    sSQL += txtBillingAddress.Text.Trim().Replace("'", "") + "','" + txtBillingAddress2.Text.Trim().Replace("'", "") + "','";
                    sSQL += txtBillingCity.Text.Trim().Replace("'", "") + "'," + ddlStates.SelectedItem.Value + ",'" + txtZipCode.Text.Trim().Substring(0,5) + "','";
                    sSQL += txtNameCard.Text.Trim().Replace("'", "") + "','" + txtEventAddress.Text.Trim().Replace("'", "") + "','" + txtEventAddress2.Text.Trim().Replace("'", "");
                    sSQL += "','" + txtEventCity.Text.Trim().Replace("'", "") + "'," + ddlEventState.SelectedItem.Value + ",'";
                    sSQL += txtZipCode.Text.Substring(0,5) + "','" + txtComents.Text.Trim().Replace("'", "") + "','" + sAttached1 + "','" + sAttached2 + "'";
                }
                conn.SQLExecCommand(oConSQL, sSQL);

                string sMsg = "Private party information saved.";
                if (chkPP.Checked)
                {
                    string sBody = "<font color=#336699><b>Thank you for booking your offsite private party with us! Your information has been succesfully submitted. You will receive a gallery invitation and party confirmation email within 24 hours. </b> </font>";
                    sBody = sBody + nl + nl + "<br></br> <b>Happy Painting,</b>";
                    sBody = sBody + nl + nl + "<br></br> <b>Painting With a Twist!</b>";
                    string sSuccess = func.SendOffSitePPEmail(Convert.ToInt32(ddlStores.SelectedItem.Value), txtMail.Text.Trim(), ddlStores.SelectedItem.Text + "- Offsite Private Party Confirmation", sBody, "", sAttached1, sAttached2);

                    chkPP.Checked = false;
                    OffsiteControls(0);

                    if (sSuccess == "Success")
                    {
                        sMsg += "An email confirmation was sent";
                    }
                    else
                    {
                        sMsg += "An email confirmation could not be sent";
                    }
                }
                InSiteControls();

                txtComents.Text = sSQL;
               
                lblMsgModal.Text = sMsg;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void chkUseSameAddress_CheckedChanged(object sender, EventArgs e)
        {
            if (chkUseSameAddress.Checked)
            {
                txtBillingAddress.Text = txtEventAddress.Text;
                txtBillingAddress2.Text = txtEventAddress2.Text;
                txtBillingCity.Text = txtEventCity.Text;
                ddlStates.SelectedIndex = ddlStates.Items.IndexOf(ddlStates.Items.FindByText(ddlEventState.SelectedItem.Text));
                txtZipCode.Text = txtEventZipCode.Text;
            }
            else {
                txtBillingAddress.Text = "";
                txtBillingAddress2.Text = "";
                txtBillingCity.Text = "";
                ddlStates.SelectedIndex = ddlStates.Items.IndexOf(ddlStates.Items.FindByText(""));
                txtZipCode.Text = "";
            }

        }


        protected void txtNumberCard_TextChanged(object sender, EventArgs e)
        {
            CreditCardDetector detector = new CreditCardDetector(txtNumberCard.Text.Trim());
            if (detector.IsValid())
            {
                lblCardValidator.Text = detector.BrandName + ". Valid.";
            }
            else
            {
                lblCardValidator.Text = "CC Invalid.";
            }
        }

        protected string GeneratePDFContract()
        {
            Rectangle pgSize = new Rectangle(576, 756);
            Document doc1 = new Document(PageSize.LETTER.Rotate(), 20, 20, 20, 20);

           
                string sPhone = txtPhone.Text;
                string sDateEvent = txtDate.Text + " " + ddlHour.SelectedItem.Text;
                string imagepath = Server.MapPath("Images");
                
                string path = Server.MapPath("PDFs");
                string sNameFile;
                string sName;
                
                if (txtCompany.Text.Trim() != "")
                {
                    sNameFile = path + sBack + "PPOffsite_" + txtCompany.Text + "_" + sDate + ".pdf";
                    sName = "PPOffsite_" + txtCompany.Text + "_" + sDate + ".pdf";
                }
                else
                {
                    sNameFile = path + sBack + "PPOffsite_" + txtFirstName.Text.Trim() + "_" + txtLastName.Text.Trim() + "_" + sDate + ".pdf";
                    sName = "PPOffsite_" + txtFirstName.Text.Trim() + "_" + txtLastName.Text.Trim() + "_" + sDate + ".pdf";
                }
                var output = new FileStream(sNameFile, FileMode.Create);
                var writer = PdfWriter.GetInstance(doc1, output);
            try
            {
                //PdfWriter.GetInstance(doc1, new FileStream(sNameFile, FileMode.Create));
                doc1.Open();


                Image jpg = Image.GetInstance(imagepath + "/Logo_Offsite.jpg");
                Paragraph Salto = new Paragraph(" ");
                jpg.Alignment = Image.ALIGN_CENTER;
                doc1.Add(jpg);
                Paragraph pTitle = new Paragraph("Private Party Offsite Contract");
                pTitle.Alignment = Element.ALIGN_CENTER;
                BaseFont bfTimes = BaseFont.CreateFont(BaseFont.TIMES_ROMAN, BaseFont.CP1252, false);
                Font times = new Font(bfTimes, 11, Font.ITALIC, BaseColor.RED);
                Font timesBlackBold = new Font(bfTimes, 11, Font.BOLD, BaseColor.BLACK);
                Font timesBlackSubrayada = new Font(bfTimes, 11, Font.UNDERLINE, BaseColor.BLACK);
                Font timesBlack = new Font(bfTimes, 11, iTextSharp.text.Font.NORMAL, BaseColor.BLACK);
                Paragraph pNote = new Paragraph("* This form Must be completed and returned by the end of the next business day in order to secure your private party reservation.", times);
                pNote.Alignment = Element.ALIGN_JUSTIFIED;

                string sNumberCard;
                Int32 iLen = txtNumberCard.Text.Trim().Length;
                string sX = "";
                Int16 i;
                for (i = 1; i <= iLen - 4; i++)
                {
                    sX += "X";
                }

                sNumberCard = sX + txtNumberCard.Text.Trim().Substring(12, 4);
                Paragraph Host = new Paragraph("Host Name:  " + txtFirstName.Text.Trim().Replace("'", "") + " " + txtLastName.Text.Trim().Replace("'", ""), timesBlackBold);
                Paragraph company = new Paragraph("Company: " + txtCompany.Text, timesBlackBold);
                Paragraph Phone = new Paragraph("Phone:  " + sPhone, timesBlackBold);
                Paragraph Email = new Paragraph("Email:  " + txtMail.Text.Trim(), timesBlackBold);
                Paragraph Card = new Paragraph("Credit Card: V/MC:  " + sNumberCard, timesBlackBold);
                Paragraph Expiration = new Paragraph("Exp:  " + ddlExpirationCardMonth.SelectedItem.Value + "/" + ddlExpirationDateYear.SelectedItem.Text, timesBlackBold);
                Paragraph BillingZip = new Paragraph("Billing Zip:  " + txtZipCode.Text.Trim(), timesBlackBold);
                Paragraph DateEvent = new Paragraph("Date:  " + sDateEvent, timesBlackBold);
                Paragraph Guests = new Paragraph("Number of Guests:  " + Convert.ToString(txtGuests.Text), timesBlackBold);
                Paragraph Party = new Paragraph("Event (Birthday, Bachelorette, etc.:  " + txtPartyOccasion.Text.Trim().Replace("'", ""), timesBlackBold);
                doc1.Add(pTitle);
                doc1.Add(Salto);
                doc1.Add(pNote);
                doc1.Add(Salto);
                doc1.Add(Host);
                if (txtCompany.Text.Trim() != "") {
                    doc1.Add(company);
                }
                doc1.Add(Phone);
                doc1.Add(Email);
                doc1.Add(Card);
                doc1.Add(Expiration);
                doc1.Add(BillingZip);
                doc1.Add(DateEvent);
                doc1.Add(Guests);
                doc1.Add(Party);

                Paragraph Painting = new Paragraph("Painting:_____________________________________________________________________________ ", timesBlackBold);
                doc1.Add(Painting);
                Paragraph Comments = new Paragraph("Special Request/Notes: " + txtComents.Text.Trim().Replace("'", ""), timesBlackBold);
                doc1.Add(Comments);
                doc1.Add(Salto);

                string sText = "";
                Font red = new Font(Font.FontFamily.TIMES_ROMAN, 11.0F, Font.NORMAL, BaseColor.RED);


                Chunk beginning = new Chunk(sText, timesBlack);
                Phrase phrase1 = new Phrase(beginning);

                string s = "By signing this contract, I acknowledge that I have received,";
                s += "read  and agreed to the services offered by Papas-Haddad Ventures LLC dba Painting with a Twist as outlined ";
                s += "in the Painting with a Twist Private Party Contract Agreement Sheet. ";

                Chunk Line1 = new Chunk(s, red);

                s = "I understand that I am financially responsible ";
                s += "for meeting the minimum number of guest regardless of their attendance.  I further acknowledge that my credit card ";
                s += "will be charged the cancelation fee if I fail to give a 14 days notice of cancelation. If serving alcohol, I take full ";
                s += "responsibility for the safety and behavior of my guest. Painting with a Twist, LLC and ";
                Chunk Line2 = new Chunk(s, timesBlack);
                Chunk Line3 = new Chunk("Papas-Haddad Ventures LLC", red);
                Chunk Line4 = new Chunk(" is not liable.", timesBlack);

                phrase1.Add(Line1);
                phrase1.Add(Line2);
                phrase1.Add(Line3);
                phrase1.Add(Line4);

                Paragraph p = new Paragraph();
                p.Alignment = Element.ALIGN_JUSTIFIED;
                p.Add(phrase1);
                doc1.Add(p);

                doc1.Add(Salto);

                Paragraph Signature = new Paragraph("Signature:____________________________ Date: _______________________________________", timesBlack);
                Paragraph Office = new Paragraph("For Office Use:", timesBlackSubrayada);
                Paragraph Confirmation = new Paragraph("Confirmation Call:  ________________________________________________________________ ", timesBlack);
                Paragraph Instructor = new Paragraph("Instructor:_________________________    Assistant:_____________________________________", timesBlack);
                Paragraph Notes = new Paragraph("Notes to Instructor/Assistant: _________________________________________________________", timesBlack);

                doc1.Add(Signature);
                doc1.Add(Salto);
                doc1.Add(Office);
                doc1.Add(Confirmation);
                doc1.Add(Instructor);
                doc1.Add(Notes);
                doc1.Add(Salto);
                doc1.Add(Salto);
                doc1.Add(jpg);
                doc1.Add(pTitle);
                doc1.Add(Salto);

                Paragraph L1 = new Paragraph("Thank you for booking your private party with Painting with a Twist.  Please review all of our private party guidelines, as we will need your signed and returned contract to hold your date.", timesBlack);
                Paragraph L2 = new Paragraph("All private parties require a valid credit card number, which will only be charged if you are in violation of the terms listed below.", timesBlack);
                Paragraph L3 = new Paragraph("The minimum number of attendees is 20 for the Houston area, and 40 outside Houston area. As the host of the private party it is your responsibility to make sure that you have the minimum number attending.  We suggest that you collect the appropriate payments from your group in advance.  You will be charged for the minimum amount of the class if the attendance does not reach the minimum.", timesBlack);
                Paragraph L4 = new Paragraph("Private parties can be booked either for a two-hour session at $45.00 per person or a three-hour session at $55.00 per person. There would be a $10 per person charge for parties outside Houston area. Your guests can pay individually or you can pay as a group.  ", timesBlack);
                Paragraph L4A = new Paragraph("If you select custom artwork, there is a $75.00 non-refundable fee for each custom piece of artwork, regardless of whether the art is actually used for your party. All custom artwork created becomes the property of Painting with a Twist LLC.", timesBlack);
                Paragraph L5 = new Paragraph("All classes begin promptly at the scheduled time, for that reason; please have your guests arrive at least 30 minutes prior to the scheduled time to allow time for checking in and setting up.", timesBlack);
                Paragraph L6 = new Paragraph("We allow a 30-minute grace period from the time the instructor is finished teaching the painting. An additional studio fee of 50.00 dollars may be added to your cost if your guests fail to arrive by the time class starts, or if your group exceeds the 30-minute grace period at the end of class.", timesBlack);
                Paragraph L7 = new Paragraph("We will provide all of the supplies you will need such as paint, brushes, easels, canvases and aprons.    ", timesBlack);
                L1.Alignment = Element.ALIGN_JUSTIFIED;
                L2.Alignment = Element.ALIGN_JUSTIFIED;
                L3.Alignment = Element.ALIGN_JUSTIFIED;
                L4.Alignment = Element.ALIGN_JUSTIFIED;
                L4A.Alignment = Element.ALIGN_JUSTIFIED;
                L5.Alignment = Element.ALIGN_JUSTIFIED;
                L6.Alignment = Element.ALIGN_JUSTIFIED;
                L7.Alignment = Element.ALIGN_JUSTIFIED;

                doc1.Add(L1);
                doc1.Add(L2);
                doc1.Add(L3);
                doc1.Add(L4);
                doc1.Add(L4A);
                doc1.Add(L5);
                doc1.Add(L6);
                doc1.Add(L7);

                Paragraph L8 = new Paragraph("Cancellation Policy", timesBlackBold);

                doc1.Add(L8);

                Paragraph L9 = new Paragraph("We require at least two weeks (14 days) notice if you should need to cancel.  If you fail to give us at least two weeks (14 days) notice from your scheduled date, you will be charged a cancelation fee in the amount of $300.00. ", timesBlack);
                L9.Alignment = Element.ALIGN_JUSTIFIED;
                doc1.Add(L9);
                Paragraph L10 = new Paragraph("Offsite fees", timesBlackBold);
                doc1.Add(L10);
                Paragraph L11 = new Paragraph("We ask that the minimum # of participants required is paid in full one week (7 days) before the event.  Any extras can be collected at the party, but the artist in attendance will be in a position to handle minimal money transactions.", timesBlack);
                L11.Alignment = Element.ALIGN_JUSTIFIED;
                doc1.Add(L11);
                doc1.Add(Salto);

                Paragraph L13 = new Paragraph("Franchisee’s initials_______________			Customer’s initials_______________", timesBlack);
                doc1.Add(L13);

                
                
                writer.CloseStream = false;
                doc1.Close();
                output.Dispose();

                return sNameFile;
            }
            catch (Exception ex)
            {
                
                output.Dispose();
                return "Error: " + ex.Message;
            }

        }

        protected string GeneratePDFHoldMarmless()
        {           
                string imagepath = Server.MapPath("Images");
                Rectangle pgSize = new Rectangle(576, 756);
                Document doc1 = new Document(PageSize.LETTER.Rotate(), 20, 20, 20, 20);
                string path = Server.MapPath("PDFs");
                string sNameFile;
                string sName;
                if (txtCompany.Text.Trim() != "")
                {
                    sNameFile = path + sBack + "PPOffsite_HoldHarmlessAgreement_" + txtCompany.Text + "_" + sDate + ".pdf";
                    sName = "PPOffsite_HoldHarmlessAgreement_" + txtCompany.Text + "_" + sDate + ".pdf";
                }
                else
                {
                    sNameFile = path + sBack + "PPOffsite_HoldHarmlessAgreement_" + txtFirstName.Text.Trim() + "_" + txtLastName.Text.Trim() + "_" + sDate + ".pdf";
                    sName = "PPOffsite_HoldHarmlessAgreement_" + txtFirstName.Text.Trim() + "_" + txtLastName.Text.Trim() + "_" + sDate + ".pdf";
                }

                //PdfWriter.GetInstance(doc1, new FileStream(sNameFile, FileMode.Create));
            var output = new FileStream(sNameFile, FileMode.Create);
            var writer = PdfWriter.GetInstance(doc1, output);

            try
                {
                doc1.Open();


                Image jpg = Image.GetInstance(imagepath + "/Logo_Offsite.jpg");
                Paragraph Salto = new Paragraph(" ");
                jpg.Alignment = Image.ALIGN_CENTER;
                doc1.Add(jpg);
                Paragraph pTitle = new Paragraph("Private Party Offsite Contract");
                pTitle.Alignment = Element.ALIGN_CENTER;
                BaseFont bfTimes = BaseFont.CreateFont(BaseFont.TIMES_ROMAN, BaseFont.CP1252, false);
                Font times = new Font(bfTimes, 11, Font.ITALIC, BaseColor.RED);
                Font timesBlackBold = new Font(bfTimes, 11, iTextSharp.text.Font.BOLD, BaseColor.BLACK);
                Font timesBlackSubrayada = new Font(bfTimes, 11, iTextSharp.text.Font.UNDERLINE, BaseColor.BLACK);
                Font timesBlack = new Font(bfTimes, 11, iTextSharp.text.Font.NORMAL, BaseColor.BLACK);

                doc1.Add(Salto);

                string sText = "";
                Font red = new Font(Font.FontFamily.TIMES_ROMAN, 11.0F, Font.NORMAL, BaseColor.RED);

                Chunk beginning = new Chunk(sText, timesBlack);

                string contractName = txtFirstName.Text.Trim() + " " + txtLastName.Text.Trim();
                if (txtCompany.Text.Trim() != "")
                {
                    contractName = txtFirstName.Text.Trim() + " " + txtLastName.Text.Trim() + "/" + txtCompany.Text.Trim();
                }
                DateTime dEventDate = Convert.ToDateTime(txtDate.Text);

                Int32 iDay = dEventDate.Day;
                Int32 iMonth = dEventDate.Month;
                Int32 iYear = dEventDate.Year;
                string sMonth = "";
                switch (iMonth)
                {            
                    case 1:
                        sMonth = "January";
                        break;
                    case 2:
                        sMonth = "February";
                        break;
                    case 3:
                        sMonth = "March";
                        break;
                    case 4:
                        sMonth = "April";
                        break;
                    case 5:
                        sMonth = "May";
                        break;
                    case 6:
                        sMonth = "June";
                        break;
                    case 7:
                        sMonth = "July";
                        break;
                    case 8:
                        sMonth = "August";
                        break;
                    case 9:
                        sMonth = "September";
                        break;
                    case 10:
                        sMonth = "October";
                        break;
                    case 11:
                        sMonth = "November";
                        break;
                    case 12:
                        sMonth = "December";
                        break;
                }

                string sDateevent = Convert.ToString(iDay) + " day of " + sMonth + ", " + Convert.ToString(iYear);

                string sDayContract = Convert.ToString(DateTime.Now.Day);
                Int32 iMonthContract = DateTime.Now.Month;
                string sYearContract = Convert.ToString(DateTime.Now.Year);
                string sMonthContract = "";
                switch (iMonthContract)
                {
                    case 1:
                        sMonthContract = "January";
                        break;
                    case 2:
                        sMonthContract = "February";
                        break;
                    case 3:
                        sMonthContract = "March";
                        break;
                    case 4:
                        sMonthContract = "April";
                        break;
                    case 5:
                        sMonthContract = "May";
                        break;
                    case 6:
                        sMonthContract = "June";
                        break;
                    case 7:
                        sMonthContract = "July";
                        break;
                    case 8:
                        sMonthContract = "August";
                        break;
                    case 9:
                        sMonthContract = "September";
                        break;
                    case 10:
                        sMonthContract = "October";
                        break;
                    case 11:
                        sMonthContract = "November";
                        break;
                    case 12:
                        sMonthContract = "December";
                        break;
                }

                string sDateContract = sDayContract + " day of " + sMonthContract + ", " + sYearContract;

                Chunk Line1 = new Chunk("This Hold Harmless and Indemnification Agreement (", timesBlack);
                Chunk Line2 = new Chunk("Agreement", timesBlackBold);
                Chunk Line3 = new Chunk(") is entered into by and between Papas-Haddad Ventures dba Painting with a Twist, a Texas limited liability company, and ", timesBlack);
                Chunk Line4 = new Chunk(contractName, red);
                Chunk Line5 = new Chunk(", " + sDateContract + ", both of whom agree as follows: ", timesBlack);
                Phrase phrase1 = new Phrase(beginning);
                phrase1.Add(Line1);
                phrase1.Add(Line2);
                phrase1.Add(Line3);
                phrase1.Add(Line4);
                phrase1.Add(Line5);

                Paragraph p = new Paragraph();
                p.Alignment = Element.ALIGN_JUSTIFIED;
                p.Add(phrase1);
                doc1.Add(p);

                doc1.Add(Salto);

                string sAddress = "";
                sAddress = txtEventAddress.Text.Trim() + " " + txtEventAddress2.Text.Trim() + ", " + txtEventCity.Text.ToUpper() + " " + ddlEventState.SelectedItem.Text.ToUpper().Substring(0, 2) + " " + txtEventZipCode.Text;
                Chunk Line6 = new Chunk("1. ", timesBlackBold);
                Chunk Line7 = new Chunk("Painting with a Twist and Customer have agreed that Painting with a Twist shall use the premises located at ", timesBlack);
                Chunk Line8 = new Chunk(sAddress, red);                
                Chunk Line9 = new Chunk("(the \"Premises\"), on ", timesBlack);
                Chunk Line10 = new Chunk(sDateevent, red);
                Chunk Line11 = new Chunk(" for a private party wherein Painting with a Twist will conduct any of those activities for which it is currently conducts business. The intent of this Agreement is to indemnify Painting with a Twist from any and all claims arising from and related to Painting with a Twist’s use of such premises.", timesBlack);

                Phrase phrase2 = new Phrase(beginning);
                phrase2.Add(Line6);
                phrase2.Add(Line7);
                phrase2.Add(Line8);
                phrase2.Add(Line9);
                phrase2.Add(Line10);
                phrase2.Add(Line11);

                Paragraph p2 = new Paragraph();
                p2.Alignment = Element.ALIGN_JUSTIFIED;
                p2.Add(phrase2);
                doc1.Add(p2);

                doc1.Add(Salto);

                Chunk Line12 = new Chunk("2. ", timesBlackBold);
                Chunk Line13 = new Chunk("Co Painting with a Twist and Customer hereby agree as follows: ", timesBlack);
                Phrase phrase3 = new Phrase(beginning);
                phrase3.Add(Line12);
                phrase3.Add(Line13);

                Paragraph p3 = new Paragraph();
                p3.Alignment = Element.ALIGN_JUSTIFIED;
                p3.Add(phrase3);
                doc1.Add(p3);

                doc1.Add(Salto);

                Chunk Line14 = new Chunk("a. Customer shall hold harmless and indemnify Painting with a Twist from any and all liability, claims, actions and judgments, including costs of defense and attorney’s fees incurred in defending against same, arising from and related to Painting with a Twist’s use of the Premises, including without limitation any claim arising out of damage to any and all property of Customer. Painting with a Twist’s actions shall include the acts of Painting with a Twist’s employees, agents, members, managers, officers, directors and affiliates, Papas-Haddad Ventures LLC, including Painting with a Twist, LLC, any of their employees, agents, members, managers, officers, directors and affiliates (collectively, '", timesBlack);
                Chunk Line15 = new Chunk("Painting with a Twist Affiliates'", timesBlackBold);
                Chunk Line16 = new Chunk(")", timesBlack);

                Phrase phrase4 = new Phrase(beginning);
                phrase4.Add(Line14);
                phrase4.Add(Line15);

                Paragraph p4 = new Paragraph();
                p4.Alignment = Element.ALIGN_JUSTIFIED;
                p4.Add(phrase4);
                doc1.Add(p4);


                Paragraph Par1 = new Paragraph("b. Painting with a Twist shall be entitled, within its reasonable discretion, to settle any and all claims, and in such event, Customer shall indemnify and hold harmless Painting with a Twist for any such claims paid, including Painting with a Twist’s reasonable attorney fees incurred resulting from any such claim. ", timesBlack);
                Par1.Alignment = Element.ALIGN_JUSTIFIED;
                doc1.Add(Par1);
                doc1.Add(Salto);
                Paragraph Par2 = new Paragraph("c. In the event either party files suit in a court of law to interpret or enforce the terms of this Agreement, the party prevailing in such action shall be entitled, in addition to any legal fees incurred in defending against any third party claim, to its reasonable legal fees and costs incurred in such actions to interpret or enforce the terms of this Agreement. ", timesBlack);
                Par2.Alignment = Element.ALIGN_JUSTIFIED;

                doc1.Add(Par2);
                doc1.Add(Salto);

                Chunk Line17 = new Chunk("3. ", timesBlackBold);
                Chunk Line18 = new Chunk("Customer hereby states and acknowledges that Customer is the legal owner of the Premises and agrees to indemnify Painting with a Twist and Painting with a Twist Affiliates in the event any claim, action and judgment, including costs of defense and attorney’s fees incurred in defending against same, arising out of this Agreement is brought against Painting with a Twist and Painting with a Twist Affiliates by any other person, natural or legal, claiming to own the Premises or any interest therein. ", timesBlack);

                Phrase phrase5 = new Phrase(beginning);
                phrase5.Add(Line17);
                phrase5.Add(Line18);

                Paragraph p5 = new Paragraph();
                p5.Alignment = Element.ALIGN_JUSTIFIED;
                p5.Add(phrase5);
                doc1.Add(p5);
                doc1.Add(Salto);

                Chunk Line19 = new Chunk("4. ", timesBlackBold);
                Chunk Line20 = new Chunk("This Agreement shall be governed by the laws of the State of Texas. ", timesBlack);

                Phrase phrase6 = new Phrase(beginning);
                phrase6.Add(Line19);
                phrase6.Add(Line20);

                Paragraph p6 = new Paragraph();
                p6.Alignment = Element.ALIGN_JUSTIFIED;
                p6.Add(phrase6);
                doc1.Add(p6);
                doc1.Add(Salto);

                Chunk Line21 = new Chunk("5. ", timesBlackBold);
                Chunk Line22 = new Chunk("No provision of this Agreement shall be amended, modified or changed without the prior written agreement of both parties. ", timesBlack);

                Phrase phrase7 = new Phrase(beginning);
                phrase7.Add(Line21);
                phrase7.Add(Line22);

                Paragraph p7 = new Paragraph();
                p7.Alignment = Element.ALIGN_JUSTIFIED;
                p7.Add(phrase7);
                doc1.Add(p7);
                doc1.Add(Salto);

                Chunk Line23 = new Chunk("6. ", timesBlackBold);
                Chunk Line24 = new Chunk("This Agreement may be executed in one or more counterpart signature pages, each of which shall constitute an original, and when taken together, shall constitute one and the same instrument. ", timesBlack);

                Phrase phrase8 = new Phrase(beginning);
                phrase8.Add(Line23);
                phrase8.Add(Line24);

                Paragraph p8 = new Paragraph();
                p8.Alignment = Element.ALIGN_JUSTIFIED;
                p8.Add(phrase8);
                doc1.Add(p8);
                doc1.Add(Salto);

                Chunk Line25 = new Chunk("7. ", timesBlackBold);
                Chunk Line26 = new Chunk("If any one or more of the provisions of this Agreement shall be held invalid, illegal or unenforceable in any respect by a court of competent jurisdiction, such invalidity, illegality or unenforceability shall be stricken from this Agreement and the remaining provisions hereof shall be read and construed as if such invalidity, illegality or unenforceability had never been included herein. The validity, legality and enforceability of the remaining provisions shall not in any way be affected or impaired thereby, and the balance of this Agreement shall remain in full force and effect. ", timesBlack);

                Phrase phrase9 = new Phrase(beginning);
                phrase9.Add(Line25);
                phrase9.Add(Line26);

                Paragraph p9 = new Paragraph();
                p9.Alignment = Element.ALIGN_JUSTIFIED;
                p9.Add(phrase9);
                doc1.Add(p9);
                doc1.Add(Salto);

                Chunk Line27 = new Chunk("8. ", timesBlackBold);
                Chunk Line28 = new Chunk("The waiver by any party of a breach of any provision of this Agreement shall not operate or be construed as a waiver of any subsequent breach of that provision by any party.  Failure to enforce any provision of this Agreement shall not be deemed a waiver of the right to do so at any time thereafter and shall not operate or be construed as a waiver of the right to enforce such provision at a later date. ", timesBlack);

                Phrase phrase10 = new Phrase(beginning);
                phrase10.Add(Line27);
                phrase10.Add(Line28);

                Paragraph p10 = new Paragraph();
                p10.Alignment = Element.ALIGN_JUSTIFIED;
                p10.Add(phrase10);
                doc1.Add(p10);
                doc1.Add(Salto);

                Chunk Line29 = new Chunk("9. ", timesBlackBold);
                Chunk Line30 = new Chunk("Time is of the essence of this Agreement. ", timesBlack);

                Phrase phrase11 = new Phrase(beginning);
                phrase11.Add(Line29);
                phrase11.Add(Line30);

                Paragraph p11 = new Paragraph();
                p11.Alignment = Element.ALIGN_JUSTIFIED;
                p11.Add(phrase11);
                doc1.Add(p11);
                doc1.Add(Salto);

                string sCustomer;
                if (txtCompany.Text.Trim() != "")
                {
                    sCustomer = txtCompany.Text.Trim();
                }
                else
                {
                    sCustomer = txtFirstName.Text.Trim() + " " + txtLastName.Text.Trim();
                }
                Paragraph Par3 = new Paragraph("Customer: " + sCustomer, timesBlack);

                doc1.Add(Par3);
                doc1.Add(Salto);

                Paragraph Par4 = new Paragraph("Print name: " + txtFirstName.Text.Trim() + " " + txtLastName.Text.Trim() + "         Customer", timesBlack);
                //Paragraph Par4 = new Paragraph("Print name: " + txtFirstName.Text.Trim() + " " + txtLastName.Text.Trim() + "             owner", timesBlack);

                doc1.Add(Par4);
                doc1.Add(Salto);

                //Paragraph Par5 = new Paragraph("Signature: ____________________________________________ owner", timesBlack);
                Paragraph Par5 = new Paragraph("Signature: ____________________________________________ Customer", timesBlack);

                doc1.Add(Par5);
                doc1.Add(Salto);

                Paragraph Par6 = new Paragraph("Painting with a Twist", timesBlack);

                doc1.Add(Par6);
                doc1.Add(Salto);

                Paragraph Par7 = new Paragraph("Print name: Dimitri Papakyriacou", timesBlack);

                doc1.Add(Par7);
                doc1.Add(Salto);

                Paragraph Par8 = new Paragraph("Signature: ____________________________________________ Owner", timesBlack);

                doc1.Add(Par8);
                doc1.Add(Salto);

                //doc1.Close();
                //doc1.CloseDocument();

                writer.CloseStream = false;
                doc1.Close();
                output.Dispose();

                return sNameFile;
            }
            catch (Exception ex)
            {
                output.Dispose();
                return "Error: " + ex.Message;
            }
        }
    }
}