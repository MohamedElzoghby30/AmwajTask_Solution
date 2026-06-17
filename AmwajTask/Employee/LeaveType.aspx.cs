using System;
using System.Data;
using System.Web.UI;

namespace AmwajTask.Employee
{
    public partial class LeaveType : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();

                if (Request.QueryString["id"] != null)
                {
                    LoadLeaveType(Convert.ToInt32(Request.QueryString["id"]));

                   
                }
                else
                {
                    btnSave.Visible = true;
                    btnUpdate.Visible = false;
                    btnNew.Visible = false;
                }
            }
        }

        private void LoadData()
        {
            gvLeaveTypes.DataSource =
                DbManager.GetDataTable(
                    "select * from leave_type order by id desc");

            gvLeaveTypes.DataBind();
        }

        private void LoadLeaveType(int id)
        {
            DataTable dt = DbManager.GetDataTable(
                $"select * from leave_type where id={id}");

            if (dt.Rows.Count > 0)
            {
                txtName.Text = dt.Rows[0]["name"].ToString();

                chkActive.Checked =
                    Convert.ToBoolean(dt.Rows[0]["is_active"]);

                divActive.Visible = true;
                btnSave.Visible = false;
                btnUpdate.Visible = true;
                btnNew.Visible = true;
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            DataTable dt = DbManager.GetDataTable(
                $"select * from leave_type where name=N'{txtName.Text.Trim()}'");

            if (dt.Rows.Count > 0)
            {
                ShowMessage("نوع الإجازة مسجل بالفعل", false);
                return;
            }

            string sql = $@"
            insert into leave_type
            (
                name,
                created_at,
                is_active
            )
            values
            (
                N'{txtName.Text.Trim()}',
                GETDATE(),
                1
            )";

            DbManager.ExecuteNonQuery(sql);

            ShowMessage("تم الحفظ بنجاح", true);

            LoadData();
            ClearForm();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(Request.QueryString["id"]);

            DataTable dt = DbManager.GetDataTable(
                $"select * from leave_type where name=N'{txtName.Text.Trim()}' and id<>{id}");

            if (dt.Rows.Count > 0)
            {
                ShowMessage("نوع الإجازة مسجل بالفعل", false);
                return;
            }

            string sql = $@"
            update leave_type
            set
                name = N'{txtName.Text.Trim()}',
                is_active = {(chkActive.Checked ? 1 : 0)},
                updated_at = GETDATE()
            where id = {id}";

            DbManager.ExecuteNonQuery(sql);

            Response.Redirect("LeaveType.aspx");
        }

        protected void btnNew_Click(object sender, EventArgs e)
        {
            Response.Redirect("LeaveType.aspx");
        }

        private void ClearForm()
        {
            txtName.Text = "";
            txtName.Focus();
        }

        private void ShowMessage(string message, bool success)
        {
            lblResult.Text = message;

            if (success)
                lblResult.ForeColor = System.Drawing.Color.Green;
            else
                lblResult.ForeColor = System.Drawing.Color.Red;
        }
    }
}