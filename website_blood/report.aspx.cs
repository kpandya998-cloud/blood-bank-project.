using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;
using CrystalDecisions.Web;
// using CrystalDecisions.Web.Design;

namespace website_blood
{
    public partial class report : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
        DataSet ds;

        private CrystalDecisions.CrystalReports.Engine.ReportDocument cr = new ReportDocument();
        static string Crypath = "";

        string s = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        void getcon()
        {
            con = new SqlConnection(s);
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        // 1. Blood Requests Report (tbl_BloodRequests)
        protected void Button1_Click(object sender, EventArgs e)
        {
            getcon();
            da = new SqlDataAdapter("select * from tbl_BloodRequests", con);
            ds = new DataSet();
            da.Fill(ds);
            con.Close();

            string xmlPath = Server.MapPath("~/BloodRequestsData.xml");
            ds.WriteXmlSchema(xmlPath);

            Crypath = Server.MapPath("~/BloodRequestsReport.rpt");
            cr.Load(Crypath);
            cr.SetDataSource(ds.Tables[0]);
            cr.Refresh();
            CrystalReportViewer1.ReportSource = cr;
            cr.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, true, "Blood_Requests_Report");
        }

        // 2. Registered Donors Report (tbl_Donors)
        protected void Button2_Click(object sender, EventArgs e)
        {
            getcon();
            da = new SqlDataAdapter("select * from tbl_Donors", con);
            ds = new DataSet();
            da.Fill(ds);
            con.Close();

            string xmlPath = Server.MapPath("~/DonorsData.xml");
            ds.WriteXmlSchema(xmlPath);

            Crypath = Server.MapPath("~/DonorsReport.rpt");
            cr.Load(Crypath);
            cr.SetDataSource(ds.Tables[0]);
            cr.Refresh();
            CrystalReportViewer1.ReportSource = cr;
            cr.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, true, "Registered_Donors_Report");
        }

        // 3. Hospitals & Inventory Report (tbl_Hospitals)
        protected void Button3_Click(object sender, EventArgs e)
        {
            getcon();
            da = new SqlDataAdapter("select * from tbl_Hospitals", con);
            ds = new DataSet();
            da.Fill(ds);
            con.Close();

            string xmlPath = Server.MapPath("~/HospitalsData.xml");
            ds.WriteXmlSchema(xmlPath);

            Crypath = Server.MapPath("~/HospitalsReport.rpt");
            cr.Load(Crypath);
            cr.SetDataSource(ds.Tables[0]);
            cr.Refresh();
            CrystalReportViewer1.ReportSource = cr;
            cr.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, true, "Hospitals_Inventory_Report");
        }

        // 4. Registered Users Report (tbl_Register)
        protected void Button4_Click(object sender, EventArgs e)
        {
            getcon();
            da = new SqlDataAdapter("select * from tbl_Register", con);
            ds = new DataSet();
            da.Fill(ds);
            con.Close();

            string xmlPath = Server.MapPath("~/UsersData.xml");
            ds.WriteXmlSchema(xmlPath);

            Crypath = Server.MapPath("~/UsersReport.rpt");
            cr.Load(Crypath);
            cr.SetDataSource(ds.Tables[0]);
            cr.Refresh();
            CrystalReportViewer1.ReportSource = cr;
            cr.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, true, "Registered_Users_Report");
        }

        // 5. Contact Inquiries Report (tbl_Contact)
        protected void Button5_Click(object sender, EventArgs e)
        {
            getcon();
            da = new SqlDataAdapter("select * from tbl_Contact", con);
            ds = new DataSet();
            da.Fill(ds);
            con.Close();

            string xmlPath = Server.MapPath("~/ContactData.xml");
            ds.WriteXmlSchema(xmlPath);

            Crypath = Server.MapPath("~/ContactReport.rpt");
            cr.Load(Crypath);
            cr.SetDataSource(ds.Tables[0]);
            cr.Refresh();
            CrystalReportViewer1.ReportSource = cr;
            cr.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, true, "Contact_Inquiries_Report");
        }
    }
}