using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;


namespace PHVSystem.App_Code
{
	public class Conn
	{
		private SqlConnection oConSQL;
		public Variables vars  = new Variables();
		private SqlCommand sCommanSQL = new SqlCommand();
		private SqlDataReader dr;
		

		public SqlConnection SQLOpenConnection()
		{
			string connectionString = ConfigurationManager.ConnectionStrings["db_phvConnectionString"].ConnectionString;

            // Create SqlConnection using the retrieved connection string


            try
            {
                oConSQL = new SqlConnection("data source=" + vars.gsServidor + ";initial catalog=" + vars.gsBase + ";persist security info=False;user id=" + vars.gsUsuario + ";password=" + vars.gsDBPassWord + ";workstation id=ahernandez;packet size=4096;");
                oConSQL.Open();
                return oConSQL;
			}
			catch (Exception ex) {
				HttpContext.Current.Session["sMsgDBConn"] = ex.Message;
                return null;			
            }
		}

		public string SQLCloseConnection(SqlConnection oConSQL)
		{
			try
			{
				if (oConSQL.State == ConnectionState.Open)
				{
					oConSQL.Close();
					return "";
				}
				else {
					return "";
				}
			}
			catch (Exception ex) {
				return ex.Message;				
			}
		}
		public SqlDataReader SQLOpenRd(SqlConnection oConSQL, string CommandText) {
			sCommanSQL.Connection = oConSQL;
			sCommanSQL.CommandType = CommandType.Text;
			sCommanSQL.CommandText = CommandText;
			try
			{
				dr = sCommanSQL.ExecuteReader();
				return dr;
			}
			catch (Exception ex) {
				
				return null;
			}
		}

		public string SQLExecCommand(SqlConnection oConSQL, string CommandText) {
			sCommanSQL.Connection = oConSQL;
			sCommanSQL.CommandType = CommandType.Text;
			sCommanSQL.CommandText = CommandText;
			try {
				sCommanSQL.ExecuteNonQuery();
				return "";
			}
			catch (Exception ex) {
				return ex.Message;
			}
		}
	}
}