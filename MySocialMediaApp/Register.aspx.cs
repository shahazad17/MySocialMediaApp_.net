using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MySocialMediaApp
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
         
        }

        protected void BtnRegisister_Click(object sender, EventArgs e)
        {
            Response.Write("Regisater Successfull");
            // Trigger validation
            /*
            Page.Validate();

            if (Page.IsValid)
            {
                // All validators passed (Required + Custom)
                Response.Write("Registration successful!");
                // Later: insert into database
            }
            else
            {
                // At least one validator failed
                Response.Write("Please correct the errors before registering.");
            }
            */
            if (!string.IsNullOrEmpty(TxtUserName.Text) && !string.IsNullOrEmpty(TxtPassword.Text))
            {
                // Save credentials in Session
                Session["UserName"] = TxtUserName.Text;
                Session["Password"] = TxtPassword.Text;

                Response.Write("Registration successful!");
                Response.Redirect("Login.aspx");
            }
            else
            {
                Response.Write("Please correct the errors before registering.");
            }
        }

        protected void valPwd_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string pwd = args.Value;

            // Rule 1: At least 6 characters
            bool lengthOK = !string.IsNullOrEmpty(pwd) && pwd.Length >= 6;

            // Rule 2: Must contain at least one digit
            bool hasDigit = pwd.Any(char.IsDigit);

            // Rule 3: Must contain at least one uppercase letter
            bool hasUpper = pwd.Any(char.IsUpper);

            // Rule 4: Must contain at least one special character
            bool hasSpecial = pwd.Any(ch => !char.IsLetterOrDigit(ch));

            // Final check: all rules must be true
            if (lengthOK && hasDigit && hasUpper && hasSpecial)
            {
                args.IsValid = true;   // Password is valid
            }
            else
            {
                args.IsValid = false;  // Password invalid
            }
        }

        protected void ValDOB_ServerValidate(object source, ServerValidateEventArgs args)

            // Validation of Data Of Birth
        {
            DateTime enteredDate = DateTime.Parse(args.Value);
            int age = DateTime.Now.Year - enteredDate.Year;
            args.IsValid = (age >= 18);
        }

        protected void TxtDob_TextChanged(object sender, EventArgs e)

            // Date of Birth checking
        {
            DateTime dob;
            if (DateTime.TryParse(TxtDob.Text, out dob))
            {
                if (dob < DateTime.Today.AddYears(-18))
                    LblDate.Text = "Valid DOB (Age ≥ 18)";
                else
                    LblDate.Text = "Invalid DOB (Age must be 18+)";
            }
            else
            {
                LblDate.Text = "Invalid date format.";
            }
        }

        protected void TxtCaptcha_TextChanged(object sender, EventArgs e)
        {
          
        }

        protected void valCaptcha_ServerValidate(object source, ServerValidateEventArgs args)
        {
              // Compare user input with the captcha stored in Session
            if (Session["cap"] != null && TxtCaptcha.Text == Session["cap"].ToString())
            {
                LblCaptchaResult.Text = "Captcha matched!";
            }
            else
            {
                LblCaptchaResult.Text = "Captcha does not match. Try again.";
            }
        }

        protected void TxtPassword_TextChanged(object sender, EventArgs e)
        {

        }
 


    }
}