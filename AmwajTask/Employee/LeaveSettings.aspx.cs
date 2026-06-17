using System;
using System.Data;

namespace AmwajTask.Employee
{
    public partial class LeaveSettings : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSettings();
            }
        }

        private void LoadSettings()
        {
            DataTable dt = DbManager.GetDataTable(
                "select * from leave_settings where id = 1");

            if (dt.Rows.Count > 0)
            {
                txtMinDays.Text =
                    dt.Rows[0]["min_days_per_leave"].ToString();

                txtMaxDays.Text =
                    dt.Rows[0]["max_days_per_leave"].ToString();

                txtMaxYearDays.Text =
                    dt.Rows[0]["max_days_per_year"].ToString();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;
            int minDays = Convert.ToInt32(txtMinDays.Text);
            int maxDays = Convert.ToInt32(txtMaxDays.Text);
            int maxYearDays = Convert.ToInt32(txtMaxYearDays.Text);

            if (minDays > maxDays)
            {
                ShowMessage(
                    "الحد الأدنى لا يمكن أن يكون أكبر من الحد الأقصى",
                    false);

                return;
            }

            DataTable dt = DbManager.GetDataTable(
                "select * from leave_settings");

            string sql;

            if (dt.Rows.Count == 0)
            {
                sql = $@"
        insert into leave_settings
        (
            id,
            min_days_per_leave,
            max_days_per_leave,
            max_days_per_year,
            created_at
        )
        values
        (
            1,
            {minDays},
            {maxDays},
            {maxYearDays},
            GETDATE()
        )";
            }
            else
            {
                sql = $@"
        update leave_settings
        set
            min_days_per_leave = {minDays},
            max_days_per_leave = {maxDays},
            max_days_per_year = {maxYearDays},
            updated_at = GETDATE()
        where id = 1";
            }

            DbManager.ExecuteNonQuery(sql);

            ShowMessage("تم حفظ الإعدادات بنجاح", true);
        }

        private void ShowMessage(string message, bool success)
        {
            lblResult.Text = message;

            if (success)
                lblResult.ForeColor =
                    System.Drawing.Color.Green;
            else
                lblResult.ForeColor =
                    System.Drawing.Color.Red;
        }
    }
}