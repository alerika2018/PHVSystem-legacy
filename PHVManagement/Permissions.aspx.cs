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
    public partial class Permissions : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        SqlDataReader dr;
        Conn conn = new Conn();
        Variables vars = new Variables();
        Functions func = new Functions();
        string sSQL = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            SqlDataReader drChild;
            SqlConnection oconSQL2;
            if (!Page.IsPostBack)
            {   
                try
                {
                    oconSQL2 = conn.SQLOpenConnection();
                    oConSQL = conn.SQLOpenConnection();
                    dr = conn.SQLOpenRd(oConSQL, "Spd_BS_MenuParentsName");
                    while (dr.Read())
                    {
                        TreeNode parentnode;
                        parentnode = new TreeNode(dr.GetString(1));
                        TreeView1.Nodes.Add(parentnode);
                        drChild = conn.SQLOpenRd(oconSQL2, "Spd_BS_MenuChildsName " + Convert.ToString(dr.GetInt32(0)));
                        while (drChild.Read())
                        {
                            TreeNode childnode;
                            childnode = new TreeNode(drChild.GetString(0));
                            childnode.ShowCheckBox = true;
                            parentnode.ChildNodes.Add(childnode);
                        }
                        drChild.Close();
                    }
                    dr.Close();

                    conn.SQLCloseConnection(oconSQL2);
                    conn.SQLCloseConnection(oConSQL);
                }
                catch (Exception ex)
                {
                    //if (oconSQL2.State == ConnectionState.Open)
                    //    oconSQL2.Close();
                    lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
            }
        }

        protected void ddlPerfiles_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                CleanTree();
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_GetPermissionsByProfileNewSystem " + ddlPerfiles.SelectedItem.Value;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                while (dr.Read())
                {
                    TreeNode node = TreeView1.FindNode(dr.GetString(3));
                    TreeNode nodeChild = FindChildNodes(node, dr.GetString(2));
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

        protected TreeNode FindChildNodes(TreeNode trNode , string searchstring )
        {
            for (Int32 vLoop = 0; vLoop <= trNode.ChildNodes.Count; vLoop++)
            {
                TreeNode trChildNode = trNode.ChildNodes[vLoop];
                if (trChildNode.Value == searchstring)
                {
                    trChildNode.Checked = true;
                    return trNode;
                }
                //else 
                //{
                //    TreeNode trAnswerNode = FindChildNodes(trChildNode, searchstring);
                //    if(trAnswerNode != null)
                //    {
                //        return trNode;
                //    }                    
                //}
            }
            return null;
         
        }
        protected void CleanTree()
        {
            foreach (TreeNode node in TreeView1.Nodes)
            {
                foreach (TreeNode childNode in node.ChildNodes)
                {
                    childNode.Checked = false;
                }
            }
        }
        protected void SelectAllNodes()
        {
            foreach (TreeNode node in TreeView1.Nodes)
            {
                foreach (TreeNode childNode in node.ChildNodes)
                {
                    childNode.Checked = true;
                }
            }
        }

        protected void cmdSeleccionar_Click(object sender, EventArgs e)
        {
            SelectAllNodes();
        }

        protected void cmdDeseleccionar_Click(object sender, EventArgs e)
        {
            CleanTree();
        }

        protected void cmdUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlPerfiles.SelectedItem.Value == "0")
                {
                    lblMsgModal.Text = "Select a profile";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                oConSQL = conn.SQLOpenConnection();
                string sPermisos="";
                
                foreach(TreeNode node in TreeView1.Nodes)
                {
                    foreach(TreeNode childNode in node.ChildNodes)
                    {
                        if(childNode.Checked == true)
                        {
                            sPermisos += childNode.Text + ",";
                        }
                    }
                }

                sSQL = "Spd_SavePermissionsByfile " + ddlPerfiles.SelectedItem.Value + ",'" + sPermisos + "'";
                conn.SQLExecCommand(oConSQL, sSQL);
                conn.SQLCloseConnection(oConSQL);
                lblMsgModal.Text = "Permissions Updated";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);

            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
    }
}