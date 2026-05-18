using System;
using System.Data;
using System.Configuration;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;

public partial class Login : System.Web.UI.Page 
{


    protected void Page_Load(object sender, EventArgs e)
    {
    }

    private void LoginUser()
    {
        string passWord = Login1.Password;
        string userName = Login1.UserName;

        SqlDataVerifyUser.SelectParameters.Clear();
        SqlDataVerifyUser.SelectParameters.Add("password", passWord);
        SqlDataVerifyUser.SelectParameters.Add("username", userName);

        //AccessDataSource1.SelectParameters.Clear();
        //AccessDataSource1.SelectParameters.Add("password", passWord);
        //AccessDataSource1.SelectParameters.Add("username", userName);

        try
        {
            System.Data.DataView myDataView = (System.Data.DataView)SqlDataVerifyUser.Select(DataSourceSelectArguments.Empty);

            if (myDataView.Table.Rows.Count == 1)
            {
                //Session.Add("UserID", myDataView.Table.Rows[0].ItemArray[0]);
                Session["UserID"] = Convert.ToInt32(myDataView.Table.Rows[0].ItemArray[0]);
                //Server.Transfer("Database.aspx", true);
                //Response.Redirect("Database.aspx");
                lblError.Text = "";
                FormsAuthentication.RedirectFromLoginPage(userName, false);

            }
            else
            {
                lblError.Text = "User not found";
            }
        }
        catch(System.Exception exc)
        {
            lblError.Text = exc.Message;
        }
    }
    protected void btnLogIn_Click(object sender, EventArgs e)
    {
        //LoginUser();
    }
    protected void Login1_LoggingIn(object sender, LoginCancelEventArgs e)
    {
        //lblError.Text = "";
        LoginUser();
    }
    protected void Login1_Authenticate(object sender, AuthenticateEventArgs e)
    {

    }
}
