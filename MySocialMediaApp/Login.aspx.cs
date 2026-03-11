using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MySocialMediaApp
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)

        {
            if (Session["UserName"] != null && Session["Password"] != null)
            {
                if (txt_username.Text == Session["UserName"].ToString() &&
                    txt_password.Text == Session["Password"].ToString())
                {
                    Response.Redirect("Home.aspx");
                }
                else
                {
                    //lblLoginMessage.Text = "Invalid username or password.";
                    Response.Write("Invalid username or password");
                }
            }
            else
            {
                //lblLoginMessage.Text = "No user registered yet.";
                Response.Write("No user registered yet");

            }
        }

        protected void btn_signUp_Click(object sender, EventArgs e)
        {
            Response.Redirect("Register.aspx");
        }
    }
}