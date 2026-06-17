<%@ Page Title="أنواع الإجازات" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="LeaveType.aspx.cs"
    Inherits="AmwajTask.Employee.LeaveType" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">



<div class="container-fluid mt-3">

    <div class="card shadow-sm">

        <div class="card-header bg-primary text-white">
            <h4 class="mb-0">أنواع الإجازات</h4>
        </div>

        <div class="card-body">

            <div class="row align-items-end mb-3">

                <div class="col-md-5">

                    <label class="form-label">
                        اسم نوع الإجازة
                    </label>

                    <asp:TextBox ID="txtName"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                    <asp:RequiredFieldValidator
                        ID="rfvName"
                        runat="server"
                        ControlToValidate="txtName"
                        ErrorMessage="ادخل اسم نوع الإجازة"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="Save">
                    </asp:RequiredFieldValidator>

                </div>

                <div class="col-md-2"
                    id="divActive"
                    runat="server"
                    visible="false">

                    <label class="form-label d-block">
                        الحالة
                    </label>

                    <div class="form-check form-switch">

                        <asp:CheckBox ID="chkActive"
                            runat="server"
                            />

                        <label class="form-check-label">
                            مفعل
                        </label>

                    </div>

                </div>

                <div class="col-md-2">

                    <asp:Button ID="btnSave"
                        runat="server"
                        Text="حفظ"
                        CssClass="btn btn-success w-100"
                        ValidationGroup="Save"
                        OnClick="btnSave_Click" />

                </div>

                <div class="col-md-2">

                    <asp:Button ID="btnUpdate"
                        runat="server"
                        Text="تعديل"
                        Visible="false"
                        CssClass="btn btn-warning w-100"
                        ValidationGroup="Save"
                        OnClick="btnUpdate_Click" />

                </div>

                <div class="col-md-1">

                    <asp:Button ID="btnNew"
                        runat="server"
                        Text="جديد"
                        CssClass="btn btn-secondary w-100"
                        OnClick="btnNew_Click" />

                </div>

            </div>

            <asp:Label ID="lblResult"
                runat="server"
                Font-Bold="true">
            </asp:Label>

            <hr />

            <asp:GridView ID="gvLeaveTypes"
                runat="server"
                AutoGenerateColumns="False"
                CssClass="table table-bordered table-striped table-hover">

                <Columns>

                    <asp:BoundField
                        DataField="id"
                        HeaderText="الكود" />

                    <asp:BoundField
                        DataField="name"
                        HeaderText="نوع الإجازة" />

                    <asp:CheckBoxField
                        DataField="is_active"
                        HeaderText="مفعل" />

                    <asp:TemplateField HeaderText="تعديل">

                        <ItemTemplate>

                            <asp:HyperLink ID="lnkEdit"
                                runat="server"
                                CssClass="btn btn-warning btn-sm"
                                NavigateUrl='<%# "LeaveType.aspx?id=" + Eval("id") %>'>

                                تعديل

                            </asp:HyperLink>

                        </ItemTemplate>

                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>

    </div>

</div>

</asp:Content>