<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Default" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
    <title>WTMS-NET</title>
</head>
<body>
<script language=javascript>
function CallMe()
{
   // based on some condition return false
   return false;

}

</script>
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
    <div>
       
        <table align="center" width="90%" style="border-top-style: none; border-right-style: none; border-left-style: none; border-bottom-style: none" cellpadding="0" cellspacing="1">
            <tr width="100%">
                <td width="100%">
        <asp:Menu ID="Menu1" runat="server" BackColor="#B5C7DE" DynamicHorizontalOffset="2"
            Font-Names="Verdana" Font-Size="Large" ForeColor="White" OnMenuItemClick="Menu1_MenuItemClick"
            Orientation="Horizontal" StaticSubMenuIndent="10px">
            <StaticMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px" />
            <DynamicHoverStyle BackColor="#284E98" ForeColor="White" />
            <DynamicMenuStyle BackColor="#B5C7DE" />
            <StaticSelectedStyle BackColor="#507CD1" />
            <DynamicSelectedStyle BackColor="#507CD1" />
            <DynamicMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px" />
            <Items>
                <asp:MenuItem Text="Search" Value="0"></asp:MenuItem>
                <asp:MenuItem Text="Insert" Value="1"></asp:MenuItem>
            </Items>
            <StaticHoverStyle BackColor="#284E98" ForeColor="White" />
        </asp:Menu>
                </td>
            </tr>
        </table>
        <br />

        &nbsp;</div>
        <asp:MultiView ID="MultiView1" runat="server">
            <asp:View ID="View1" runat="server">
                <asp:SqlDataSource ID="SqlDataSourceSearch" runat="server" ConnectionString="<%$ ConnectionStrings:WTMSConnectionString %>"
                    ProviderName="<%$ ConnectionStrings:WTMSConnectionString.ProviderName %>" SelectCommand="SELECT TextualData.textualDataInfoID, ResourceDef.name, TextualData.data FROM ((TextualData INNER JOIN LineDef ON TextualData.lineDefID = LineDef.lineDefID) INNER JOIN ResourceDef ON LineDef.resDefID = ResourceDef.resDefID) WHERE (TextualData.languageID = ?) AND (TextualData.data LIKE '%' + ? + '%')" OnSelected="SqlDataSourceSearch_Selected">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="dpDownLanguage" Name="languageID" PropertyName="SelectedValue"
                            Type="Int32" />
                        <asp:ControlParameter ControlID="txtStringToSearch" Name="data" PropertyName="Text"
                            Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
                <asp:SqlDataSource ID="SqlDataSourceLanguage" runat="server" ConnectionString="<%$ ConnectionStrings:WTMSConnectionString %>"
                    ProviderName="<%$ ConnectionStrings:WTMSConnectionString.ProviderName %>" SelectCommand="SELECT languageID, ISO, descr, active FROM [Language] WHERE (active = 1) ORDER BY descr">
                </asp:SqlDataSource>
                <br />
                <br />
                <table align="center" width="90%" style="border-top-style: none; border-right-style: none; border-left-style: none; border-bottom-style: none" cellpadding="0" cellspacing="0">
                    <tr width="100%" align="center">
                        <td width="100%" align="center">
                            <asp:Label ID="Label6" runat="server" Text="Search a text" Width="98%" Font-Names="Verdana" Font-Size="Large" ForeColor="#0000C0" ></asp:Label></td>
                    </tr>
                </table>
                <br />
           
                <table align="center" width="90%" style="border-top-style: none; border-right-style: none; border-left-style: none; border-bottom-style: none" cellpadding="0" cellspacing="4">
                    <tr width="80%">
                        <td width="20%">
                            <asp:Label ID="lblLanguage" runat="server" Text="Language" Width="100%"></asp:Label></td>
                        <td width="20%">
                            <asp:Label ID="lblRessource" runat="server" Text="Resource" Width="100%"></asp:Label></td>
                        <td width="50%">
                            <asp:Label ID="lblStringToSearch" runat="server" Text="String to search" Width="90%" align="center"></asp:Label></td>
                        <td width="10%">
                        </td>
                    </tr>
                    <tr width="10%">
                        <td width="20%">
                            <asp:DropDownList ID="dpDownLanguage" runat="server" Width="100%" DataMember="DefaultView" DataSourceID="SqlDataSourceLanguage" DataTextField="descr" DataValueField="languageID" OnDataBound="dpDownLanguage_DataBound">
                            </asp:DropDownList></td>
                        <td width="20%">
                            <asp:DropDownList ID="dpDownRessource" runat="server" Width="100%" DataMember="DefaultView" DataTextField="name" DataValueField="resDefID" OnDataBound="dpDownLanguage_DataBound" DataSourceID="SqlDataSourceRes">
                            </asp:DropDownList></td>
                        <td width="50%">
                            <asp:TextBox ID="txtStringToSearch" runat="server" Width="100%" EnableTheming="False" EnableViewState="False"></asp:TextBox></td>
                        <td width="10%" align="right">
                            <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" /></td>
                    </tr>
                </table>
                <br />
                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                <table align="center" width="90%" style="border-top-style: none; border-right-style: none; border-left-style: none; border-bottom-style: none" cellpadding="0" cellspacing="4">
                    <tr width="100%">
                        <td style="width: 60%" align="center">
                            <asp:Label ID="lblItemsFound" runat="server" align="center" Text="Items found" Width="299px" Font-Bold="True"></asp:Label></td>
                        <td align="right" style="width: 15%">
                            <asp:Label ID="lblItemPerPage" runat="server" Text="Items per page" Width="152px"></asp:Label></td>
                        <td align="right" width="20%"> 
                            <asp:DropDownList ID="dpDownItemPerPage" runat="server" AutoPostBack="True" Width="100%" OnSelectedIndexChanged="dpDownItemPerPage_SelectedIndexChanged">
                                <asp:ListItem>10</asp:ListItem>
                                <asp:ListItem>20</asp:ListItem>
                                <asp:ListItem>30</asp:ListItem>
                                <asp:ListItem>40</asp:ListItem>
                                <asp:ListItem>50</asp:ListItem>
                                <asp:ListItem>60</asp:ListItem>
                                <asp:ListItem>70</asp:ListItem>
                                <asp:ListItem>80</asp:ListItem>
                                <asp:ListItem>90</asp:ListItem>
                                <asp:ListItem>100</asp:ListItem>
                            </asp:DropDownList></td>
                    </tr>
                    <tr width="100%">
                        <td style="width: 60%" align="center">&nbsp;</td>
                        <td align="right" style="width: 15%"><asp:Label ID="lblSearchOption" runat="server" Text="Search Options" Width="152px"></asp:Label></td>
                        <td align="right" width="20%"> 
                            <asp:DropDownList ID="dpDownSearchOption" runat="server" Width="100%" OnSelectedIndexChanged="dpDownSearchOption_SelectedIndexChanged" AutoPostBack="True">
                                <asp:ListItem>Find the exact text</asp:ListItem>
                                <asp:ListItem>Find at least one word</asp:ListItem>
                            </asp:DropDownList></td>
                    </tr>
                </table>
                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;
                <br />
                <br />
                <table align="center" width="90%" style="border-top-style: none; border-right-style: none; border-left-style: none; border-bottom-style: none" cellpadding="0" cellspacing="0">
                    <tr>
                        <td width="100%">
                            <table style="border:1px solid #CCCCCC;" cellspacing="0" cellpadding="0" width="100%" runat="server" id="tblResultSearch">
                                <tr id="entete">
                                    <td style="border-right:1px solid #CCCCCC;" width="10%" align="center" ><asp:LinkButton runat="Server" ID="hlTextID" Text="Text ID" Font-Bold="True" CommandName="TextualData.textualDataInfoID asc, ResourceDef.name asc, TextualData.data asc" OnCommand="Entete_Command" ></asp:LinkButton></td>
                                    <td style="border-right:1px solid #CCCCCC;" width="10%" align="center" ><asp:LinkButton runat="Server" ID="hlType" Text="Type" Font-Bold="True" CommandName="ResourceDef.name asc, TextualData.textualDataInfoID asc, TextualData.data asc" OnCommand="Entete_Command"></asp:LinkButton></td>
                                    <td width="80%" align="center" ><asp:LinkButton runat="Server" ID="hlText" Text="Text" Font-Bold="True" CommandName="TextualData.data asc, TextualData.textualDataInfoID asc, ResourceDef.name asc" OnCommand="Entete_Command"></asp:LinkButton></td>
                                </tr>                            
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td runat="server" id="cellLink" width="100%">
                        </td>
                    </tr>
                </table>
                <br />
            </asp:View>
            <asp:View ID="View2" runat="server">
                <asp:SqlDataSource ID="SqlDataSourceRes" runat="server" ConnectionString="<%$ ConnectionStrings:WTMSConnectionString %>"
                    ProviderName="<%$ ConnectionStrings:WTMSConnectionString.ProviderName %>" SelectCommand="SELECT resDefID, name FROM ResourceDef WHERE (resDefID > ?) UNION SELECT '-1' AS Expr1, 'ALL' AS Expr2 FROM ResourceDef ORDER BY 2">
                    <SelectParameters>
                        <asp:Parameter DefaultValue="3" Name="resDefID" Type="Int32" />
                    </SelectParameters>
                </asp:SqlDataSource>
                <asp:SqlDataSource ID="SqlDataSourceParamRes" runat="server" ConnectionString="<%$ ConnectionStrings:WTMSConnectionString %>"
                    ProviderName="<%$ ConnectionStrings:WTMSConnectionString.ProviderName %>" SelectCommand="SELECT [lineDefID], [noLines], [size] FROM [LineDef] WHERE ([resDefID] = ?)">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="dpDownResource" Name="resDefID" PropertyName="SelectedValue"
                            Type="Int32" />
                    </SelectParameters>
                </asp:SqlDataSource>
                <asp:SqlDataSource ID="SqlDataSourceTextualDataInfo" runat="server" ConflictDetection="CompareAllValues"
                    ConnectionString="<%$ ConnectionStrings:WTMSConnectionString %>" DeleteCommand="DELETE FROM [TextualDataInfo] WHERE [textualDataInfoID] = ? AND [type] = ? AND [deleted] = ? AND [userID] = ? AND [modifiedOn] = ? AND [numéro] = ?"
                    InsertCommand="INSERT INTO [TextualDataInfo] ([type], [deleted], [userID], [numéro]) VALUES (?, ?, ?, ?)"
                    OldValuesParameterFormatString="original_{0}" 
                    ProviderName="<%$ ConnectionStrings:WTMSConnectionString.ProviderName %>" SelectCommand="SELECT MAX(textualDataInfoID) FROM [TextualDataInfo]"
                    UpdateCommand="UPDATE [TextualDataInfo] SET [type] = ?, [deleted] = ?, [userID] = ?, [numéro] = ? WHERE [textualDataInfoID] = ? AND [type] = ? AND [deleted] = ? AND [userID] = ? AND [numéro] = ?">
                    <DeleteParameters>
                        <asp:Parameter Name="original_textualDataInfoID" Type="Int32" />
                        <asp:Parameter Name="original_type" Type="Int16" />
                        <asp:Parameter Name="original_deleted" Type="Int16" />
                        <asp:Parameter Name="original_userID" Type="Int32" />
                        <asp:Parameter Name="original_modifiedOn" Type="DateTime" />
                        <asp:Parameter Name="original_numero" Type="Int32" />
                    </DeleteParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="type" Type="Int16" />
                        <asp:Parameter Name="deleted" Type="Int16" />
                        <asp:Parameter Name="userID" Type="Int32" />
                        <asp:Parameter Name="modifiedOn" Type="DateTime" />
                        <asp:Parameter Name="numero" Type="Int32" />
                        <asp:Parameter Name="original_textualDataInfoID" Type="Int32" />
                        <asp:Parameter Name="original_type" Type="Int16" />
                        <asp:Parameter Name="original_deleted" Type="Int16" />
                        <asp:Parameter Name="original_userID" Type="Int32" />
                        <asp:Parameter Name="original_modifiedOn" Type="DateTime" />
                        <asp:Parameter Name="original_numero" Type="Int32" />
                    </UpdateParameters>
                    <InsertParameters>
                        <asp:Parameter Name="type" Type="Int16" />
                        <asp:Parameter Name="deleted" Type="Int16" />
                        <asp:Parameter Name="userID" Type="Int32" />
                        <asp:Parameter Name="numero" Type="Int32" />
                    </InsertParameters>
                </asp:SqlDataSource>
                <asp:SqlDataSource ID="SqlDataSourceTextualData" runat="server" ConflictDetection="CompareAllValues"
                    ConnectionString="<%$ ConnectionStrings:WTMSConnectionString %>" DeleteCommand="DELETE FROM [TextualData] WHERE [textualDataID] = ? AND [textualDataInfoID] = ? AND [lineDefID] = ? AND [languageID] = ? AND [status] = ? AND [data] = ? AND [doc] = ? AND [userID] = ? AND [modifiedOn] = ?"
                    InsertCommand="INSERT INTO [TextualData] ([textualDataInfoID], [lineDefID], [languageID], [status], [data], [userID]) VALUES (?, ?, ?, ?, ?, ?)"
                    OldValuesParameterFormatString="original_{0}" ProviderName="<%$ ConnectionStrings:WTMSConnectionString.ProviderName %>"
                    SelectCommand="SELECT * FROM [TextualData]" UpdateCommand="UPDATE [TextualData] SET [textualDataInfoID] = ?, [lineDefID] = ?, [languageID] = ?, [status] = ?, [data] = ?, [doc] = ?, [userID] = ?, [modifiedOn] = ? WHERE [textualDataID] = ? AND [textualDataInfoID] = ? AND [lineDefID] = ? AND [languageID] = ? AND [status] = ? AND [data] = ? AND [doc] = ? AND [userID] = ? AND [modifiedOn] = ?">
                    <DeleteParameters>
                        <asp:Parameter Name="original_textualDataID" Type="Int32" />
                        <asp:Parameter Name="original_textualDataInfoID" Type="Int32" />
                        <asp:Parameter Name="original_lineDefID" Type="Int32" />
                        <asp:Parameter Name="original_languageID" Type="Int32" />
                        <asp:Parameter Name="original_status" Type="Int16" />
                        <asp:Parameter Name="original_data" Type="String" />
                        <asp:Parameter Name="original_doc" Type="String" />
                        <asp:Parameter Name="original_userID" Type="Int32" />
                        <asp:Parameter Name="original_modifiedOn" Type="DateTime" />
                    </DeleteParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="textualDataInfoID" Type="Int32" />
                        <asp:Parameter Name="lineDefID" Type="Int32" />
                        <asp:Parameter Name="languageID" Type="Int32" />
                        <asp:Parameter Name="status" Type="Int16" />
                        <asp:Parameter Name="data" Type="String" />
                        <asp:Parameter Name="doc" Type="String" />
                        <asp:Parameter Name="userID" Type="Int32" />
                        <asp:Parameter Name="modifiedOn" Type="DateTime" />
                        <asp:Parameter Name="original_textualDataID" Type="Int32" />
                        <asp:Parameter Name="original_textualDataInfoID" Type="Int32" />
                        <asp:Parameter Name="original_lineDefID" Type="Int32" />
                        <asp:Parameter Name="original_languageID" Type="Int32" />
                        <asp:Parameter Name="original_status" Type="Int16" />
                        <asp:Parameter Name="original_data" Type="String" />
                        <asp:Parameter Name="original_doc" Type="String" />
                        <asp:Parameter Name="original_userID" Type="Int32" />
                        <asp:Parameter Name="original_modifiedOn" Type="DateTime" />
                    </UpdateParameters>
                    <InsertParameters>
                        <asp:Parameter Name="textualDataInfoID" Type="Int32" />
                        <asp:Parameter Name="lineDefID" Type="Int32" />
                        <asp:Parameter Name="languageID" Type="Int32" />
                        <asp:Parameter Name="status" Type="Int16" />
                        <asp:Parameter Name="data" Type="String" />
                        <asp:Parameter Name="userID" Type="Int32" />
                    </InsertParameters>
                </asp:SqlDataSource>
                <br />
                <br />
                
                 <table align="center" width="90%" style="border-top-style: none; border-right-style: none; border-left-style: none; border-bottom-style: none;" cellpadding="0" cellspacing="0">
                    <tr>
                        <td width="100%" align="center">
                            <asp:Label ID="Label9" runat="server" Text="Add a text into the database" Width="392px" Font-Names="Verdana" Font-Size="Large" ForeColor="#0000C0"></asp:Label>
                         </td>
                    </tr>
                </table>
                <br />

                <table align="center" width="90%" style="border-top-style: none; border-right-style: none; border-left-style: none; border-bottom-style: none;" cellpadding="0" cellspacing="0">
                    <tr>
                        <td width="20%">
                            <asp:Label ID="Label3" runat="server" Text="Resource" Width="120px" Font-Names="Verdana" Font-Size="Small"></asp:Label></td>
                        <td width="70%" align="center">
                            <asp:Label ID="Label4" runat="server" Text="Text to add (english)" Width="304px" Font-Names="Verdana" Font-Size="Small"></asp:Label></td>
                        <td width="10%">
                            <asp:Button ID="btnClear" runat="server" Text="Clear Text" OnClick="btnClear_Click" UseSubmitBehavior="False" Width="80px" /></td>
                    </tr>
                </table>
                <br />
           
                <table align="center" width="90%" style="border-top-style: none; border-right-style: none; border-left-style: none; border-bottom-style: none; height: 224px;" cellpadding="0" cellspacing="0">
                    <tr>
                        <td width="20%" style="height: 24px" >
                            &nbsp;<asp:DropDownList ID="dpDownResource" runat="server" Width="94%" style="left: -1px; position: relative; top: -150px" DataTextField="name" DataValueField="resDefID" AutoPostBack="True" CausesValidation="True" OnSelectedIndexChanged="dpDownResource_SelectedIndexChanged" OnDataBound="dpDownResource_DataBound" DataSourceID="SqlDataSourceRes">
                            </asp:DropDownList></td>
                        <td style="height: 24px; border-right: lightblue 1px solid; border-top: lightblue 1px solid; border-left: lightblue 1px solid; width: 60%; border-bottom: lightblue 1px solid;">
                            <table width="98%" cellpadding="0"; cellspacing="0">
                                <tr>
                                    <td  align="center" style="height: 20px">
                                        <asp:TextBox ID="TextBox1" runat="server" Width="98%" AccessKey="0" BorderColor="White" BorderStyle="None" BorderWidth="0px" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                                <tr>
                                    <td  align="center" style="height: 20px">
                                        <asp:TextBox ID="TextBox2" runat="server" Width="98%" AccessKey="1" BorderColor="White" BorderStyle="None" BorderWidth="0px" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                                <tr>
                                    <td  align="center" style="height: 24px">
                                        <asp:TextBox ID="TextBox3" runat="server" Width="98%" AccessKey="2" BorderColor="White" BorderStyle="None" BorderWidth="0px" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                                <tr>
                                    <td  align="center" style="height: 20px">
                                        <asp:TextBox ID="TextBox4" runat="server" Width="98%" AccessKey="3" BorderColor="White" BorderStyle="None" BorderWidth="0px" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                                <tr>
                                    <td  align="center" style="height: 20px">
                                        <asp:TextBox ID="TextBox5" runat="server" Width="98%" AccessKey="4" BorderColor="White" BorderStyle="None" BorderWidth="0px" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                                <tr>
                                    <td  align="center" style="height: 20px">
                                        <asp:TextBox ID="TextBox6" runat="server" Width="98%" AccessKey="5" BorderColor="White" BorderStyle="None" BorderWidth="0px" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                                <tr>
                                    <td  align="center" style="height: 20px">
                                        <asp:TextBox ID="TextBox7" runat="server" Width="98%" AccessKey="6" BorderColor="White" BorderStyle="None" BorderWidth="0px" Enabled="False" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                                <tr>
                                    <td  align="center" style="height: 20px">
                                        <asp:TextBox ID="TextBox8" runat="server" Width="98%" AccessKey="7" BorderColor="White" BorderStyle="None" BorderWidth="0px" Enabled="False" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                                <tr>
                                    <td  align="center" style="height: 20px">
                                        <asp:TextBox ID="TextBox9" runat="server" Width="98%" AccessKey="8" BorderColor="White" BorderStyle="None" BorderWidth="0px" Enabled="False" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                                <tr>
                                    <td  align="center" style="height: 20px">
                                        <asp:TextBox ID="TextBox10" runat="server" Width="98%" AccessKey="9" BorderColor="White" BorderStyle="None" BorderWidth="0px" Enabled="False" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                                <tr>
                                    <td  align="center" style="height: 20px">
                                        <asp:TextBox ID="TextBox11" runat="server" Width="98%" AccessKey="A" BorderColor="White" BorderStyle="None" BorderWidth="0px" Enabled="False" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                                <tr>
                                    <td  align="center" style="height: 20px">
                                        <asp:TextBox ID="TextBox12" runat="server" Width="98%" AccessKey="B" BorderColor="White" BorderStyle="None" BorderWidth="0px" Enabled="False" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                                <tr>
                                    <td  align="center" style="height: 20px">
                                        <asp:TextBox ID="TextBox13" runat="server" Width="98%" AccessKey="C" BorderColor="White" BorderStyle="None" BorderWidth="0px" Enabled="False" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                                <tr>
                                    <td  align="center" style="height: 20px">
                                        <asp:TextBox ID="TextBox14" runat="server" Width="98%" AccessKey="D" BorderColor="White" BorderStyle="None" BorderWidth="0px" Enabled="False" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                                <tr>
                                    <td  align="center" style="height: 20px">
                                        <asp:TextBox ID="TextBox15" runat="server" Width="98%" AccessKey="E" BorderColor="White" BorderStyle="None" BorderWidth="0px" Enabled="False" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                                <tr>
                                    <td  align="center" style="height: 20px">
                                        <asp:TextBox ID="TextBox16" runat="server" Width="98%" AccessKey="F" BorderColor="White" BorderStyle="None" BorderWidth="0px" Enabled="False" BackColor="White"></asp:TextBox>
                                     </td>
                                </tr>
                            </table>
                            
                        </td>
                        <td width="20%" style="height: 24px">
                            <table width="98%" style="border-top-style: none; border-right-style: none; border-left-style: none; border-bottom-style: none" cellpadding="0" cellspacing="2">
                                <tr>
                                    <td width="60%" style="height: 24px">
                                        <asp:Label ID="Label1" runat="server" Text="Max Lines" width="98%" Font-Names="Verdana" Font-Size="Small"></asp:Label></td>
                                    <td width="40%" style="height: 24px">
                                        <asp:TextBox ID="txtMaxLine" runat="server" width="86%" Font-Names="Verdana" Font-Size="Small" ReadOnly="True"></asp:TextBox></td>
                                </tr>
                                <tr>
                                    <td width="60%">
                                        <asp:Label ID="Label2" runat="server" Text="Max n. char per line" width="98%" Font-Names="Verdana" Font-Size="Small"></asp:Label></td>
                                    <td width="40%">
                                        <asp:TextBox ID="txtMaxCharPerLine" runat="server" width="86%" Font-Names="Verdana" Font-Size="Small" ReadOnly="True"></asp:TextBox></td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
                <br />
             <table align="center" width="90%" style="border-top-style: none; border-right-style: none; border-left-style: none; border-bottom-style: none;" cellpadding="0" cellspacing="0">
                <tr>
                    <td width="20%" align="right" style="height: 24px">
                        </td>
                    <td align="center" style="height: 24px; width: 70%;">
                        <asp:Label ID="lblInsert" runat="server" Text="Text ID:" Width="64px" Font-Names="Verdana" Font-Size="Small"></asp:Label>
                        <asp:TextBox ID="txtID" runat="server" ReadOnly="True"></asp:TextBox></td>
                    <td width="10%" align="left" style="height: 24px">
                        <asp:Button ID="btnInsert" runat="server" Text="Insert" Width="80px" OnClick="btnInsert_Click" UseSubmitBehavior="False" /></td>
                </tr>
                <tr>
                    <td width="20%" align="right" style="height: 24px">
                        </td>
                    <td align="center" style="height: 24px; width: 70%;">
                        <asp:Label ID="lblError" runat="server" Width="384px" ForeColor="Red" Font-Names="Verdana" Font-Size="Small"></asp:Label></td>
                    <td width="10%" align="left" style="height: 24px">
                     </td>
                </tr>
            </table>

            </asp:View>
        </asp:MultiView>
    </form>
</body>
</html>
