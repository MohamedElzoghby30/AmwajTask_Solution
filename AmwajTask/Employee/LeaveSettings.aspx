<%@ Page Title="إعدادات الإجازات" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="LeaveSettings.aspx.cs"
    Inherits="AmwajTask.Employee.LeaveSettings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<div class="container-fluid mt-3">

    <div class="card shadow-sm">

        <div class="card-header bg-primary text-white">
            <h4 class="mb-0">إعدادات الإجازات</h4>
        </div>

        <div class="card-body">

            <div class="row g-3">

               <div class="col-md-4">

    <label class="form-label">
        أقل عدد أيام للإجازة
    </label>

    <asp:TextBox ID="txtMinDays"
        runat="server"
        TextMode="Number"
        CssClass="form-control">
    </asp:TextBox>

    <asp:RequiredFieldValidator
        ID="rfvMinDays"
        runat="server"
        ControlToValidate="txtMinDays"
        ErrorMessage="ادخل أقل عدد أيام"
        ForeColor="Red"
        Display="Dynamic"
        ValidationGroup="Save">
    </asp:RequiredFieldValidator>

</div>

               <div class="col-md-4">

    <label class="form-label">
        أقصى عدد أيام للإجازة
    </label>

    <asp:TextBox ID="txtMaxDays"
        runat="server"
        TextMode="Number"
        CssClass="form-control">
    </asp:TextBox>

    <asp:RequiredFieldValidator
        ID="rfvMaxDays"
        runat="server"
        ControlToValidate="txtMaxDays"
        ErrorMessage="ادخل أقصى عدد أيام"
        ForeColor="Red"
        Display="Dynamic"
        ValidationGroup="Save">
    </asp:RequiredFieldValidator>

</div>

                <div class="col-md-4">

    <label class="form-label">
        أقصى عدد أيام سنوياً
    </label>

    <asp:TextBox ID="txtMaxYearDays"
        runat="server"
        TextMode="Number"
        CssClass="form-control">
    </asp:TextBox>

    <asp:RequiredFieldValidator
        ID="rfvMaxYearDays"
        runat="server"
        ControlToValidate="txtMaxYearDays"
        ErrorMessage="ادخل أقصى عدد أيام سنوياً"
        ForeColor="Red"
        Display="Dynamic"
        ValidationGroup="Save">
    </asp:RequiredFieldValidator>

</div>

            </div>

            <div class="row mt-4">

                <div class="col-md-2">

                   <asp:Button ID="btnSave"
    runat="server"
    Text="حفظ"
    CssClass="btn btn-success w-100"
    ValidationGroup="Save"
    OnClick="btnSave_Click" />

                </div>

            </div>

            <div class="row mt-3">

                <div class="col-md-12">

                    <asp:Label ID="lblResult"
                        runat="server"
                        Font-Bold="true">
                    </asp:Label>

                </div>

            </div>

        </div>

    </div>

</div>

</asp:Content>