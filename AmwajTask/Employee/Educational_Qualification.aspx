<%@ Page Title="المؤهلات الدراسية" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Educational_Qualification.aspx.cs" Inherits="AmwajTask.Employee.Educational_Qualification" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
    <div class="container-fluid mt-3">

        <div class="card shadow-sm">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0">المؤهلات الدراسية</h4>
            </div>

            <div class="card-body">

              <div class="row align-items-end mb-3">

    <div class="col-md-3">
        <label class="form-label">اسم المؤهل الدراسي</label>

        <asp:TextBox ID="txtName" runat="server"
            CssClass="form-control"></asp:TextBox>

        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="برجاء إدخال اسم المؤهل" ForeColor="Red"  Display="Dynamic" ValidationGroup="Save"></asp:RequiredFieldValidator>
    </div>

    <div class="col-md-2" id="divActive" runat="server" visible="false">

        <label class="form-label d-block">الحالة</label>

        <div class="form-check form-switch">
          <asp:CheckBox ID="chkActive"  runat="server"  />
            <label class="form-check-label" for="chkActive">
                مفعل
            </label>
        </div>

    </div>

    <div class="col-md-2">
        <asp:Button ID="btnSave" runat="server" Text="حفظ" CssClass="btn btn-success w-100" ValidationGroup="Save" OnClick="btnSave_Click" />
    </div>

    <div class="col-md-2">
        <asp:Button ID="btnNew" runat="server"  Text="جديد" CssClass="btn btn-secondary w-100"  OnClick="btnNew_Click" />
    </div>
<div class="col-md-2">
    <asp:Button ID="btnUpdate" runat="server" Text="تعديل" CssClass="btn btn-warning w-100" Visible="false"  ValidationGroup="Save"  OnClick="btnUpdate_Click" />
</div>
<asp:Label ID="lblResult"  runat="server" CssClass="fw-bold"></asp:Label>
</div>

                <hr />

                <asp:GridView ID="gvQualifications"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-bordered table-striped table-hover"
                    DataKeyNames="id">

                    <Columns>

                        <asp:BoundField DataField="id"
                            HeaderText="الكود" />

                        <asp:BoundField DataField="name"
                            HeaderText="اسم المؤهل" />

                        <asp:CheckBoxField DataField="is_active"
                            HeaderText="مفعل" />

                        <asp:BoundField DataField="created_at"
                            HeaderText="تاريخ الإضافة"
                            DataFormatString="{0:yyyy-MM-dd}" />

                       <asp:TemplateField HeaderText="تعديل">
    <ItemTemplate>
        <asp:HyperLink ID="lnkEdit"
            runat="server"
            CssClass="btn btn-warning btn-sm"
            NavigateUrl='<%# "Educational_Qualification.aspx?id=" + Eval("id") %>'>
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