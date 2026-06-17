using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace AmwajTask.Employee
{
    public partial class Educational_Qualification : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();

                if (Request.QueryString["id"] != null)
                {
                    LoadQualification(
                        Convert.ToInt32(Request.QueryString["id"]));

                   
                }
                else
                {
                    btnSave.Visible = true;
                    btnUpdate.Visible = false;
                }
            }
        }
        private void LoadQualification(int id)
        {
            DataTable dt = DbManager.GetDataTable(
                $"select * from educational_qualification where id={id}");

            if (dt.Rows.Count > 0)
            {
                txtName.Text = dt.Rows[0]["name"].ToString();

                chkActive.Checked =
                    Convert.ToBoolean(dt.Rows[0]["is_active"]);

                divActive.Visible = true;
                btnSave.Visible = false;
                btnUpdate.Visible = true;
            }
        }
        private void LoadData()
        {
            gvQualifications.DataSource =
                DbManager.GetDataTable("select * from educational_qualification order by id desc");

            gvQualifications.DataBind();
        }
      
        protected void btnSave_Click(object sender, EventArgs e)
        {
            DataTable dtCheck = DbManager.GetDataTable(
                $"select * from educational_qualification where name=N'{txtName.Text.Trim()}'");

            if (dtCheck.Rows.Count > 0)
            {
                ShowMessage("هذا المؤهل مسجل بالفعل", false);

                return;
            }

            string sql = $@"
    insert into educational_qualification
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

            ShowMessage("تم حفظ المؤهل بنجاح", true);
            ClearForm();

        }
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(Request.QueryString["id"]);

            DataTable dtCheck = DbManager.GetDataTable( $"select * from educational_qualification  where name = N'{txtName.Text.Trim()}' and id<>{ id}");

            if (dtCheck.Rows.Count > 0)
            {
                ShowMessage("هذا المؤهل مسجل بالفعل", false);

                return;
            }

            string sql = $@" update educational_qualification  set  name=N'{txtName.Text.Trim()}',  is_active={(chkActive.Checked ? 1 : 0)},  updated_at=GETDATE() where id={id}";

            DbManager.ExecuteNonQuery(sql);

            Response.Redirect("Educational_Qualification.aspx");
        }
        protected void btnNew_Click(object sender, EventArgs e)
        {
            ClearForm();
        }
        private void ShowMessage(string message, bool success)
        {
            lblResult.Text = message;

            if (success)
            {
                lblResult.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblResult.ForeColor = System.Drawing.Color.Red;
            }
        }
        private void ClearForm()
        {
           
            txtName.Text = "";
            txtName.Focus();
           
        }
       
    }
}