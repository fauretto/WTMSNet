<%@ Page Language="C#" AutoEventWireup="true"  CodeFile="Login.aspx.cs" Inherits="Login" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">
    <title>Untitled Page</title>
</head>
<body>
     <table align="center" style="border-top-style: none; border-right-style: none; border-left-style: none; border-bottom-style: none; width: 152px;" cellpadding="0" cellspacing="0">
        <tr width="100%">
            <td align="right">
                <img src="Images/Is.jpg" />
            </td>
            <td >
                <img src="Images/Ntms.jpg" />
            </td>
            <td align="left"> 
                <img src="Images/Online.jpg" />
            </td>
        </tr>
    </table>
       
         <br />
        <br />

    <form id="form1" runat="server">
    
    <div align="center">
    

        <table cellpadding="0" cellspacing="0" style="border-top-style: none; border-right-style: none;
            border-left-style: none; border-bottom-style: none" width="90%">
            <tr>
                <td style="border-top-style: none; border-right-style: none; border-left-style: none;
                    border-bottom-style: none">
                </td>
                <td style="border-top-style: none; border-right-style: none; border-left-style: none;
                    border-bottom-style: none">
                    <asp:SqlDataSource ID="SqlDataVerifyUser" runat="server" ConnectionString="<%$ ConnectionStrings:WTMSConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:WTMSConnectionString.ProviderName %>" SelectCommand="SELECT [userID] FROM [User] WHERE (([password] = ?) AND ([username] = ?))" EnableViewState="False" EnableCaching="True">
                        <SelectParameters>
                            <asp:Parameter DefaultValue="&quot;&quot;" Name="password" Type="String" />
                            <asp:Parameter DefaultValue="&quot;&quot;" Name="username" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                    &nbsp;&nbsp;&nbsp;&nbsp;
                </td>
                <td style="border-top-style: none; border-right-style: none; border-left-style: none;
                    border-bottom-style: none">
                </td>
            </tr>
            <tr>
                <td style="border-top-style: none; border-right-style: none; border-left-style: none;
                    border-bottom-style: none">
                </td>
                <td align="center" style="border-top-style: none; border-right-style: none; border-left-style: none;
                    border-bottom-style: none">
                    <asp:Login ID="Login1" runat="server" BackColor="#F7F6F3" BorderColor="#E6E2D8" BorderPadding="4" BorderStyle="Solid" BorderWidth="1px" Font-Names="Verdana" Font-Size="0.8em" ForeColor="#333333" OnLoggingIn="Login1_LoggingIn" DisplayRememberMe="False" Height="115px" Width="298px" OnAuthenticate="Login1_Authenticate">
                        <TitleTextStyle BackColor="#5D7B9D" Font-Bold="True" Font-Size="0.9em" ForeColor="White" />
                        <InstructionTextStyle Font-Italic="True" ForeColor="Black" />
                        <TextBoxStyle Font-Size="0.8em" />
                        <LoginButtonStyle BackColor="#FFFBFF" BorderColor="#CCCCCC" BorderStyle="Solid" BorderWidth="1px"
                            Font-Names="Verdana" Font-Size="0.8em" ForeColor="#284775" />
                    </asp:Login>
                    
                </td>
                <td style="border-top-style: none; border-right-style: none; border-left-style: none;
                    border-bottom-style: none">
                </td>
            </tr>
            <tr>
                <td style="border-top-style: none; border-right-style: none; border-left-style: none;
                    border-bottom-style: none">
                </td>
                <td align="center" style="border-top-style: none; border-right-style: none; border-left-style: none;
                    border-bottom-style: none">
                    <asp:Label ID="lblError" runat="server" Font-Names="Verdana" Font-Size="Medium" ForeColor="Red"></asp:Label></td>
                <td style="border-top-style: none; border-right-style: none; border-left-style: none;
                    border-bottom-style: none">
                </td>
            </tr>
        </table>
    
    </div>
    </form>
</body>
</html>
