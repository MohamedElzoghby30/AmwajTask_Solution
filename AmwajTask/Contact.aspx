<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="AmwajTask.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container mt-5">

        <div class="card shadow">

            <div class="card-header bg-primary text-white">
                <h3 class="mb-0">Contact Information</h3>
            </div>

            <div class="card-body">

                <h4 class="mb-3">Mohamed Abdel-Latif El-Zoghby</h4>

                <p class="fs-5">
                    <strong>Email:</strong><br />
                    <a href="mailto:malzghby91@gmail.com">
                        malzghby91@gmail.com
                    </a>
                </p>

                <p class="fs-5">
                    <strong>Phone:</strong><br />
                    <a href="tel:01021026007">
                        01021026007
                    </a>
                </p>

                <p class="fs-5">
                    <strong>LinkedIn:</strong><br />
                    <a href="https://www.linkedin.com/in/mohamed-el-zoghby-367860266/"
                       target="_blank">
                        Mohamed El-Zoghby
                    </a>
                </p>

                <hr />

                <h5>.NET Developer</h5>

                <p>
                    ASP.NET Core • Web Forms • MVC • Web API • SQL Server • Entity Framework
                </p>

            </div>

        </div>

    </div>

</asp:Content>