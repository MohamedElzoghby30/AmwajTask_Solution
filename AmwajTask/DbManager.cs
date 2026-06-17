using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace AmwajTask
{
    public static class DbManager
    {
        private static readonly string conStr =
            ConfigurationManager.ConnectionStrings["MyConnection"].ConnectionString;

        public static int ExecuteNonQuery(string query)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();
                    return cmd.ExecuteNonQuery();
                }
            }
        }

        public static object ExecuteScalar(string query)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();
                    return cmd.ExecuteScalar();
                }
            }
        }

        public static DataTable GetDataTable(string query)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                using (SqlDataAdapter da = new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    return dt;
                }
            }
        }
    }
}