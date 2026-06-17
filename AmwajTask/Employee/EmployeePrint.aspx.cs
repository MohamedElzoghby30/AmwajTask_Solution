using System;
using System.Data;

namespace AmwajTask.Employee
{
    public partial class EmployeePrint : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int id =
                    Convert.ToInt32(Request.QueryString["id"]);

                LoadEmployee(id);
                LoadLeaves(id);
            }
        }

        private void LoadEmployee(int id)
        {
            DataTable dt =
                DbManager.GetDataTable($@"

select
    e.id,
    e.employee_name,
    e.phone_number,
    e.birth_date,
    q.name qualification_name
from employee e
inner join educational_qualification q
    on e.educational_qualification_id=q.id
where e.id={id}");

            if (dt.Rows.Count > 0)
            {
                lblId.Text =
                    dt.Rows[0]["id"].ToString();

                lblName.Text =
                    dt.Rows[0]["employee_name"].ToString();

                lblPhone.Text =
                    dt.Rows[0]["phone_number"].ToString();

                lblQualification.Text =
                    dt.Rows[0]["qualification_name"].ToString();

                lblBirthDate.Text =
                    Convert.ToDateTime(
                        dt.Rows[0]["birth_date"])
                    .ToString("yyyy-MM-dd");
            }
        }

        private void LoadLeaves(int employeeId)
        {
            gvLeaves.DataSource =
                DbManager.GetDataTable($@"

select
    lt.name leave_type,
    el.start_date,
    el.days_count
from employee_leave el
inner join leave_type lt
    on el.leave_type_id=lt.id
where el.employee_id={employeeId}
order by el.start_date");

            gvLeaves.DataBind();
          
        }
    }
}