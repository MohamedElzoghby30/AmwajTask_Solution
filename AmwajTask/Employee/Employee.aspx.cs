using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AmwajTask.Employee
{
    public partial class Employee : System.Web.UI.Page
    {
        private int PageNumber
        {
            get
            {
                return ViewState["PageNumber"] == null
                    ? 1
                    : Convert.ToInt32(ViewState["PageNumber"]);
            }
            set
            {
                ViewState["PageNumber"] = value;
            }
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();

                if (Request.QueryString["id"] != null)
                {
                    LoadEmployee(Convert.ToInt32(Request.QueryString["id"]));
                }
            }
        }
        protected void txtSearch_TextChanged(
    object sender,
    EventArgs e)
        {
            PageNumber = 1;
            LoadData();
        }
        private void LoadData()
        {
            int pageSize = 5;
            int offset = (PageNumber - 1) * pageSize;

            string where = "";

            if (!string.IsNullOrWhiteSpace(txtSearch.Text))
            {
                string search = txtSearch.Text.Trim();

                where = $@"
        WHERE
            CAST(e.id AS NVARCHAR) LIKE N'%{search}%'
            OR e.employee_name LIKE N'%{search}%'
            OR e.phone_number LIKE N'%{search}%'";
            }

            string sql = $@"
SELECT
    e.id,
    e.employee_name,
    e.phone_number,
    e.birth_date,
    q.name qualification_name,
    ISNULL(SUM(el.days_count),0) total_leave_days
FROM employee e
INNER JOIN educational_qualification q
    ON e.educational_qualification_id=q.id
LEFT JOIN employee_leave el
    ON e.id=el.employee_id
{where}
GROUP BY
    e.id,
    e.employee_name,
    e.phone_number,
    e.birth_date,
    q.name
ORDER BY e.id DESC
OFFSET {offset} ROWS
FETCH NEXT {pageSize} ROWS ONLY";

            gvEmployees.DataSource =
                DbManager.GetDataTable(sql);

            gvEmployees.DataBind();

            LoadPager(where);
        }
        private void LoadPager(string where)
        {
            DataTable dt = DbManager.GetDataTable($@"
        select count(*) total
        from employee e
        {where}");

            int totalRecords =
                Convert.ToInt32(dt.Rows[0]["total"]);

            int totalPages =
                (int)Math.Ceiling(totalRecords / 5.0);

            if (totalPages == 0)
                totalPages = 1;

            lblPage.Text =
                $"صفحة {PageNumber} من {totalPages}";

            btnPrev.Enabled = PageNumber > 1;
            btnNext.Enabled = PageNumber < totalPages;
        }
        protected void btnPrev_Click(object sender, EventArgs e)
        {
            if (PageNumber > 1)
            {
                PageNumber--;
                LoadData();
            }
        }
        protected void btnNext_Click(object sender, EventArgs e)
        {
            PageNumber++;
            LoadData();
        }
        private void LoadEmployee(int id)
        {
            DataTable dt = DbManager.GetDataTable($"select * from employee where id={id}");

            if (dt.Rows.Count > 0)
            {
                txtName.Text = dt.Rows[0]["employee_name"].ToString();
                txtPhone.Text = dt.Rows[0]["phone_number"].ToString();
                txtBirthDate.Text = Convert.ToDateTime(dt.Rows[0]["birth_date"]).ToString("yyyy-MM-dd");

                string qualificationId = dt.Rows[0]["educational_qualification_id"].ToString();
                DataTable dtQualification = DbManager.GetDataTable($"select * from educational_qualification where id={qualificationId}");

                if (dtQualification.Rows.Count > 0)
                {
                    bool isActive = Convert.ToBoolean(dtQualification.Rows[0]["is_active"]);
                    if (!isActive)
                    {
                        ddlQualification.DataBind();
                        ddlQualification.Items.Add(
                            new ListItem(dtQualification.Rows[0]["name"].ToString() + " (غير مفعل)", qualificationId));
                        lblResult.Text = "الموظف مرتبط بمؤهل دراسي غير مفعل";
                        lblResult.ForeColor = System.Drawing.Color.Orange;
                    }
                }

                ddlQualification.SelectedValue = qualificationId;
                btnSave.Visible = false;
                btnUpdate.Visible = true;
                btnDelete.Visible = true;
            }
        }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            DataTable dt = DbManager.GetDataTable($@"
select * from employee
where employee_name = N'{txtName.Text.Trim()}'
   or phone_number = '{txtPhone.Text.Trim()}'");

            if (dt.Rows.Count > 0)
            {
                if (dt.Rows[0]["employee_name"].ToString().Trim().ToLower() == txtName.Text.Trim().ToLower())
                {
                    ShowMessage("اسم الموظف مسجل بالفعل", false);
                    return;
                }
                if (dt.Rows[0]["phone_number"].ToString() == txtPhone.Text.Trim())
                {
                    ShowMessage("رقم الهاتف مسجل بالفعل", false);
                    return;
                }
            }

            if (Convert.ToDateTime(txtBirthDate.Text) > DateTime.Today)
            {
                ShowMessage("تاريخ الميلاد غير صحيح", false);
                return;
            }

            string sql = $@"
insert into employee (employee_name, phone_number, birth_date, educational_qualification_id, created_at)
values (N'{txtName.Text.Trim()}', '{txtPhone.Text.Trim()}', '{txtBirthDate.Text}', {ddlQualification.SelectedValue}, GETDATE())";

            DbManager.ExecuteNonQuery(sql);
            ShowMessage("تم حفظ الموظف بنجاح", true);
            LoadData();
            ClearForm();
        }
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(Request.QueryString["id"]);
            DataTable dt = DbManager.GetDataTable($"select * from employee where phone_number='{txtPhone.Text.Trim()}' and id<>{id}");

            if (dt.Rows.Count > 0)
            {
                ShowMessage("رقم الهاتف مسجل بالفعل", false);
                return;
            }

            string sql = $@"
update employee set
    employee_name=N'{txtName.Text.Trim()}',
    phone_number='{txtPhone.Text.Trim()}',
    birth_date='{txtBirthDate.Text}',
    educational_qualification_id={ddlQualification.SelectedValue}
where id={id}";

            DbManager.ExecuteNonQuery(sql);
            Response.Redirect("Employee.aspx");
        }
        protected void btnDelete_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(Request.QueryString["id"]);
            DbManager.ExecuteNonQuery($"delete from employee where id={id}");
            Response.Redirect("Employee.aspx");
        }
        protected void btnNew_Click(object sender, EventArgs e)
        {
            ClearForm();
        }
        private void ShowMessage(string message, bool success)
        {
            lblResult.Text = message;
            lblResult.ForeColor = success ? System.Drawing.Color.Green : System.Drawing.Color.Red;
        }
        private void ClearForm()
        {
            txtName.Text = "";
            txtPhone.Text = "";
            txtBirthDate.Text = "";
            ddlQualification.SelectedIndex = 0;
            txtName.Focus();
        }
        protected void btnSaveQualification_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                KeepModalOpen("qualificationModal");
                return;
            }

            string name = txtNewQualification.Text.Trim();

            if (string.IsNullOrWhiteSpace(name))
            {
                lblQualificationResult.Text = "برجاء إدخال اسم المؤهل";
                lblQualificationResult.ForeColor = System.Drawing.Color.Red;
                KeepModalOpen("qualificationModal");
                return;
            }

            DataTable dt = DbManager.GetDataTable($"select * from educational_qualification where name=N'{name}'");

            if (dt.Rows.Count > 0)
            {
                lblQualificationResult.Text = "المؤهل موجود بالفعل";
                lblQualificationResult.ForeColor = System.Drawing.Color.Red;
                KeepModalOpen("qualificationModal");
                return;
            }

            DbManager.ExecuteNonQuery($@"
insert into educational_qualification (name, created_at, is_active)
values (N'{name}', GETDATE(), 1)");

            DataTable dtNew = DbManager.GetDataTable("select top 1 id from educational_qualification order by id desc");
            string newId = dtNew.Rows[0]["id"].ToString();

            ddlQualification.Items.Clear();
            ddlQualification.DataBind();
            ddlQualification.SelectedValue = newId;
            txtNewQualification.Text = "";
            lblQualificationResult.Text = "";

            // إغلاق الـ modal بشكل صح مع إزالة الـ backdrop
            CloseModal("qualificationModal");
        }
        protected void btnLeaves_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            int employeeId = Convert.ToInt32(btn.CommandArgument);

            hfEmployeeId.Value = employeeId.ToString();
            LoadEmployeeInfoForLeave(employeeId);
            LoadEmployeeLeaves(employeeId);

            KeepModalOpen("leaveModal");
        }
        private void LoadEmployeeLeaves(int employeeId)
        {
            string sql = $@"
select el.id, lt.name leave_type, el.start_date, el.days_count
from employee_leave el
inner join leave_type lt on el.leave_type_id=lt.id
where el.employee_id={employeeId}
order by el.id desc";

            gvLeaves.DataSource = DbManager.GetDataTable(sql);
            gvLeaves.DataBind();
        }
        protected void btnSaveLeave_Click(object sender, EventArgs e)
        {
            int employeeId = Convert.ToInt32(hfEmployeeId.Value);
            int leaveTypeId = Convert.ToInt32(ddlLeaveType.SelectedValue);
            DateTime startDate = Convert.ToDateTime(txtLeaveStart.Text);
            int daysCount = Convert.ToInt32(txtLeaveDays.Text);

            DataTable dtSettings = DbManager.GetDataTable("select top 1 * from leave_settings");
            int minDays = Convert.ToInt32(dtSettings.Rows[0]["min_days_per_leave"]);
            int maxDays = Convert.ToInt32(dtSettings.Rows[0]["max_days_per_leave"]);
            int maxYearDays = Convert.ToInt32(dtSettings.Rows[0]["max_days_per_year"]);

            if (daysCount < minDays)
            {
                ShowLeaveMessage($"الحد الأدنى للإجازة {minDays} يوم", false);
                KeepModalOpen("leaveModal");
                return;
            }
            if (daysCount > maxDays)
            {
                ShowLeaveMessage($"الحد الأقصى للإجازة {maxDays} يوم", false);
                KeepModalOpen("leaveModal");
                return;
            }

            DateTime endDate = startDate.AddDays(daysCount - 1);
            DataTable dtOverlap = DbManager.GetDataTable($@"
select * from employee_leave
where employee_id={employeeId}
and ('{startDate:yyyy-MM-dd}' <= DATEADD(day,days_count-1,start_date) and '{endDate:yyyy-MM-dd}' >= start_date)");

            if (dtOverlap.Rows.Count > 0)
            {
                ShowLeaveMessage("يوجد إجازة أخرى في نفس الفترة", false);
                KeepModalOpen("leaveModal");
                return;
            }

            DataTable dtYear = DbManager.GetDataTable($@"
select ISNULL(SUM(days_count),0) total_days
from employee_leave
where employee_id={employeeId}
and leave_type_id={leaveTypeId}
and YEAR(start_date)=YEAR('{startDate:yyyy-MM-dd}')");

            int totalDays = Convert.ToInt32(dtYear.Rows[0]["total_days"]);

            if ((totalDays + daysCount) > maxYearDays)
            {
                ShowLeaveMessage($"تجاوز الحد السنوي ({maxYearDays}) يوم", false);
                KeepModalOpen("leaveModal");
                return;
            }

            string sql = $@"
insert into employee_leave (employee_id, leave_type_id, start_date, days_count, created_at)
values ({employeeId}, {leaveTypeId}, '{startDate:yyyy-MM-dd}', {daysCount}, GETDATE())";

            DbManager.ExecuteNonQuery(sql);
            ShowLeaveMessage("تم إضافة الإجازة بنجاح", true);
            LoadEmployeeLeaves(employeeId);
            LoadData();

            txtLeaveStart.Text = "";
            txtLeaveDays.Text = "";
            KeepModalOpen("leaveModal");
        }
        protected void btnDeleteLeave_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            int leaveId = Convert.ToInt32(btn.CommandArgument);

            DbManager.ExecuteNonQuery($"delete from employee_leave where id={leaveId}");

            int employeeId = Convert.ToInt32(hfEmployeeId.Value);
            LoadEmployeeLeaves(employeeId);
            LoadData();
            KeepModalOpen("leaveModal");
        }
        private void LoadEmployeeInfoForLeave(int employeeId)
        {
            DataTable dt = DbManager.GetDataTable($@"
select e.id, e.employee_name, e.phone_number, q.name qualification_name
from employee e
inner join educational_qualification q on e.educational_qualification_id=q.id
where e.id={employeeId}");

            if (dt.Rows.Count > 0)
            {
                lblEmpId.Text = dt.Rows[0]["id"].ToString();
                lblEmpName.Text = dt.Rows[0]["employee_name"].ToString();
                lblEmpPhone.Text = dt.Rows[0]["phone_number"].ToString();
                lblEmpQualification.Text = dt.Rows[0]["qualification_name"].ToString();
            }
        }
        private void ShowLeaveMessage(string message, bool success)
        {
            lblLeaveResult.Text = message;
            lblLeaveResult.ForeColor = success ? System.Drawing.Color.Green : System.Drawing.Color.Red;
        }

       
        private void KeepModalOpen(string modalId)
        {
            string script = $@"
setTimeout(function () {{
    
    document.querySelectorAll('.modal-backdrop').forEach(function(el){{ el.remove(); }});
    document.body.classList.remove('modal-open');
    document.body.style.removeProperty('overflow');
    document.body.style.removeProperty('padding-right');

    var modalEl = document.getElementById('{modalId}');
    var modal = bootstrap.Modal.getOrCreateInstance(modalEl);
    modal.show();
}}, 100);";

            ScriptManager.RegisterStartupScript(this, GetType(), "modal_" + modalId, script, true);
        }

       
        private void CloseModal(string modalId)
        {
            string script = $@"
setTimeout(function () {{
    var modalEl = document.getElementById('{modalId}');
    var modal = bootstrap.Modal.getOrCreateInstance(modalEl);
    modal.hide();
    setTimeout(function() {{
        document.querySelectorAll('.modal-backdrop').forEach(function(el){{ el.remove(); }});
        document.body.classList.remove('modal-open');
        document.body.style.removeProperty('overflow');
        document.body.style.removeProperty('padding-right');
    }}, 300);
}}, 100);";

            ScriptManager.RegisterStartupScript(this, GetType(), "close_" + modalId, script, true);
        }
    }
}