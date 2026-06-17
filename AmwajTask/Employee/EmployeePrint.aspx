<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="EmployeePrint.aspx.cs"
    Inherits="AmwajTask.Employee.EmployeePrint" %>
<!DOCTYPE html>
<html dir="rtl">
<head runat="server">
<meta charset="utf-8" />
<title>طباعة موظف</title>
<style>
* { box-sizing: border-box; margin: 0; padding: 0; }
body {
    font-family: Tahoma, sans-serif;
    direction: rtl;
    background: #fff;
    color: #1a1a1a;
}
.pw {
    max-width: 720px;
    margin: 30px auto;
    padding: 2rem 1.5rem;
}
.pw h2 {
    font-size: 17px;
    font-weight: 600;
    margin-bottom: 1.25rem;
    padding-bottom: 10px;
    border-bottom: 1px solid #e2e8f0;
}
.info-rows {
    display: grid;
    grid-template-columns: 1fr 1fr;
    border: 1px solid #e2e8f0;
    border-radius: 6px;
    overflow: hidden;
    margin-bottom: 1.5rem;
}
.info-row {
    display: flex;
    align-items: center;
    padding: 10px 14px;
    border-bottom: 1px solid #e2e8f0;
    gap: 8px;
}
.info-row:nth-child(odd)  { border-left: 1px solid #e2e8f0; }
.info-row:nth-last-child(-n+2) { border-bottom: none; }
.info-lbl { font-size: 12px; color: #64748b; min-width: 90px; }
.info-val { font-size: 13px; font-weight: 600; color: #1a1a1a; }
.sec {
    font-size: 13px;
    font-weight: 600;
    color: #64748b;
    margin-bottom: 10px;
}
.lt {
    width: 100%;
    border-collapse: collapse;
    font-size: 13px;
}
.lt th {
    font-size: 12px;
    font-weight: 600;
    color: #64748b;
    text-align: center;
    padding: 8px 12px;
    border-bottom: 1px solid #e2e8f0;
}
.lt td {
    text-align: center;
    padding: 8px 12px;
    border-bottom: 1px solid #f1f5f9;
    color: #1a1a1a;
}
.lt tr:last-child td { border-bottom: none; }
.total {
    text-align: left;
    font-size: 12px;
    color: #64748b;
    margin-top: 10px;
}
.total b { color: #1a1a1a; }
.pf {
    margin-top: 1.5rem;
    padding-top: 12px;
    border-top: 1px solid #e2e8f0;
    display: flex;
    justify-content: space-between;
    align-items: center;
}
.pf span { font-size: 11px; color: #94a3b8; }
.pbtn {
    background: #fff;
    border: 1px solid #cbd5e1;
    border-radius: 6px;
    padding: 7px 20px;
    font-size: 13px;
    font-family: inherit;
    cursor: pointer;
    color: #1a1a1a;
}
.pbtn:hover { background: #f8fafc; }

@media print {
    .pf .pbtn { display: none; }
    .pw { margin: 0; }
}
</style>
</head>
<body>
<form runat="server">
<div class="pw">

    <h2>بيانات الموظف</h2>

    <div class="info-rows">
        <div class="info-row">
            <span class="info-lbl">الكود</span>
            <span class="info-val"><asp:Label ID="lblId" runat="server" /></span>
        </div>
        <div class="info-row">
            <span class="info-lbl">الاسم</span>
            <span class="info-val"><asp:Label ID="lblName" runat="server" /></span>
        </div>
        <div class="info-row">
            <span class="info-lbl">رقم الهاتف</span>
            <span class="info-val"><asp:Label ID="lblPhone" runat="server" /></span>
        </div>
        <div class="info-row">
            <span class="info-lbl">المؤهل الدراسي</span>
            <span class="info-val"><asp:Label ID="lblQualification" runat="server" /></span>
        </div>
        <div class="info-row">
            <span class="info-lbl">تاريخ الميلاد</span>
            <span class="info-val"><asp:Label ID="lblBirthDate" runat="server" /></span>
        </div>
    </div>

    <p class="sec">سجل الإجازات</p>

    <asp:GridView ID="gvLeaves"
        runat="server"
        AutoGenerateColumns="false"
        CssClass="lt"
        GridLines="None">
        <Columns>
            <asp:BoundField DataField="leave_type"  HeaderText="نوع الإجازة" />
            <asp:BoundField DataField="start_date"  HeaderText="تاريخ البداية" DataFormatString="{0:yyyy-MM-dd}" />
            <asp:BoundField DataField="days_count"  HeaderText="عدد الأيام" />
        </Columns>
    </asp:GridView>

   

   <button type="button"
    onclick="window.print();"
    class="no-print">

    طباعة

</button>

</div>
</form>
</body>
</html>
