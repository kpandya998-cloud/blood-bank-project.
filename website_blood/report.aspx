<%@ Page Title="Reports Center - BloodConnect" Language="C#" MasterPageFile="~/blood.Master" AutoEventWireup="true" CodeBehind="report.aspx.cs" Inherits="website_blood.report" %>
<%@ Register Assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        :root {
            --bc-red: #D92D20;
            --bc-red-hover: #B52216;
            --bc-red-light: #FEE4E2;
            --bc-navy: #0F172A;
            --bc-text-body: #334155;
            --bc-gray: #64748B;
            --bc-bg: #F8FAFC;
            --bc-card-bg: #FFFFFF;
            --bc-border: #E2E8F0;
            --bc-green: #15803D;
            --bc-green-bg: #DCFCE7;
            --bc-blue: #1D4ED8;
            --bc-blue-bg: #DBEAFE;
            --bc-amber: #B45309;
            --bc-amber-bg: #FEF3C7;
            --shadow-sm: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
            --shadow-md: 0 4px 6px -1px rgba(0, 0, 0, 0.08);
            --radius-lg: 16px;
            --radius-md: 10px;
            --transition: all 0.2s ease-in-out;
        }

        body {
            background-color: var(--bc-bg);
            font-family: 'Plus Jakarta Sans', 'Inter', sans-serif;
            color: var(--bc-text-body);
        }

        .rep-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 24px;
        }

        .rep-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            margin-bottom: 32px;
            flex-wrap: wrap;
            gap: 16px;
        }

        .rep-pill {
            display: inline-block;
            background: var(--bc-red-light);
            color: var(--bc-red);
            font-size: 12px;
            font-weight: 700;
            padding: 5px 14px;
            border-radius: 999px;
            margin-bottom: 10px;
            text-transform: uppercase;
            letter-spacing: 0.04em;
        }

        .rep-title {
            font-size: 30px;
            font-weight: 800;
            color: var(--bc-navy);
            margin: 0;
            letter-spacing: -0.5px;
        }

        .rep-subtitle {
            color: var(--bc-gray);
            font-size: 15px;
            margin-top: 6px;
        }

        .rep-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 22px;
            margin-bottom: 36px;
        }

        .rep-card {
            background: var(--bc-card-bg);
            border: 1px solid var(--bc-border);
            border-radius: var(--radius-lg);
            padding: 24px;
            box-shadow: var(--shadow-sm);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            transition: var(--transition);
        }

        .rep-card:hover {
            transform: translateY(-4px);
            box-shadow: var(--shadow-md);
            border-color: #CBD5E1;
        }

        .rep-card-top {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 14px;
        }

        .rep-icon {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            font-weight: 800;
        }

        .icon-red { background: var(--bc-red-light); color: var(--bc-red); }
        .icon-green { background: var(--bc-green-bg); color: var(--bc-green); }
        .icon-blue { background: var(--bc-blue-bg); color: var(--bc-blue); }
        .icon-amber { background: var(--bc-amber-bg); color: var(--bc-amber); }
        .icon-navy { background: #E2E8F0; color: var(--bc-navy); }

        .rep-table-tag {
            font-size: 11.5px;
            font-weight: 700;
            color: var(--bc-gray);
            background: #F1F5F9;
            padding: 4px 10px;
            border-radius: 6px;
            font-family: monospace;
        }

        .rep-card h3 {
            font-size: 18px;
            font-weight: 700;
            color: var(--bc-navy);
            margin: 0 0 8px 0;
        }

        .rep-card p {
            font-size: 13.5px;
            color: var(--bc-gray);
            line-height: 1.5;
            margin: 0 0 20px 0;
        }

        .rep-btn {
            width: 100%;
            background: var(--bc-red);
            color: #fff;
            border: none;
            border-radius: var(--radius-md);
            padding: 11px 18px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            transition: var(--transition);
            text-align: center;
        }

        .rep-btn:hover {
            background: var(--bc-red-hover);
            box-shadow: 0 4px 12px rgba(217, 45, 32, 0.25);
        }

        .rep-btn-back {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 9px 16px;
            border-radius: var(--radius-md);
            border: 1.5px solid var(--bc-border);
            background: #fff;
            color: var(--bc-navy);
            font-size: 13.5px;
            font-weight: 700;
            text-decoration: none;
            transition: var(--transition);
        }

        .rep-btn-back:hover {
            background: #F1F5F9;
            color: var(--bc-navy);
        }

        .viewer-box {
            background: #fff;
            border: 1px solid var(--bc-border);
            border-radius: var(--radius-lg);
            padding: 20px;
            box-shadow: var(--shadow-sm);
            overflow-x: auto;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="rep-container">
        <!-- HEADER -->
        <div class="rep-header">
            <div>
                <span class="rep-pill">Crystal Reports Analytics</span>
                <h1 class="rep-title">BloodConnect Reports Center</h1>
                <div class="rep-subtitle">Generate and export official PDF reports across donors, hospitals, blood requests, and users.</div>
            </div>
            <a href="adminpanel.aspx" class="rep-btn-back">← Back to Admin Panel</a>
        </div>

        <!-- 5 REPORT CARDS GRID -->
        <div class="rep-grid">
            
            <!-- REPORT 1: BLOOD REQUESTS -->
            <div class="rep-card">
                <div>
                    <div class="rep-card-top">
                        <div class="rep-icon icon-red">🩸</div>
                        <span class="rep-table-tag">tbl_BloodRequests</span>
                    </div>
                    <h3>1. Emergency Blood Requests</h3>
                    <p>Complete log of patient blood requests, required units, hospital details, city, and emergency priority levels.</p>
                </div>
                <asp:Button ID="Button1" runat="server" Text="Generate Requests PDF" CssClass="rep-btn" OnClick="Button1_Click" />
            </div>

            <!-- REPORT 2: REGISTERED DONORS -->
            <div class="rep-card">
                <div>
                    <div class="rep-card-top">
                        <div class="rep-icon icon-green">👤</div>
                        <span class="rep-table-tag">tbl_Donors</span>
                    </div>
                    <h3>2. Registered Blood Donors</h3>
                    <p>Directory of all voluntary donors including blood group, age, gender, city, contact info, and health status.</p>
                </div>
                <asp:Button ID="Button2" runat="server" Text="Generate Donors PDF" CssClass="rep-btn" OnClick="Button2_Click" />
            </div>

            <!-- REPORT 3: HOSPITALS & INVENTORY -->
            <div class="rep-card">
                <div>
                    <div class="rep-card-top">
                        <div class="rep-icon icon-blue">🏥</div>
                        <span class="rep-table-tag">tbl_Hospitals</span>
                    </div>
                    <h3>3. Hospitals &amp; Blood Stock</h3>
                    <p>Verified network hospitals, available blood groups, total stock units, badge status, and branch addresses.</p>
                </div>
                <asp:Button ID="Button3" runat="server" Text="Generate Hospitals PDF" CssClass="rep-btn" OnClick="Button3_Click" />
            </div>

            <!-- REPORT 4: REGISTERED USERS -->
            <div class="rep-card">
                <div>
                    <div class="rep-card-top">
                        <div class="rep-icon icon-amber">📋</div>
                        <span class="rep-table-tag">tbl_Register</span>
                    </div>
                    <h3>4. Registered Portal Users</h3>
                    <p>Account audit report of all users registered on the BloodConnect platform with contact emails and details.</p>
                </div>
                <asp:Button ID="Button4" runat="server" Text="Generate Users PDF" CssClass="rep-btn" OnClick="Button4_Click" />
            </div>

            <!-- REPORT 5: CONTACT INQUIRIES -->
            <div class="rep-card">
                <div>
                    <div class="rep-card-top">
                        <div class="rep-icon icon-navy">✉️</div>
                        <span class="rep-table-tag">tbl_Contact</span>
                    </div>
                    <h3>5. Contact &amp; Support Messages</h3>
                    <p>Summary of all user inquiries, feedback, and emergency help messages submitted through the contact page.</p>
                </div>
                <asp:Button ID="Button5" runat="server" Text="Generate Inquiries PDF" CssClass="rep-btn" OnClick="Button5_Click" />
            </div>

        </div>

        <!-- CRYSTAL REPORT VIEWER -->
        <div class="viewer-box">
            <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" ToolPanelView="None" Width="100%" />
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder3" runat="server">
</asp:Content>