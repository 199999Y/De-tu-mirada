using System;
using System.Collections.Generic;
using System.Diagnostics.Eventing.Reader;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Area_tripleta
{
    public partial class Area_Cuadrado : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            LblAltura.Visible = false;
            LblBase.Visible = false;
            LblRadio.Visible = false;

            ImgTriangulo.Visible = false;
            ImgCirculo.Visible = false;
            ImgCuadrado.Visible = false;
        }

        protected void BtnCalcular_Click(object sender, EventArgs e)
        {



            string figura = RbtnlFormas.SelectedValue;

            if (figura == "Triangulo")
            {
                int b = int.Parse(TxtBase.Text);
                int a = int.Parse(TxtAltura.Text);
                int resultado = (a * b) / 2;
                LblAltura.Visible = true;
                LblBase.Visible = true;
                ImgTriangulo.Visible = true;
                LblResultado2.Text = resultado.ToString();
            }

            else if (figura == "Cuadrado")
            {
                int b = int.Parse(TxtBase.Text);
                int a = int.Parse(TxtAltura.Text);
                int resultado = a * b;
                LblAltura.Visible = true;
                LblBase.Visible = true;
                ImgCuadrado.Visible = true;
                LblResultado2.Text = resultado.ToString();
            }

            else if (figura == "Circulo")
            {
                int r = int.Parse(TxtAltura.Text);
                double resultadodecimal = 3.1415926535 * (r*r);
                double resultado = Math.Round(resultadodecimal, MidpointRounding.AwayFromZero);
                LblRadio.Visible = true;
                ImgCirculo.Visible = true;
                LblResultado2.Text = resultado.ToString();
            }

            
            
           
            
        }

        protected void RbtnlFormas_SelectedIndexChanged(object sender, EventArgs e)
        {
            string figura = RbtnlFormas.SelectedValue;




            if (figura == "Triangulo" || figura == "Cuadrado") {
                LblAltura.Visible = (figura == "Triangulo" || figura == "Cuadrado");
                LblBase.Visible = (figura == "Triangulo" || figura == "Cuadrado");
            }

            else if (figura == "Circulo") {
                LblRadio.Visible = (figura == "Circulo");
                TxtBase.Visible = false;
            }

            if (figura == "Triangulo") {
                ImgTriangulo.Visible=true;
            }

            else if ( figura == "Circulo"){
                ImgCirculo.Visible=true;
            }

            else if ( figura == "Cuadrado")
            {
                ImgCuadrado.Visible=true;
            }
            
        }

        protected void BtnLimpiar_Click(object sender, EventArgs e)
        {
            
        
            string figura = RbtnlFormas.SelectedValue;
        
            TxtAltura.Text = "";
            TxtAltura.Text = "";
            LblResultado2.Text = "0000";

            if (figura == "triangulo" || figura == "Cuadrado")
            {
                LblBase.Visible = true;
                LblAltura.Visible = true;
            }

            else if (figura == "circulo")
            {
                LblRadio.Visible = true;
            }

            RbtnlFormas_SelectedIndexChanged(null, null);


        }
    }
}