using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;
using System.Web.Configuration;
using System.Configuration;

namespace PHVManagement
{
    public partial class SiteMaster : MasterPage
    {
        SqlConnection oConSQL;
        SqlDataReader dr;
        Conn conn = new Conn();
        string sSQL;

        protected void Page_Load(object sender, EventArgs e)
        {
            //'ESTE CODIGO ES PARA MANDAR EL MENSAJE DE EXPIRACION DE SESION
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            //if (!this.IsPostBack)
            //{
            Session["Reset"] = true;
            Configuration config = WebConfigurationManager.OpenWebConfiguration("~/Web.Config");
            SessionStateSection section = (SessionStateSection)config.GetSection("system.web/sessionState");
            int timeout = (int)section.Timeout.TotalMinutes * 1000 * 60;
            Page.ClientScript.RegisterStartupScript(this.GetType(), "SessionAlert", "SessionExpireAlert(" + timeout + ");", true);
            //}



            string sCurrentPage = Request.Url.ToString();
            if ((Session["id_profile"] == null) || (Session["id_user"] == null))
            {
                Response.Redirect("Login");
            }

            if (Page.IsPostBack == false)
            {

                //revisar menus activos
                oConSQL = conn.SQLOpenConnection();

                try
                {
                    //SqlDataReader dr;

                    string sPagina = sCurrentPage.Substring(0, sCurrentPage.LastIndexOf("/"));
                    string sTitle = "";
                    //string sSQL = "";
                    Int32 iGrantAccess = 0;

                    sCurrentPage = sCurrentPage.Substring(sPagina.Length, (sCurrentPage.Length - sPagina.Length));
                    sCurrentPage = sCurrentPage.Substring(1, sCurrentPage.Length - 1);
                    if (sCurrentPage.Contains(".aspx") == false)
                    {
                        sCurrentPage = sCurrentPage + ".aspx";
                    }

                    sSQL = "Spd_GrantPageAccessByProfile " + Session["id_profile"] + ",'" + sCurrentPage.ToUpper() + "'";
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();
                    iGrantAccess = dr.GetInt32(0);
                    sTitle = dr.GetString(1);
                    dr.Close();

                    if (iGrantAccess == 0)
                    {
                        conn.SQLCloseConnection(oConSQL);
                        Response.Redirect("home");
                    }

                    lblPageTitle.Text = sTitle;
                    lblLogin.Text = Session["name_user"] + " - " + Session["profile"];
                    lblSystem_Title.Text = Session["systemTitle"] + "";

                    //ocultar menus inactivos
                    sSQL = "Spd_MenusActivosInactivosNewSystem " + Session["id_profile"];
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    while (dr.Read())
                    {
                        string sMenu = (string)(dr["idmenu_newsystem"]);
                        int iEntrar = (int)dr["Entrar"];
                        //quitar la linea    & sMenu != "menu_private_party_forms_offsite") cuando se haga la migracion total, hay que poner ese menu inhabilitado en la base de datos
                        if (iEntrar == 0 & sMenu != "menu_private_party_forms_offsite" & sMenu != "menu_management_Error_log")
                        {
                            this.FindControl(sMenu).Visible = false;
                        }

                    } 
                    dr.Close();
                    oConSQL.Close();

                    HideMenus();

                }
                catch (Exception ex)
                {
                    string s = ex.Message;
                }

            }
        }

        private void HideMenus()
        {
            if ((menu_catalogs_stores.Visible == false) && (menu_catalogs_artist.Visible == false) && (menu_catalogs_painting_inventory.Visible == false) && (menu_catalogs_product_category.Visible == false) && (menu_catalogs_product_meassures.Visible == false) && (menu_catalogs_products.Visible == false))
            {
                menu_catalogs.Visible = false;
            }
            if ((menu_proccesses_for_artist_capture_classes.Visible == false) && (menu_proccesses_for_artist_capture_bonuses.Visible == false) && (menu_searches_artist_record.Visible==false))
            {
                menu_processes_for_artists.Visible = false;
            }
            if((menu_processes_for_managers_file_system_review.Visible==false) && (menu_processes_for_managers_file_system_reviewed.Visible==false) && (menu_processes_for_managers_file_system_reminders.Visible==false) && (menu_processes_filesystemremindermanagers.Visible==false) && (menu_searches_locations_for_paintings.Visible==false) )
            {
                menu_processes_filling_system.Visible = false;
            }
            if ((menu_processes_for_managers_inventory.Visible==false) && (menu_processes_review_inventory.Visible==false) && (menu_current_inventory.Visible==false))
            {
                menu_inventory.Visible = false;
            }
            if ((menu_processes_review_classes.Visible==false) && (menu_bills_miles.Visible==false) && (menu_processes_review_bonuses.Visible==false) && (menu_processes_payroll.Visible==false) && (menu_processes_payroll_notifications.Visible==false) && (menu_docs_payroll_history.Visible==false) && (menu_management_payments_parameters.Visible==false) )
            {
                menu_billNpayment.Visible = false;
            }
            if ((menu_processes_studio_check_list.Visible ==false) && (menu_processes_pictures_for_studio_checklist.Visible==false) && (menu_msgs_reports.Visible==false) && (menu_management_general_daily_tasks.Visible==false) && (menu_processes_for_managers_manager_tasks.Visible ==false) && (menu_processes_review_manager_tasks.Visible==false) )
            {
                menu_Supervision.Visible = false;
            }
            if ((menu_msgs_send_mails.Visible==false) && (menu_msgs_sent_employee_mails.Visible==false) && (menu_searches_roster.Visible==false) && (menu_msgs_messages.Visible==false) )
            {
                menu_internalCommunication.Visible = false;
            }
            if ((menu_msgs_create_customer_template_mails.Visible==false) && (menu_msgs_modify_customer_template_mails.Visible==false) && (menu_msgs_customer_mails.Visible==false) && (menu_msgs_sent_customer_mails.Visible==false))
            {
                menu_customerCommunication.Visible = false;
            }
            if ((menu_private_party_forms_insite.Visible==false) && (menu_processes_for_managers_private_party_review.Visible==false) && (menu_docs_offsite_docs.Visible==false))
            {
                menu_PP.Visible = false;
            }
            if ((menu_management_create_users.Visible==false) && (menu_management_profiles.Visible==false) && (menu_management_permissions_by_profile.Visible==false) && (menu_management_access_by_users.Visible==false) && (menu_management_general_parameters.Visible==false))
            {
                menu_Admin.Visible = false;
            }
            if ((menu_my_account_personal_data.Visible==false) && (menu_my_account_door_code.Visible==false) && (menu_my_account_change_password.Visible==false) && (menu_my_account_log_out.Visible==false))
            {
                menu_my_account.Visible = false;
            }
        }

        protected void btnYes_Click(object sender, EventArgs e)
        {
            Page.ClientScript.RegisterStartupScript(this.GetType(), "redirect", "window.location = window.location.href;", true);
        }
    }
}