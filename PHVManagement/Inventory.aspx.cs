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
    public partial class Inventory : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        SqlDataReader dr;
        Conn conn = new Conn();
        Variables vars = new Variables();
        Functions func = new Functions();
        string sSQL;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false)
            {
                if (Convert.ToString(Session["browser"]) != "InternetExplorer")// & Convert.ToString(Session["browser"]) != "Firefox")
                {
                    divDateButton.Visible = false;

                    divDateButton.Attributes.Remove("class");
                    divDateButton.Attributes.Add("class", "");
                    divDateText.Attributes.Remove("Class");
                    divDateText.Attributes.Add("class", "col-lg-10");
                    CalendarExtender1.TargetControlID = "hdnDateExtender";
                }

                txtDate.Text = DateTime.Now.ToString("MM/dd/yyyy");

                SqlDataSourcePaintings.DataBind();
                GridViewPaintings.DataSource = SqlDataSourcePaintings;
                GridViewPaintings.DataBind();

                SqlDataSourceCanvas.DataBind();
                GridViewCanvas.DataSource = SqlDataSourceCanvas;
                GridViewCanvas.DataBind();

                SqlDataSourceWoodCutOut.DataBind();
                GridViewWoodCutOut.DataSource = SqlDataSourceWoodCutOut;
                GridViewWoodCutOut.DataBind();

                SqlDataSourcePaper.DataBind();
                GridViewPaper.DataSource = SqlDataSourcePaper;
                GridViewPaper.DataBind();

                SqlDataSourceDrawing.DataBind();
                GridViewDrawing.DataSource = SqlDataSourceDrawing;
                GridViewDrawing.DataBind();

                SqlDataSourceOffice.DataBind();
                GridViewOffice.DataSource = SqlDataSourceOffice;
                GridViewOffice.DataBind();

                SqlDataSourceGeneral.DataBind();
                GridViewGeneral.DataSource = SqlDataSourceGeneral;
                GridViewGeneral.DataBind();

                SqlDataSourceBrushCleaning.DataBind();
                GridViewBrushCleaning.DataSource = SqlDataSourceBrushCleaning;
                GridViewBrushCleaning.DataBind();

                SqlDataSourceApparel.DataBind();
                GridViewApparel.DataSource = SqlDataSourceApparel;
                GridViewApparel.DataBind();

                SqlDataSourcePromotionalItems.DataBind();
                GridViewPromotional.DataSource = SqlDataSourcePromotionalItems;
                GridViewPromotional.DataBind();

                SqlDataSourceEasels.DataBind();
                GridViewEasels.DataSource = SqlDataSourceEasels;
                GridViewEasels.DataBind();

                SqlDataSourceDrinkware.DataBind();
                GridViewDrinkware.DataSource = SqlDataSourceDrinkware;
                GridViewDrinkware.DataBind();

                SqlDataSourceSoftBrushes.DataBind();
                GridViewSoftBrushes.DataSource = SqlDataSourceSoftBrushes;
                GridViewSoftBrushes.DataBind();

                SqlDataSourceCandleSupplies.DataBind();
                GridViewCandleSupplies.DataSource = SqlDataSourceCandleSupplies;
                GridViewCandleSupplies.DataBind();

                SqlDataSourceCandleFragance.DataBind();
                GridViewCandleFragance.DataSource = SqlDataSourceCandleFragance;
                GridViewCandleFragance.DataBind();
            }
        }
        protected string ValidateDateStudio()
        {
            if (ddlStudio.SelectedItem.Value == "0")
            {
                Session["id_studioInventory"] = "";
                return "Select a studio";                
            }
            else if (txtDate.Text == "" || DateTime.TryParse(txtDate.Text, out DateTime dDate) == false)
            {
                Session["dateInventory"] = "";
                return "Insert a valid date";
            }
            else
            {
                return "";
            }
        }

        protected void MessageToUser(string sMessage)
        {
            lblMessage.Text = sMessage;
            ScriptManager.RegisterStartupScript(UpdatePanel1, this.GetType(), "ScrollTop", "setTimeout('window.scrollTo(0,0)', 0);", true);
        }
        protected string ValidateDateToSave()
        {
            if (Convert.ToDateTime(txtDate.Text) < DateTime.Now)
            {
                return "Select today's day or any date after today";
            }
            else
                return "";
        }
        protected Int32 SaveInventory()
        {
            try
            {
                Int32 id_inventory;
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_SaveInventory " + Session["id_user"] + ",'" + txtDate.Text.Trim() + "'," + ddlStudio.SelectedItem.Value;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                id_inventory = dr.GetInt32(0);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
                Session["id_inventory"] = Convert.ToString(id_inventory);
                Session["id_studioInventory"] = ddlStudio.SelectedItem.Value;
                Session["dateInventory"] = txtDate.Text;
                return id_inventory;
            }
            catch (Exception ex)
            {
                MessageToUser( ex.Message);
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                return 0;
            }
        }
        protected void cmdConfirmContinue_Click(object sender, EventArgs e)
        {
            try
            {
                string sMdg = ValidateDateToSave();
                foreach (GridViewRow row in GridViewPaintings.Rows)
                {
                    SavePainting(row.RowIndex);
                }
                foreach (GridViewRow row in GridViewCanvas.Rows)
                {
                    SaveCanvasByGridRowIndex(row.RowIndex);
                }
                foreach (GridViewRow row in GridViewDrawing.Rows)
                {
                    SaveDrawing(row.RowIndex);
                }
                foreach (GridViewRow row in GridViewPaper.Rows)
                {
                    SavePaper(row.RowIndex);
                }
                foreach(GridViewRow row in GridViewWoodCutOut.Rows)
                {
                    SaveWoodCutOut(row.RowIndex);
                }
                foreach(GridViewRow row in GridViewOffice.Rows)
                {
                    SaveOffice(row.RowIndex);
                }
                foreach(GridViewRow row in GridViewBrushCleaning.Rows)
                {
                    SaveBrushCleaning(row.RowIndex);
                }
                foreach(GridViewRow row in GridViewGeneral.Rows)
                {
                    SaveGeneral(row.RowIndex);
                }
                foreach(GridViewRow row in GridViewPromotional.Rows)
                {
                    SavePromotional(row.RowIndex);
                }
                foreach (GridViewRow row in GridViewCandleSupplies.Rows)
                {
                    SavedCandleSupplies(row.RowIndex);                    
                }
                foreach (GridViewRow row in GridViewCandleFragance.Rows)
                {
                    SavedCandleFragance(row.RowIndex);
                }
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_GetSystemParameters " + Session["id_system"];
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                string sTo = dr.GetString(1);
                dr.Close();
                
                string sBody = "An inventory for the studio " + ddlStudio.SelectedItem.Text + " has been saved.";
                string[] sMailFrom = func.GetStudioEmailAdress(Convert.ToInt32(ddlStudio.SelectedItem.Value));
                string sMsg = func.SendEmail(sMailFrom[0], sMailFrom[1], sTo, "Inventory saved -" + ddlStudio.SelectedItem.Text, sBody, "", "");
                if (sMsg == "Success")
                {
                    lblMsgModal.Text = "Notification sent - Thank you!";
                    sSQL = "Spd_BS_InventoryFinished " + Session["id_inventory"];
                    conn.SQLExecCommand(oConSQL, sSQL);
                }
                else
                {
                    lblMsgModal.Text = " Mail could not be sent, try again.";
                }
                conn.SQLCloseConnection(oConSQL);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);                    
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                
                SaveInventory();
                LoadGrids();

                DateTime dInvDate = Convert.ToDateTime(txtDate.Text);
                DateTime dToday = DateTime.Now;
                if ((dToday - dInvDate).Days > 2)
                {
                    Able_DisAble(0);
                }
                else
                {
                    Able_DisAble(1);
                }

            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);                
            }
        }

        protected void Able_DisAble(Int32 option)
        {
            if (option == 1)
            {
                GridViewCanvas.Enabled = true;
                GridViewPaintings.Enabled = true;
                GridViewDrawing.Enabled = true;
                GridViewPaper.Enabled = true;
                GridViewOffice.Enabled = true;
                GridViewWoodCutOut.Enabled = true;
                GridViewGeneral.Enabled = true;
                GridViewBrushCleaning.Enabled = true;
                GridViewEasels.Enabled = true;
                GridViewDrinkware.Enabled = true;
                GridViewApparel.Enabled = true;
                GridViewPromotional.Enabled = true;
                GridViewSoftBrushes.Enabled = true;
                GridViewCandleSupplies.Enabled = true;
                GridViewCandleFragance.Enabled = true;
            }
            else
            {
                GridViewCanvas.Enabled = false;
                GridViewPaintings.Enabled = false;
                GridViewDrawing.Enabled = false;
                GridViewPaper.Enabled = false;
                GridViewOffice.Enabled = false;
                GridViewWoodCutOut.Enabled = false;
                GridViewGeneral.Enabled = false;
                GridViewBrushCleaning.Enabled = false;
                GridViewEasels.Enabled = false;
                GridViewDrinkware.Enabled = false;
                GridViewApparel.Enabled = false;
                GridViewPromotional.Enabled = false;
                GridViewSoftBrushes.Enabled = false;
                GridViewCandleSupplies.Enabled = false;
                GridViewCandleFragance.Enabled = false;
            }
        }

        protected void btnSendNotification_Click(object sender, EventArgs e)
        {
            lblMsgContinue.Text = "You are going to send a message notifying that you are done with this inventory, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }
        protected void LoadGrids()
        {
            try
            {
                //Paints & Mediums
                SqlDataSourcePaintingsSaved.DataBind();
                GridViewPaintings.DataSource = SqlDataSourcePaintingsSaved;
                GridViewPaintings.DataBind();

                //Canvas & Surfaces
                SqlDataSourceCanvasSaved.DataBind();
                GridViewCanvas.DataSource = SqlDataSourceCanvasSaved;
                GridViewCanvas.DataBind();

                //Wood Cut Out
                SqlDataSourceWoodCutOutSaved.DataBind();
                GridViewWoodCutOut.DataSource = SqlDataSourceWoodCutOutSaved;
                GridViewWoodCutOut.DataBind();

                //Drawing Supplies
                SqlDataSourceDrawingSaved.DataBind();
                GridViewDrawing.DataSource = SqlDataSourceDrawingSaved;
                GridViewDrawing.DataBind();

                //Paper & Pads
                SqlDataSourcePaperSaved.DataBind();
                GridViewPaper.DataSource = SqlDataSourcePaperSaved;
                GridViewPaper.DataBind();

                //Office Supplies
                SqlDataSourceOfficeSaved.DataBind();
                GridViewOffice.DataSource = SqlDataSourceOfficeSaved;
                GridViewOffice.DataBind();

                //General Supplies
                SqlDataSourceGeneralSaved.DataBind();
                GridViewGeneral.DataSource = SqlDataSourceGeneralSaved;
                GridViewGeneral.DataBind();

                //Brush Cleaning Supplies
                SqlDataSourceBrushCleaningSaved.DataBind();
                GridViewBrushCleaning.DataSource = SqlDataSourceBrushCleaningSaved;
                GridViewBrushCleaning.DataBind();

                //Apparel
                SqlDataSourceApparelSaved.DataBind();
                GridViewApparel.DataSource = SqlDataSourceApparelSaved;
                GridViewApparel.DataBind();

                //Promotional Items
                SqlDataSourcePromotionalItemsSaved.DataBind();
                GridViewPromotional.DataSource = SqlDataSourcePromotionalItemsSaved;
                GridViewPromotional.DataBind();

                //Brushes
                SqlDataSourceSoftBrushesSaved.DataBind();
                GridViewSoftBrushes.DataSource = SqlDataSourceSoftBrushesSaved;
                GridViewSoftBrushes.DataBind();

                //Easels
                SqlDataSourceEaselsSaved.DataBind();
                GridViewEasels.DataSource = SqlDataSourceEaselsSaved;
                GridViewEasels.DataBind();

                //Drinkware
                SqlDataSourceDrinkwareSaved.DataBind();
                GridViewDrinkware.DataSource = SqlDataSourceDrinkwareSaved;
                GridViewDrinkware.DataBind();

                //Candle Supplies
                SqlDataSourceCandleSuppliesSaved.DataBind();
                GridViewCandleSupplies.DataSource = SqlDataSourceCandleSuppliesSaved;
                GridViewCandleSupplies.DataBind();

                //Candle Fragance
                SqlDataSourceCandleFraganceSaved.DataBind();
                GridViewCandleFragance.DataSource = SqlDataSourceCandleFraganceSaved;
                GridViewCandleFragance.DataBind();
            }
            catch(Exception ex)
            {
                MessageToUser(ex.Message);
            }
        }

        protected void SaveItem(string sSQL)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                
                oConSQL = conn.SQLOpenConnection();
                conn.SQLExecCommand(oConSQL, sSQL);
                conn.SQLCloseConnection(oConSQL);
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
        protected void ddlStock_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow Row = ((DropDownList)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            SavePainting(Convert.ToInt32(hdnRow.Value));
        }

        protected void ddlStockFraccs_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow Row = ((DropDownList)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            SavePainting(Convert.ToInt32(hdnRow.Value));
        }

        protected void ddlNeedPaint_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow Row = ((DropDownList)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            SavePainting(Convert.ToInt32(hdnRow.Value));
        }
        protected void ddlCanvasInStockBoxes_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow Row = ((DropDownList)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            SaveCanvas();
        }
        protected void ddlCanvasInStockSingles_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow Row = ((DropDownList)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            SaveCanvas();
        }
        protected void ddlInStock_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow Row = ((DropDownList)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            SavePaper(Convert.ToInt32(hdnRow.Value));
        }
        protected void ddlStockFraccs_SelectedIndexChanged1(object sender, EventArgs e)
        {
            GridViewRow Row = ((DropDownList)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            SavePaper(Convert.ToInt32(hdnRow.Value));
        }
        protected void ddlNeed_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow Row = ((DropDownList)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            SavePaper(Convert.ToInt32(hdnRow.Value));
        }
        protected void ddlWoodCutOutNeed_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow Row = ((DropDownList)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            SaveWoodCutOut(Convert.ToInt32(hdnRow.Value));
        }

        protected void ddlWoodCutOutStockSingles_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow Row = ((DropDownList)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            SaveWoodCutOut(Convert.ToInt32(hdnRow.Value));
        }

        protected void ddlWoodCutOutStockCases_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow Row = ((DropDownList)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            SaveWoodCutOut(Convert.ToInt32(hdnRow.Value));
        }

        protected void SavePainting(Int32 index)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                if (Session["id_inventory"] == null || Session["id_inventory"] == "" )
                    SaveInventory();
                if (ddlStudio.SelectedItem.Value != Session["id_studioInventory"] || txtDate.Text != Session["dateInventory"])
                    SaveInventory();

                Label lblid_Product = GridViewPaintings.Rows[index].FindControl("lblid_Product") as Label;
                DropDownList ddlStock = GridViewPaintings.Rows[index].FindControl("ddlStock") as DropDownList;
                DropDownList ddlStockFracc = GridViewPaintings.Rows[index].FindControl("ddlStockFraccs") as DropDownList;
                DropDownList ddlNeedPaint = GridViewPaintings.Rows[index].FindControl("ddlNeedPaint") as DropDownList;
                Int32 bNeed = 0;
                Int32 iInStock = Convert.ToInt32(ddlStock.SelectedItem.Value);
                Decimal dInStock = Convert.ToDecimal(ddlStockFracc.SelectedItem.Value);
                dInStock = dInStock + iInStock;

                if (Convert.ToInt32(ddlNeedPaint.SelectedItem.Value) > 0)
                    bNeed = 1;
                
                sSQL = "Spd_SaveInventoryItem " + Session["id_inventory"] + "," + lblid_Product.Text + "," + bNeed + "," + ddlNeedPaint.SelectedItem.Value + ",'" + dInStock + "',0," + Session["id_user"];
                SaveItem(sSQL);
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }        
        protected void SaveCanvas()
        {
            try
            {
                SaveCanvasByGridRowIndex(Convert.ToInt32(hdnRow.Value));
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void SaveDrawing(Int32 index)
        {
            string sMsg = ValidateDateStudio();
            if (sMsg != "")
            {
                MessageToUser(sMsg);
                return;
            }
            else
            {
                lblMessage.Text = "";
            }
            if (Session["id_inventory"] == null || Session["id_inventory"] == "")
                SaveInventory();
            if (ddlStudio.SelectedItem.Value != Session["id_studioInventory"] || txtDate.Text != Session["dateInventory"])
                SaveInventory();

            Label lblid_Product = GridViewDrawing.Rows[index].FindControl("lblid_Product") as Label;
                DropDownList ddlStock = GridViewDrawing.Rows[index].FindControl("ddlCanvasInStockBoxes") as DropDownList;
                CheckBox chkNeedDrawing = GridViewDrawing.Rows[index].FindControl("chkNeedDrawing") as CheckBox;
                Int32 bNeed = 0;
                if (chkNeedDrawing.Checked)
                    bNeed = 1;

                sSQL = "Spd_SaveInventoryItem " + Session["id_inventory"] + "," + lblid_Product.Text + "," + bNeed + ",0,0,0," + Session["id_user"];
                SaveItem(sSQL);
        }
        protected void chkNeedDrawing_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((CheckBox)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);
                SaveDrawing(Convert.ToInt32(hdnRow.Value));
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void SavePaper(Int32 index)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                if (Session["id_inventory"] == null || Session["id_inventory"] == "")
                    SaveInventory();
                if (ddlStudio.SelectedItem.Value != Session["id_studioInventory"] || txtDate.Text != Session["dateInventory"])
                    SaveInventory();

                Label lblid_Product = GridViewPaper.Rows[index].FindControl("lblid_Product") as Label;
                DropDownList ddlStock = GridViewPaper.Rows[index].FindControl("ddlInStock") as DropDownList;
                DropDownList ddlNeed = GridViewPaper.Rows[index].FindControl("ddlNeed") as DropDownList;
                DropDownList ddlStockFraccs = GridViewPaper.Rows[index].FindControl("ddlStockFraccs") as DropDownList;
                Int32 bNeed = 0;
                if (Convert.ToInt32(ddlNeed.SelectedItem.Value) > 0)
                    bNeed = 1;
                Int32 iInStock = Convert.ToInt32(ddlStock.SelectedItem.Value);
                Decimal dInStock = Convert.ToDecimal(ddlStockFraccs.SelectedItem.Value);
                dInStock += iInStock;

                 sSQL = "Spd_SaveInventoryItem " + Session["id_inventory"] + "," + lblid_Product.Text + "," + bNeed + "," + ddlNeed.SelectedItem.Value + "," + dInStock + ",0," + Session["id_user"];
                SaveItem(sSQL);
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void SaveWoodCutOut(Int32 index)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                if (Session["id_inventory"] == null || Session["id_inventory"] == "")
                    SaveInventory();
                if (ddlStudio.SelectedItem.Value != Session["id_studioInventory"] || txtDate.Text != Session["dateInventory"])
                    SaveInventory();

                Label lblid_Product = GridViewWoodCutOut.Rows[index].FindControl("lblid_Product") as Label;
                DropDownList ddlWoodCutOutStockCases = GridViewWoodCutOut.Rows[index].FindControl("ddlWoodCutOutStockCases") as DropDownList;
                DropDownList ddlWoodCutOutStockSingles = GridViewWoodCutOut.Rows[index].FindControl("ddlWoodCutOutStockSingles") as DropDownList;
                DropDownList ddlWoodCutOutNeed = GridViewWoodCutOut.Rows[index].FindControl("ddlWoodCutOutNeed") as DropDownList;

                Int32 bNeed = 0;
                if (Convert.ToInt32(ddlWoodCutOutNeed.SelectedItem.Value) > 0)
                    bNeed = 1;

                sSQL = "Spd_SaveInventoryItem " + Session["id_inventory"] + "," + lblid_Product.Text + "," + bNeed + "," + ddlWoodCutOutNeed.SelectedItem.Value + ",";
                sSQL += ddlWoodCutOutStockCases.SelectedItem.Value + "," + ddlWoodCutOutStockSingles.SelectedItem.Value + "," + Session["id_user"];
                SaveItem(sSQL);
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }        
        }

        protected void chkNeedOffice_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((CheckBox)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                SaveOffice(Convert.ToInt32(hdnRow.Value));
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void SaveOffice(Int32 index)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                if (Session["id_inventory"] == null || Session["id_inventory"] == "")
                    SaveInventory();
                if (ddlStudio.SelectedItem.Value != Session["id_studioInventory"] || txtDate.Text != Session["dateInventory"])
                    SaveInventory();

                Label lblid_Product = GridViewOffice.Rows[index].FindControl("lblid_Product") as Label;
                CheckBox chkNeedOffice = GridViewOffice.Rows[index].FindControl("chkNeedOffice") as CheckBox;
                Int32 bNeed = 0;
                if (chkNeedOffice.Checked)
                    bNeed = 1;

                sSQL = "Spd_SaveInventoryItem " + Session["id_inventory"] + "," + lblid_Product.Text + "," + bNeed + ",0,0,0," + Session["id_user"];
                SaveItem(sSQL);
            }
            catch(Exception ex)
            {
                MessageToUser(ex.Message);
            }
        }

        protected void SaveBrushCleaning(Int32 index)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                if (Session["id_inventory"] == null || Session["id_inventory"] == "")
                    SaveInventory();
                if (ddlStudio.SelectedItem.Value != Session["id_studioInventory"] || txtDate.Text != Session["dateInventory"])
                    SaveInventory();

                Label lblid_Product = GridViewBrushCleaning.Rows[index].FindControl("lblid_Product") as Label;
                CheckBox chkNeedBrushCleaning = GridViewBrushCleaning.Rows[index].FindControl("chkNeedBrushCleaning") as CheckBox;
                Int32 bNeed = 0;
                if (chkNeedBrushCleaning.Checked)
                    bNeed = 1;

                sSQL = "Spd_SaveInventoryItem " + Session["id_inventory"] + "," + lblid_Product.Text + "," + bNeed + ",0,0,0," + Session["id_user"];
                SaveItem(sSQL);
            }
            catch(Exception ex)
            {
                MessageToUser(ex.Message);
            }
        }
        protected void chkNeedBrushCleaning_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((CheckBox)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                SaveBrushCleaning(Convert.ToInt32(hdnRow.Value));
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void SaveGeneral(Int32 index)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                if (Session["id_inventory"] == null || Session["id_inventory"] == "")
                    SaveInventory();
                if (ddlStudio.SelectedItem.Value != Session["id_studioInventory"] || txtDate.Text != Session["dateInventory"])
                    SaveInventory();

                Label lblid_Product = GridViewGeneral.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblid_Product") as Label;
                CheckBox chkNeedGeneral = GridViewGeneral.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("chkNeedGeneral") as CheckBox;
                Int32 bNeed = 0;
                if (chkNeedGeneral.Checked)
                    bNeed = 1;

                sSQL = "Spd_SaveInventoryItem " + Session["id_inventory"] + "," + lblid_Product.Text + "," + bNeed + ",0,0,0," + Session["id_user"];
                SaveItem(sSQL);
            }
            catch(Exception ex)
            {
                MessageToUser(ex.Message);
            }
        }
        protected void chkNeedGeneral_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
            GridViewRow Row = ((CheckBox)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

                SaveGeneral(Convert.ToInt32(hdnRow.Value));
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void SaveApparel(Int32 index)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                if (Session["id_inventory"] == null || Session["id_inventory"] == "")
                    SaveInventory();
                if (ddlStudio.SelectedItem.Value != Session["id_studioInventory"] || txtDate.Text != Session["dateInventory"])
                    SaveInventory();

                Label lblid_Product = GridViewApparel.Rows[index].FindControl("lblid_Product") as Label;
                CheckBox chkNeedApparel = GridViewApparel.Rows[index].FindControl("chkNeedApparel") as CheckBox;
                Int32 bNeed = 0;
                if (chkNeedApparel.Checked)
                    bNeed = 1;

                sSQL = "Spd_SaveInventoryItem " + Session["id_inventory"] + "," + lblid_Product.Text + "," + bNeed + ",0,0,0," + Session["id_user"];
                SaveItem(sSQL);
            }
            catch(Exception ex)
            {
                MessageToUser(ex.Message);
            }
        }
        protected void chkNeedApparel_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((CheckBox)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                SaveApparel(Convert.ToInt32(hdnRow.Value));
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void SavePromotional(Int32 index)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                if (Session["id_inventory"] == null || Session["id_inventory"] == "")
                    SaveInventory();
                if (ddlStudio.SelectedItem.Value != Session["id_studioInventory"] || txtDate.Text != Session["dateInventory"])
                    SaveInventory();

                Label lblid_Product = GridViewPromotional.Rows[index].FindControl("lblid_Product") as Label;
                CheckBox chkNeedPromotional = GridViewPromotional.Rows[index].FindControl("chkNeedPromotional") as CheckBox;
                Int32 bNeed = 0;
                if (chkNeedPromotional.Checked)
                    bNeed = 1;

                sSQL = "Spd_SaveInventoryItem " + Session["id_inventory"] + "," + lblid_Product.Text + "," + bNeed + ",0,0,0," + Session["id_user"];
                SaveItem(sSQL);
            }
            catch(Exception ex)
            {
                MessageToUser(ex.Message);
            }
        }
        protected void chkNeedPromotional_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((CheckBox)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                SavePromotional(Convert.ToInt32(hdnRow.Value));
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void SaveSoftBrushes(Int32 index)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                if (Session["id_inventory"] == null || Session["id_inventory"] == "")
                    SaveInventory();
                if (ddlStudio.SelectedItem.Value != Session["id_studioInventory"] || txtDate.Text != Session["dateInventory"])
                    SaveInventory();

                Label lblid_Product = GridViewSoftBrushes.Rows[index].FindControl("lblid_Product") as Label;
                DropDownList ddlNeedSoftBrushes = GridViewSoftBrushes.Rows[index].FindControl("ddlNeedSoftBrushes") as DropDownList;
                Int32 bNeed = 0;
                if (Convert.ToInt32(ddlNeedSoftBrushes.SelectedItem.Value) > 0)
                    bNeed = 1;

                sSQL = "Spd_SaveInventoryItem " + Session["id_inventory"] + "," + lblid_Product.Text + "," + bNeed + "," + ddlNeedSoftBrushes.SelectedItem.Value + ",0,0," + Session["id_user"];
                SaveItem(sSQL);
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
            }
        }
        protected void ddlNeedSoftBrushes_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((DropDownList)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                SaveSoftBrushes(Convert.ToInt32(hdnRow.Value));
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void SaveEasels(Int32 index)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                if (Session["id_inventory"] == null || Session["id_inventory"] == "")
                    SaveInventory();
                if (ddlStudio.SelectedItem.Value != Session["id_studioInventory"] || txtDate.Text != Session["dateInventory"])
                    SaveInventory();

                Label lblid_Product = GridViewEasels.Rows[index].FindControl("lblid_Product") as Label;
                CheckBox chkNeedEasels = GridViewEasels.Rows[index].FindControl("chkNeedEasels") as CheckBox;
                Int32 bNeed = 0;
                if (chkNeedEasels.Checked)
                    bNeed = 1;

                sSQL = "Spd_SaveInventoryItem " + Session["id_inventory"] + "," + lblid_Product.Text + "," + bNeed + ",0,0,0," + Session["id_user"];
                SaveItem(sSQL);
            }
            catch(Exception ex)
            {
                MessageToUser(ex.Message);
            }
        }
        protected void chkNeedEasels_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((CheckBox)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                SaveEasels(Convert.ToInt32(hdnRow.Value));
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void SavedDrinkware(Int32 Index)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                if (Session["id_inventory"] == null || Session["id_inventory"] == "")
                    SaveInventory();
                if (ddlStudio.SelectedItem.Value != Session["id_studioInventory"] || txtDate.Text != Session["dateInventory"])
                    SaveInventory();

                Label lblid_Product = GridViewDrinkware.Rows[Index].FindControl("lblid_Product") as Label;
                CheckBox chkNeedDrinkware = GridViewDrinkware.Rows[Index].FindControl("chkNeedDrinkware") as CheckBox;
                Int32 bNeed = 0;
                if (chkNeedDrinkware.Checked)
                    bNeed = 1;

                sSQL = "Spd_SaveInventoryItem " + Session["id_inventory"] + "," + lblid_Product.Text + "," + bNeed + ",0,0,0," + Session["id_user"];
                SaveItem(sSQL);
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
            }
        }
        protected void chkNeedDrinkware_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((CheckBox)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                SavedDrinkware(Convert.ToInt32(hdnRow.Value));
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void SaveCanvasByGridRowIndex(Int32 index)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                if (Session["id_inventory"] == null || Session["id_inventory"] == "")
                    SaveInventory();
                if (ddlStudio.SelectedItem.Value != Session["id_studioInventory"] || txtDate.Text != Session["dateInventory"])
                    SaveInventory();

                Label lblid_Product = GridViewCanvas.Rows[index].FindControl("lblid_Product") as Label;
                DropDownList ddlStock = GridViewCanvas.Rows[index].FindControl("ddlCanvasInStockBoxes") as DropDownList;
                DropDownList ddlCanvasInStockSingles = GridViewCanvas.Rows[index].FindControl("ddlCanvasInStockSingles") as DropDownList;

                sSQL = "Spd_SaveInventoryItem " + Session["id_inventory"] + "," + lblid_Product.Text + ",0,0," + ddlStock.SelectedItem.Value + "," + ddlCanvasInStockSingles.SelectedItem.Value + "," + Session["id_user"];
                SaveItem(sSQL);
            }
            catch(Exception ex)
            {
                MessageToUser(ex.Message);
            }
        }

        protected void SavedCandleSupplies(Int32 Index)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                if (Session["id_inventory"] == null || Session["id_inventory"] == "")
                    SaveInventory();
                if (ddlStudio.SelectedItem.Value != Session["id_studioInventory"] || txtDate.Text != Session["dateInventory"])
                    SaveInventory();

                Label lblid_Product = GridViewCandleSupplies.Rows[Index].FindControl("lblid_Product") as Label;
                CheckBox chkNeedCandleSupplies = GridViewCandleSupplies.Rows[Index].FindControl("chkNeedCandleSupplies") as CheckBox;
                Int32 bNeed = 0;
                if (chkNeedCandleSupplies.Checked)
                    bNeed = 1;

                sSQL = "Spd_SaveInventoryItem " + Session["id_inventory"] + "," + lblid_Product.Text + "," + bNeed + ",0,0,0," + Session["id_user"];
                SaveItem(sSQL);
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
            }
        }

        protected void SavedCandleFragance(Int32 Index)
        {
            try
            {
                string sMsg = ValidateDateStudio();
                if (sMsg != "")
                {
                    MessageToUser(sMsg);
                    return;
                }
                else
                {
                    lblMessage.Text = "";
                }
                if (Session["id_inventory"] == null || Session["id_inventory"] == "")
                    SaveInventory();
                if (ddlStudio.SelectedItem.Value != Session["id_studioInventory"] || txtDate.Text != Session["dateInventory"])
                    SaveInventory();

                Label lblid_Product = GridViewCandleFragance.Rows[Index].FindControl("lblid_Product") as Label;
                CheckBox chkNeedCandleFragance = GridViewCandleFragance.Rows[Index].FindControl("chkNeedCandleFragance") as CheckBox;
                Int32 bNeed = 0;
                if (chkNeedCandleFragance.Checked)
                    bNeed = 1;

                sSQL = "Spd_SaveInventoryItem " + Session["id_inventory"] + "," + lblid_Product.Text + "," + bNeed + ",0,0,0," + Session["id_user"];
                SaveItem(sSQL);
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
            }
        }
        protected void chkNeedCandleSupplies_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((CheckBox)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                SavedCandleSupplies(Convert.ToInt32(hdnRow.Value));
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void chkNeedCandleFragance_CheckedChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((CheckBox)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                SavedCandleFragance(Convert.ToInt32(hdnRow.Value));
            }
            catch (Exception ex)
            {
                MessageToUser(ex.Message);
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
    }
}