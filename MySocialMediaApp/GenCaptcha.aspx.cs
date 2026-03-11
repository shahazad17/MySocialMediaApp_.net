using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.Drawing;
using System.Drawing.Imaging;
namespace MySocialMediaApp
{
    public partial class GenCaptcha : System.Web.UI.Page
    {
        String getCaptcha()
        {
            StringBuilder cap = new StringBuilder();
            String allText =
"abcEFGHIJKLdefghijklmnopqrzABCDE345FGHIJKLMNOPQstuvwxyRSTUVWXYZ0126789";
            Random rmd = new Random();
            for (int i = 0; i < 6; i++)
            {
                cap.Append(allText[rmd.Next(allText.Length)]);
            }
            return cap.ToString();
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            Bitmap bmp = new Bitmap(130, 80);
            Graphics g = Graphics.FromImage(bmp);
            g.Clear(Color.AliceBlue);
            String mycap = getCaptcha();
            //create a session and Store captcha 
            Session["cap"] = mycap;
            Font myfont = new Font("Courier New", 20, FontStyle.Bold);

            g.DrawString(mycap, myfont, Brushes.Black, 10, 20);
            bmp.Save(Response.OutputStream, ImageFormat.Gif);
        }
    }
}