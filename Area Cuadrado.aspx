<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Area Cuadrado.aspx.cs" Inherits="Area_tripleta.Area_Cuadrado" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    
    <style type ="text/css">

        .PnlPrincipal{
           position: absolute;
            margin-left: 0px;
            margin-top: 00px;
            top: 16px;
            left: 10px;
        }

        .LblIntro{
            position:absolute;
            margin-left: 630px;
            margin-top: 0px;
        }

        .LblBase{
            position:absolute;
            margin-left: 450px;
            margin-top: 50px;
        }

        .LblAltura{
            position: absolute;
            margin-left: 450px;
            margin-top: 100px;
        }

        .LblRadio{
            position: absolute;
            margin-left: 450px;
            margin-top: 100px;
        }
        .TxtBase{
            position: absolute;
            margin-left: 600px;
            margin-top: 50px;
        }

        .TxtAltura{
            position:absolute;
            margin-left: 600px;
            margin-top: 100px;
        }
        .BtnLimpiar{
            position:absolute;
            margin-left: 800px;
            margin-top: 100px;
        }

        .BtnCalcular{
            position:absolute;
            margin-left: 800px;
            margin-top: 50px;
        }

        .PnlResultado{
        position: absolute;
        margin-left: 430px;
        margin-top: 140px;
        }

        .LblResultado1{
            position:absolute;
            margin-left: 12px;
            margin-top:0;
        }

        .LblResultado2{
            position:absolute;
            margin-left: 230px;
            margin-top:0;
}
        .PnlFiguras{
            position: absolute;
            margin-left:0px;
            margin-top: 140px;
        }

        .PnlError{
            position: absolute;
            margin-left: 430px;
            margin-top: 111px
        }
        .LblError{
            position:absolute;
            margin-top:3px;
        }
        .PnlFiguras{
            position: absolute;
            display: inline-block;
        }

        .LblFiguras{
            position: absolute;
            margin-left: 160px;
        }
        .ImgTriangulo{
            position: absolute;
            margin-left:70px;
            margin-top:25px;

        }

        .ImgCuadrado{
            position: absolute;
            margin-left:70px;
            margin-top:25px;
        }

        .ImgCirculo{
        position: absolute;
        margin-left:70px;
        margin-top:25px;
        
        }

        
        
    </style>

</head>
<body>
    <form id="form1" runat="server">
        <div>

            <!--Digite la contrase;a-->
            <asp:Panel ID="PnlPrincipal" runat="server" BackColor="#9999FF" BorderColor="Black" BorderStyle="Solid" CssClass="PnlPrincipal" Font-Bold="True" Height="300px" Width="900px">

                <asp:Label ID="LblIntro" runat="server" Text="Operaciones" CssClass="LblIntro"></asp:Label>

                <asp:Label ID="LblBase" runat="server" Text="Digite el Area" CssClass="LblBase" Font-Bold="True"></asp:Label>

                <asp:Label ID="LblAltura" runat="server" Text="Digite la Altura" CssClass="LblAltura"></asp:Label>

                <asp:TextBox ID="TxtBase" runat="server" CssClass="TxtBase" AutoCompleteType="Disabled"></asp:TextBox>
                <asp:TextBox ID="TxtAltura" runat="server" CssClass="TxtAltura" Font-Bold="True" AutoCompleteType="Disable"></asp:TextBox>

                <asp:Label ID="LblRadio" runat="server" Text="Digite el Radio" CssClass="LblRadio"></asp:Label>

                <asp:Button ID="BtnCalcular" runat="server" Text="Calcular" CssClass="BtnCalcular" Font-Bold="True" OnClick="BtnCalcular_Click" />
                <asp:Button ID="BtnLimpiar" runat="server" Text="Limpiar" CssClass="BtnLimpiar" Font-Bold="True" />

               
                
                <!-- Resistencia total en un circuiro en paralelo es = al inverso de la suma de los inversos de cada carga, pero si es la capacitancia que buscamos es = a la sumatoria de las capacitancias-->
                <asp:Panel ID="PnlResultado" runat="server" BorderColor="#FF9900" BorderStyle="Dotted" BorderWidth="5px" CssClass="PnlResultado" ForeColor="#FF9933" Height="65px" Width="459px">
    

                  <asp:Label ID="LblResultado1" runat="server" Text="Resultado" CssClass="LblResultado1" Font-Bold="True" ForeColor="Black" Height="30px" Font-Size="50px"></asp:Label>
                  <asp:Label ID="LblResultado2" runat="server" Text="0000" BackColor="Black" CssClass="LblResultado2" Font-Bold="True" ForeColor="Aqua" Font-Size="50px" Width="100px"></asp:Label>

                </asp:Panel>

                <!--Pitagoras vs silla de ruedeas-->

                <asp:Panel ID="PnlFiguras" runat="server" BorderColor="#FF9900" BorderStyle="Dashed" BorderWidth="5px" CssClass="PnlFiguras" Width="420px" Height="150">
                    <asp:Label ID="LblFiguras" runat="server" Text="Figuras" CssClass="LblFiguras"></asp:Label>

                    <asp:Image src="Resources/Circulo.png" runat="server" id="ImgCirculo" height="100px" class="ImgCirculo" width="150px" />
                    <asp:image  src="Resources/Cuadrado.png" runat="server" width="150px" id="ImgCuadrado" height="100px" class="ImgCuadrado" />
                    <asp:image src="Resources/Triangulo.png" runat="server" id="ImgTriangulo" height="100px" width="150px" class="ImgTriangulo" />

                </asp:Panel>
                
                <!--Elije a tu personaje-->

                <asp:Panel ID="PnlFormas" runat="server" BorderColor="#FF9900" CssClass="PnlFormas" Width="300px" BorderStyle="Dashed" Height="130px">

                    <asp:Label ID="LblFormas" runat="server" Text="Elije la figura" CssClass="LblFormas" Font-Bold="True"></asp:Label>

                    <asp:RadioButtonList ID="RbtnlFormas" runat="server" AutoPostBack="True" CssClass="RbtnLFormas" OnSelectedIndexChanged="RbtnlFormas_SelectedIndexChanged">
             
                    <asp:ListItem>Triangulo</asp:ListItem>
                    <asp:ListItem>Cuadrado</asp:ListItem>
                    <asp:ListItem>Circulo</asp:ListItem>
                    
                  </asp:RadioButtonList>    

                <!--Error Absoluto-->
                  <asp:Panel ID="PnlError" runat="server" CssClass="PnlError" BorderColor="#FF9900" BorderStyle="Dashed" Height="76px"  Width="465px">
                      <asp:Label ID="LblError" runat="server" Text="Error: " CssClass="LblError" ForeColor="White" Font-Bold="True"></asp:Label>
                  </asp:Panel>  

                </asp:Panel>

            </asp:Panel>



        </div>
    </form>
</body>
</html>
