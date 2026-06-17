<%@ Page Title="الموظفين" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Employee.aspx.cs" Inherits="AmwajTask.Employee.Employee" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container-fluid mt-3">

        <div class="card shadow-sm">

            <div class="card-header bg-primary text-white">
                <h4 class="mb-0">الموظفين</h4>
            </div>

            <asp:UpdatePanel ID="upEmployees" runat="server" UpdateMode="Conditional">
            <ContentTemplate>

            <div class="card-body">

                <div class="row g-3">

                    <div class="col-md-3">
                        <label class="form-label">اسم الموظف</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvName" runat="server"
                            ControlToValidate="txtName" ErrorMessage="ادخل اسم الموظف"
                            ForeColor="Red" ValidationGroup="Save">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label">رقم الهاتف</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server"
                            ControlToValidate="txtPhone" ErrorMessage="ادخل رقم الهاتف"
                            ForeColor="Red" ValidationGroup="Save">
                        </asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revPhone" runat="server"
                            ControlToValidate="txtPhone"
                            ValidationExpression="^01[0-2,5]{1}[0-9]{8}$"
                            ErrorMessage="رقم الهاتف غير صحيح"
                            ForeColor="Red" ValidationGroup="Save">
                        </asp:RegularExpressionValidator>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label">تاريخ الميلاد</label>
                        <asp:TextBox ID="txtBirthDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvBirthDate" runat="server"
                            ControlToValidate="txtBirthDate" ErrorMessage="اختر تاريخ الميلاد"
                            ForeColor="Red" ValidationGroup="Save">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label">المؤهل الدراسي</label>
                        <div class="d-flex">
                            <asp:DropDownList ID="ddlQualification" runat="server"
                                CssClass="form-control"
                                DataSourceID="dsQualification"
                                DataTextField="name"
                                DataValueField="id"
                                Style="flex:1;">
                            </asp:DropDownList>
                            <button type="button" class="btn btn-success ms-2"
                                data-bs-toggle="modal" data-bs-target="#qualificationModal">+</button>
                        </div>
                        <asp:RequiredFieldValidator ID="rfv_Qualification" runat="server"
                            ControlToValidate="ddlQualification" InitialValue="0"
                            ErrorMessage="اختر المؤهل الدراسي"
                            ForeColor="Red" ValidationGroup="Save">
                        </asp:RequiredFieldValidator>
                        <asp:SqlDataSource ID="dsQualification" runat="server"
                            ConnectionString="<%$ ConnectionStrings:MyConnection %>"
                            SelectCommand="SELECT 0 AS id, N'-- اختر المؤهل الدراسي --' AS name
                                           UNION ALL
                                           SELECT id, name FROM educational_qualification
                                           WHERE is_active = 1 ORDER BY id">
                        </asp:SqlDataSource>
                    </div>

                </div>

                <div class="row mt-4">
                    <div class="col-md-2">
                        <asp:Button ID="btnSave" runat="server" Text="حفظ"
                            CssClass="btn btn-success w-100" ValidationGroup="Save"
                            OnClick="btnSave_Click" />
                    </div>
                    <div class="col-md-2">
                        <asp:Button ID="btnUpdate" runat="server" Text="تعديل"
                            CssClass="btn btn-warning w-100" Visible="false"
                            ValidationGroup="Save" OnClick="btnUpdate_Click" />
                    </div>
                    <div class="col-md-2">
                        <asp:Button ID="btnDelete" runat="server" Text="حذف"
                            CssClass="btn btn-danger w-100" Visible="false"
                            OnClick="btnDelete_Click"
                            OnClientClick="return confirm('هل تريد حذف الموظف ؟');" />
                    </div>
                    <div class="col-md-2">
                        <asp:Button ID="btnNew" runat="server" Text="جديد"
                            CssClass="btn btn-secondary w-100" OnClick="btnNew_Click" />
                    </div>
                </div>

                <div class="row mt-3">
                    <div class="col-md-12">
                        <asp:Label ID="lblResult" runat="server" Font-Bold="true"></asp:Label>
                    </div>
                </div>

                <hr />
                <asp:TextBox ID="txtSearch"
    runat="server"
    CssClass="form-control"
    placeholder="بحث بالكود أو الاسم أو الهاتف"
    AutoPostBack="true"
    OnTextChanged="txtSearch_TextChanged">
</asp:TextBox>
                <asp:GridView ID="gvEmployees" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-bordered table-striped table-hover">
                    <Columns>
                        <asp:BoundField DataField="id" HeaderText="الكود" />
                        <asp:BoundField DataField="employee_name" HeaderText="اسم الموظف" />
                        <asp:BoundField DataField="phone_number" HeaderText="رقم الهاتف" />
                        <asp:BoundField DataField="birth_date" HeaderText="تاريخ الميلاد" DataFormatString="{0:yyyy-MM-dd}" />
                        <asp:BoundField DataField="qualification_name" HeaderText="المؤهل الدراسي" />
                        <asp:BoundField DataField="total_leave_days" HeaderText="إجمالي الإجازات" />
                        <asp:TemplateField HeaderText="الإجازات">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnLeaves" runat="server"
                                    CssClass="btn btn-info btn-sm"
                                    CommandArgument='<%# Eval("id") %>'
                                    OnClick="btnLeaves_Click">
                                    عرض الإجازات
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="تعديل">
                            <ItemTemplate>
                                <asp:HyperLink ID="lnkEdit" runat="server"
                                    CssClass="btn btn-warning btn-sm"
                                    NavigateUrl='<%# "Employee.aspx?id=" + Eval("id") %>'>
                                    تعديل
                                </asp:HyperLink>
                            </ItemTemplate>
                        </asp:TemplateField>
                   <asp:TemplateField HeaderText="طباعة">
    <ItemTemplate>

        <a href='javascript:void(0);'
           class="btn btn-dark btn-sm"
           onclick='window.open("EmployeePrint.aspx?id=<%# Eval("id") %>",
                                "printWindow",
                                "width=650,height=450,scrollbars=yes,resizable=yes");'>

            طباعة

        </a>

    </ItemTemplate>
</asp:TemplateField>
                    </Columns>
                </asp:GridView>

                <div class="mt-3 text-center">
                    <asp:Button ID="btnPrev" runat="server" Text="السابق"
                        CssClass="btn btn-secondary" OnClick="btnPrev_Click" />
                    <asp:Label ID="lblPage" runat="server" CssClass="mx-3 fw-bold"></asp:Label>
                    <asp:Button ID="btnNext" runat="server" Text="التالي"
                        CssClass="btn btn-secondary" OnClick="btnNext_Click" />
                </div>

            </div>

        
            <div class="modal fade" id="qualificationModal" tabindex="-1">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title">إضافة مؤهل دراسي</h5>
                        </div>
                        <div class="modal-body">
                            <asp:TextBox ID="txtNewQualification" runat="server"
                                CssClass="form-control" placeholder="اسم المؤهل">
                            </asp:TextBox>
                            <asp:RequiredFieldValidator ID="fv_Qualification_Save" runat="server"
                                ControlToValidate="txtNewQualification"
                                ErrorMessage="ادخل اسم المؤهل"
                                ForeColor="Red" ValidationGroup="SaveQualification" />
                            <br />
                            <asp:Label ID="lblQualificationResult" runat="server"></asp:Label>
                        </div>
                        <div class="modal-footer">
                            <asp:Button ID="btnSaveQualification" runat="server" Text="حفظ"
                                CssClass="btn btn-success" ValidationGroup="SaveQualification"
                                OnClick="btnSaveQualification_Click" />
                        </div>
                    </div>
                </div>
            </div>

          
            <div class="modal fade" id="leaveModal" tabindex="-1">
                <div class="modal-dialog modal-xl">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title">إجازات الموظف</h5>
                        </div>
                        <div class="modal-body">

                            <asp:HiddenField ID="hfEmployeeId" runat="server" />

                            <div class="alert alert-info">
                                <div class="row">
                                    <div class="col-md-3">
                                        <b>الكود:</b>
                                        <asp:Label ID="lblEmpId" runat="server" />
                                    </div>
                                    <div class="col-md-3">
                                        <b>الاسم:</b>
                                        <asp:Label ID="lblEmpName" runat="server" />
                                    </div>
                                    <div class="col-md-3">
                                        <b>رقم الهاتف:</b>
                                        <asp:Label ID="lblEmpPhone" runat="server" />
                                    </div>
                                    <div class="col-md-3">
                                        <b>المؤهل:</b>
                                        <asp:Label ID="lblEmpQualification" runat="server" />
                                    </div>
                                </div>
                            </div>

                            <hr />

                            <div class="row">
                                <div class="col-md-4">
                                    <label>نوع الإجازة</label>
                                    <asp:DropDownList ID="ddlLeaveType" runat="server"
                                        CssClass="form-control"
                                        DataSourceID="dsLeaveType"
                                        DataTextField="name"
                                        DataValueField="id">
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvLeaveType" runat="server"
                                        ControlToValidate="ddlLeaveType" InitialValue="0"
                                        ErrorMessage="اختر نوع الإجازة"
                                        ForeColor="Red" ValidationGroup="SaveLeave">
                                    </asp:RequiredFieldValidator>
                                    <asp:SqlDataSource ID="dsLeaveType" runat="server"
                                        ConnectionString="<%$ ConnectionStrings:MyConnection %>"
                                        SelectCommand="SELECT 0 AS id, N'-- اختر نوع الإجازة --' AS name
                                                       UNION ALL
                                                       SELECT id, name FROM leave_type
                                                       WHERE is_active=1 ORDER BY id">
                                    </asp:SqlDataSource>
                                </div>
                                <div class="col-md-4">
                                    <label>تاريخ البداية</label>
                                    <asp:TextBox ID="txtLeaveStart" runat="server"
                                        TextMode="Date" CssClass="form-control">
                                    </asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvLeaveStart" runat="server"
                                        ControlToValidate="txtLeaveStart"
                                        ErrorMessage="اختر تاريخ البداية"
                                        ForeColor="Red" ValidationGroup="SaveLeave">
                                    </asp:RequiredFieldValidator>
                                </div>
                                <div class="col-md-4">
                                    <label>عدد الأيام</label>
                                    <asp:TextBox ID="txtLeaveDays" runat="server"
                                        TextMode="Number" CssClass="form-control">
                                    </asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvLeaveDays" runat="server"
                                        ControlToValidate="txtLeaveDays"
                                        ErrorMessage="ادخل عدد الأيام"
                                        ForeColor="Red" ValidationGroup="SaveLeave">
                                    </asp:RequiredFieldValidator>
                                    <asp:RangeValidator ID="rvLeaveDays" runat="server"
                                        ControlToValidate="txtLeaveDays"
                                        MinimumValue="1" MaximumValue="999" Type="Integer"
                                        ErrorMessage="عدد الأيام يجب أن يكون أكبر من صفر"
                                        ForeColor="Red" ValidationGroup="SaveLeave">
                                    </asp:RangeValidator>
                                </div>
                            </div>

                            <asp:Label ID="lblLeaveResult" runat="server" Font-Bold="true"></asp:Label>
                            <br /><br />

                            <asp:Button ID="btnSaveLeave" runat="server" Text="إضافة إجازة"
                                CssClass="btn btn-success" ValidationGroup="SaveLeave"
                                OnClick="btnSaveLeave_Click" />

                            <hr />

                            <asp:GridView ID="gvLeaves" runat="server"
                                AutoGenerateColumns="False"
                                CssClass="table table-bordered">
                                <Columns>
                                    <asp:BoundField DataField="leave_type" HeaderText="نوع الإجازة" />
                                    <asp:BoundField DataField="start_date" HeaderText="بداية الإجازة" DataFormatString="{0:yyyy-MM-dd}" />
                                    <asp:BoundField DataField="days_count" HeaderText="عدد الأيام" />
                                    <asp:TemplateField HeaderText="حذف">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="btnDeleteLeave" runat="server"
                                                CssClass="btn btn-danger btn-sm"
                                                CommandArgument='<%# Eval("id") %>'
                                                OnClick="btnDeleteLeave_Click">
                                                حذف
                                            </asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>

                        </div>
                    </div>
                </div>
            </div>

            </ContentTemplate>
            </asp:UpdatePanel>

        </div>
    </div>

</asp:Content>
