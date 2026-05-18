using System;
using System.Data;
using System.Data.OleDb;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;

public partial class Default : System.Web.UI.Page
{
    private int _userID = 0;
    private int _resDefID = 0;
    private int _lineDefID = 0;
    private int _maxLine = 0;
    private int _maxCharPerLine = 0;
    private int _maxTextBoxNumber = 0;
    private int _itemsPerPage = 10;
    private PagedDataSource pds = new PagedDataSource();
    private DataTable dt;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (IsPostBack == false)
        {
            ViewState["Order"] = "TextualData.textualDataInfoID";
            ViewState["Page"] = "1";
            ViewState["Serie"] = "1";
            ViewState["SearchOption"] = "0";
            if (Session["UserID"] != null)
            {
                _userID = Convert.ToInt32(Session["UserID"]);
            }
            lblItemsFound.Text = "";
            tblResultSearch.Visible = false;
        }
        else
        {
            Search();
            AfficheResult(dt);
            AffichePager(dt);
        }
        foreach (System.Web.UI.Control myControl in this.View2.Controls)
        {
            if (myControl.GetType().ToString() == "System.Web.UI.WebControls.TextBox")
            {
                System.Web.UI.WebControls.TextBox myTextBox = (System.Web.UI.WebControls.TextBox)myControl;
                if (myTextBox.AccessKey != "")
                {
                    if (Convert.ToInt32(int.Parse(myTextBox.AccessKey, System.Globalization.NumberStyles.HexNumber)) >= _maxTextBoxNumber)
                    {
                        _maxTextBoxNumber = Convert.ToInt32(int.Parse(myTextBox.AccessKey, System.Globalization.NumberStyles.HexNumber));
                    }
                }
            }
        }

        MultiView1.Visible = true;

    }
    protected void MultiView1_ActiveViewChanged(object sender, EventArgs e)
    {

    }
    protected void Menu1_MenuItemClick(object sender, MenuEventArgs e)
    {
        MultiView1.ActiveViewIndex = int.Parse(e.Item.Value);
    }
    protected void btnSearch_Click(object sender, EventArgs e)
    {
        ViewState["Page"] = "1";
        ViewState["Serie"] = "1";
        ViewState["Order"] = "TextualData.textualDataInfoID";
        //Search();
        //RefreshDataSet();
    }
    protected void dpDownItemPerPage_SelectedIndexChanged(object sender, EventArgs e)
    {
        _itemsPerPage = Convert.ToInt32(dpDownItemPerPage.SelectedItem.Text);
        //ViewState["Page"] = "1";
        //Search();
        //RefreshDataSet();
    }

    private void RefreshDataSet()
    {
        //GridView1.DataBind();
        //GridView1.PageSize = Convert.ToInt32(dpDownItemPerPage.SelectedItem.Text);
        //GridView1.PageIndex = 0;
    }
    private void SearchResource(string resource)
    {
        if (dpDownResource.Items.Count > 0)
        {
            int itemCount = dpDownResource.Items.Count;
            for (int i = 0; i < itemCount; i++)
            {
                if (dpDownResource.Items[i].Text == resource)
                {
                    dpDownResource.SelectedIndex = i;
                    Session["resDefID"] = i;
                    _resDefID = i;
                    break;
                }
            }
        }
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
    protected void dpDownResource_SelectedIndexChanged(object sender, EventArgs e)
    {

        SqlDataSourceParamRes.SelectParameters.Clear();
        SqlDataSourceParamRes.SelectParameters.Add("resDefID", Convert.ToString(dpDownResource.SelectedValue));

        try
        {
            lblError.Text = "";
            System.Data.DataView myDataView = (System.Data.DataView)SqlDataSourceParamRes.Select(DataSourceSelectArguments.Empty);

            if (myDataView.Table.Rows.Count > 0)
            {
                _lineDefID = Convert.ToInt32(myDataView.Table.Rows[0].ItemArray[0]);
                Session["lineDefID"] = _lineDefID;
                if (Convert.ToInt32(myDataView.Table.Rows[0].ItemArray[1]) == 0)
                {
                    txtMaxLine.Text = "1";
                }
                else
                {
                    txtMaxLine.Text = Convert.ToString(myDataView.Table.Rows[0].ItemArray[1]);
                }
                txtMaxCharPerLine.Text = Convert.ToString(myDataView.Table.Rows[0].ItemArray[2]);

                _maxLine = Convert.ToInt32(txtMaxLine.Text);
                _maxCharPerLine = Convert.ToInt32(txtMaxCharPerLine.Text);

                foreach (System.Web.UI.Control myControl in this.View2.Controls)
                {
                    if (myControl.GetType().ToString() == "System.Web.UI.WebControls.TextBox")
                    {
                        System.Web.UI.WebControls.TextBox myTextBox = (System.Web.UI.WebControls.TextBox)myControl;
                        if (myTextBox.AccessKey != "")
                        {
                            myTextBox.MaxLength = _maxCharPerLine;
                            if (Convert.ToInt32(int.Parse(myTextBox.AccessKey, System.Globalization.NumberStyles.HexNumber)) >= _maxLine)
                            {
                                myTextBox.Enabled = false;
                            }
                            else
                            {
                                myTextBox.Enabled = true;
                            }
                            if (Convert.ToInt32(int.Parse(myTextBox.AccessKey, System.Globalization.NumberStyles.HexNumber)) == 0)
                            {
                                myTextBox.Focus();
                            }
                        }
                    }
                }

            }
        }
        catch
        {
            //int i = 0;
        }

    }

    protected void dpDownResource_DataBound(object sender, EventArgs e)
    {
        SearchResource("TXT");
        dpDownResource_SelectedIndexChanged(sender, e);
    }
    protected void btnClear_Click(object sender, EventArgs e)
    {
        _maxLine = Convert.ToInt32(txtMaxLine.Text);
        lblError.Text = "";
        txtID.Text = "";
        //lblItemsFound.Text = "";
        foreach (System.Web.UI.Control myControl in this.View2.Controls)
        {
            if (myControl.GetType().ToString() == "System.Web.UI.WebControls.TextBox")
            {
                System.Web.UI.WebControls.TextBox myTextBox = (System.Web.UI.WebControls.TextBox)myControl;
                if (myTextBox.AccessKey != "")
                {
                    myTextBox.Text = "";
                    myTextBox.MaxLength = _maxCharPerLine;

                    if (Convert.ToInt32(int.Parse(myTextBox.AccessKey, System.Globalization.NumberStyles.HexNumber)) >= _maxLine)
                    {
                        myTextBox.Enabled = false;
                    }
                    else
                    {
                        myTextBox.Enabled = true;
                    }
                    if (Convert.ToInt32(int.Parse(myTextBox.AccessKey, System.Globalization.NumberStyles.HexNumber)) == 0)
                    {
                        myTextBox.Focus();
                    }
                }
            }
        }

    }
    protected void btnInsert_Click(object sender, EventArgs e)
    {
        string result = "";

        int nIndex = 0;
        int textualDataInfoID = 0;
        int rowsInserted = 0;

        _maxLine = Convert.ToInt32(txtMaxLine.Text);

        while (nIndex < _maxLine)
        {
            foreach (System.Web.UI.Control myControl in this.View2.Controls)
            {
                if (myControl.GetType().ToString() == "System.Web.UI.WebControls.TextBox")
                {
                    System.Web.UI.WebControls.TextBox myTextBox = (System.Web.UI.WebControls.TextBox)myControl;
                    if (myTextBox.AccessKey != "")
                    {

                        if (Convert.ToInt32(int.Parse(myTextBox.AccessKey, System.Globalization.NumberStyles.HexNumber)) == nIndex)
                        {
                            result = result + myTextBox.Text + "\r\n";

                        }
                    }
                }
            }
            nIndex += 1;

        }
        if (result != "")
        {
            result = result.Substring(0, result.Length - 2);
        }

        if (Session["UserID"] != null)
        {
            //Response.Write(Convert.ToString((int)Session["UserID"]));
            _userID = Convert.ToInt32(Session["UserID"]);

            SqlDataSourceTextualDataInfo.InsertParameters.Clear();
            SqlDataSourceTextualDataInfo.InsertParameters.Add("type", "1");
            SqlDataSourceTextualDataInfo.InsertParameters.Add("deleted", "0");
            SqlDataSourceTextualDataInfo.InsertParameters.Add("userID", _userID.ToString());
            SqlDataSourceTextualDataInfo.InsertParameters.Add("numero", "0");

            try
            {
                rowsInserted = SqlDataSourceTextualDataInfo.Insert();

                if (rowsInserted == 1)
                {
                    System.Data.DataView myDataView = (System.Data.DataView)SqlDataSourceTextualDataInfo.Select(DataSourceSelectArguments.Empty);

                    if (myDataView.Table.Rows.Count == 1)
                    {
                        //Session.Add("UserID", myDataView.Table.Rows[0].ItemArray[0]);
                        textualDataInfoID = Convert.ToInt32(myDataView.Table.Rows[0].ItemArray[0]);
                        _lineDefID = Convert.ToInt32(Session["lineDefID"]);

                        SqlDataSourceTextualData.InsertParameters.Clear();
                        SqlDataSourceTextualData.InsertParameters.Add("textualDataInfoID", textualDataInfoID.ToString());
                        SqlDataSourceTextualData.InsertParameters.Add("lineDefID", _lineDefID.ToString());
                        SqlDataSourceTextualData.InsertParameters.Add("languageID", Convert.ToString(25));
                        SqlDataSourceTextualData.InsertParameters.Add("status", "1");
                        SqlDataSourceTextualData.InsertParameters.Add("data", result);
                        SqlDataSourceTextualData.InsertParameters.Add("userID", _userID.ToString());

                        try
                        {
                            rowsInserted = SqlDataSourceTextualData.Insert();

                            if (rowsInserted == 1)
                            {
                                txtID.Text = textualDataInfoID.ToString();
                            }
                        }
                        catch (System.InvalidOperationException exc)
                        {
                            lblError.Text = exc.Message;
                        }
                    }

                }
            }
            catch (System.Data.OleDb.OleDbException exc)
            {
                lblError.Text = exc.Message;
            }
        }

    }

    private void SetEnglish()
    {
        for (int i = 0; i < dpDownLanguage.Items.Count; i++)
        {
            if (Convert.ToInt32(dpDownLanguage.Items[i].Value) == 25)
            {
                dpDownLanguage.SelectedIndex = i;
                break;
            }
        }
    }

    protected void dpDownLanguage_DataBound(object sender, EventArgs e)
    {
        SetEnglish();

    }
    protected void SqlDataSourceSearch_Selected(object sender, SqlDataSourceStatusEventArgs e)
    {
        //lblItemsFound.Text = e.AffectedRows.ToString() + " item(s) found";
    }

    private void Search()
    {
        if (dpDownRessource.SelectedValue != "")
            //&& txtStringToSearch.Text != "")
        {
            OleDbConnection cn = new OleDbConnection(ConfigurationManager.ConnectionStrings["WTMSConnectionString"].ToString());
            OleDbCommand cmd = new OleDbCommand();

            //string ordre = "SELECT TextualData.textualDataInfoID, ResourceDef.name, TextualData.data FROM ((TextualData INNER JOIN LineDef ON TextualData.lineDefID = LineDef.lineDefID) INNER JOIN ResourceDef ON LineDef.resDefID = ResourceDef.resDefID) WHERE (TextualData.languageID = ? AND (TextualData.data LIKE '%' + ? + '%'))";
            string ordre = "SELECT TextualData.textualDataInfoID, ResourceDef.name, TextualData.data FROM ((TextualData INNER JOIN LineDef ON TextualData.lineDefID = LineDef.lineDefID) INNER JOIN ResourceDef ON LineDef.resDefID = ResourceDef.resDefID) WHERE ((TextualData.languageID = ?) and (";

            cmd.Connection = cn;

            cmd.Parameters.Add("1", OleDbType.VarChar);
            cmd.Parameters["1"].Value = dpDownLanguage.SelectedValue;
            //cmd.Parameters.Add("2", OleDbType.VarChar);
            //cmd.Parameters["2"].Value = "error%bit";// txtStringToSearch.Text.Trim();

            string paramValue = string.Empty;

            int i = 4;
            int searchOption = Convert.ToInt32( ViewState["SearchOption"]);
            if (searchOption == 0)
            {
                ordre += "(TextualData.data LIKE '%'+ ? +'%')))";
                cmd.Parameters.Add("2", OleDbType.VarChar);
                cmd.Parameters["2"].Value = txtStringToSearch.Text.Trim();
            }
            else
            {
                foreach (string s in txtStringToSearch.Text.Trim().Split(" ".ToCharArray(), StringSplitOptions.RemoveEmptyEntries))
                {
                    ordre += "(TextualData.data LIKE '%'+ ? + '%') or ";
                    cmd.Parameters.Add(i.ToString(), OleDbType.VarChar);
                    cmd.Parameters[i.ToString()].Value = s;
                    i++;
                }
                ordre += "(TextualData.data LIKE '%'+ ? +'%')))";
                cmd.Parameters.Add("2", OleDbType.VarChar);
                cmd.Parameters["2"].Value = txtStringToSearch.Text.Trim();
            }

            if (dpDownRessource.SelectedValue != "-1")
            {
                ordre += " and ResourceDef.resDefID = ? ";
                cmd.Parameters.Add("3", OleDbType.Integer);
                cmd.Parameters["3"].Value = dpDownRessource.SelectedValue;
            }

            if (ViewState["Order"] != null)
            {
                ordre += "order by " + ViewState["Order"];
            }

            cmd.CommandText = ordre;


            OleDbDataAdapter da = new OleDbDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);
            lblItemsFound.Visible = true;
            lblItemsFound.Text = dt.Rows.Count.ToString() + " item(s) found";
        }
    }

    private void AfficheResult(DataTable dt)
    {
        //tblResultSearch.Rows.Clear();
        for (int i = 0; i < tblResultSearch.Rows.Count; i++)
        {

            if (tblResultSearch.Rows[i].ID != "entete")
            {
                tblResultSearch.Rows.Remove(tblResultSearch.Rows[i]);
                i--;
            }
        }
        if (dt != null)
        {

            tblResultSearch.Visible = dt.Rows.Count > 0 ? true : false;
            if (dt.Rows.Count > 0)
            {
                //tblResultSearch.Rows.Clear();
                HtmlTableRow row;
                HtmlTableCell cellTextID;
                HtmlTableCell cellType;
                HtmlTableCell cellText;

                _itemsPerPage = Convert.ToInt32(dpDownItemPerPage.SelectedItem.Text);
                int pageToShow = Convert.ToInt32(ViewState["Page"]);
                int max = _itemsPerPage * pageToShow < dt.Rows.Count ? _itemsPerPage * pageToShow : dt.Rows.Count;
                for (int i = 0 + (pageToShow - 1) * _itemsPerPage; i < max; i++)
                {
                    row = new HtmlTableRow();
                    cellText = new HtmlTableCell();
                    cellTextID = new HtmlTableCell();
                    cellType = new HtmlTableCell();

                    cellTextID.InnerText = dt.Rows[i][0].ToString();
                    cellTextID.Align = "center";
                    cellTextID.Attributes["style"] = "border-right:1px solid #CCCCCC;border-top:1px solid #CCCCCC;";
                    cellType.InnerText = dt.Rows[i][1].ToString();
                    cellType.Align = "center";
                    cellType.Attributes["style"] = "border-right:1px solid #CCCCCC;border-top:1px solid #CCCCCC;";
                    cellText.InnerHtml = dt.Rows[i][2].ToString().Replace("\n", "<BR>");
                    cellText.Align = "left";
                    cellText.Attributes["style"] = "border-top:1px solid #CCCCCC;";

                    row.Controls.Add(cellTextID);
                    row.Controls.Add(cellType);
                    row.Controls.Add(cellText);

                    if (i % 2 == 1)
                        row.BgColor = "#C0FFFF";

                    tblResultSearch.Rows.Add(row);
                }
            }
        }
    }
    private void AffichePager(DataTable dt)
    {

        if (dt != null)
        {
            int nbItems = dt.Rows.Count;
            int nbPages = nbItems / _itemsPerPage + 1;

            int serie = Convert.ToInt32(ViewState["Serie"]);
            
            LinkButton lk = null;

            cellLink.Controls.Clear();
            nbPages = nbPages > 10 ? 10 : nbPages;
            if (nbPages > 1)
            {
                if (serie > 1)
                {
                    lk = new LinkButton();
                    lk.ID = "previousSerie";
                    lk.Attributes["style"] = "padding-left:5px;padding-right:5px";
                    lk.Text = "...";
                    lk.CommandName = "PreviousSerie";
                    lk.Command += new CommandEventHandler(lk_Command);
                    cellLink.Controls.Add(lk);
                }
                for (int i = 1 + (serie - 1) * 10; i <= (serie - 1) * 10 + nbPages; i++)
                {
                    lk = new LinkButton();
                    lk.ID = i.ToString();
                    lk.Attributes["style"] = "padding-left:5px;padding-right:5px";
                    lk.Text = i.ToString();
                    lk.CommandArgument = i.ToString();
                    lk.CommandName = "Page";
                    lk.Command += new CommandEventHandler(lk_Command);
                    if (ViewState["Page"].ToString() == i.ToString())
                        lk.Attributes["style"] = "padding-left:5px;padding-right:5px;color:#FF0000;";
                    cellLink.Controls.Add(lk);
                }
                if (nbPages == 10)
                {
                    lk = new LinkButton();
                    lk.ID = "nextSerie";
                    lk.Attributes["style"] = "padding-left:5px;padding-right:5px";
                    lk.Text = "...";
                    lk.CommandName = "NextSerie";
                    lk.Command += new CommandEventHandler(lk_Command);
                    cellLink.Controls.Add(lk);
                }
            }
            //row.Cells.Add(cell);
            //tblResultSearch.Rows.Add(row);
        }
    }

    protected void lk_Command(object sender, CommandEventArgs e)
    {
        if (e.CommandName == "Page")
        {
            ViewState["Page"] = e.CommandArgument;
        }
        else if (e.CommandName == "NextSerie")
        {
            int serie = Convert.ToInt32(ViewState["Serie"]);
            ViewState["Serie"] = serie + 1;
            ViewState["Page"] = serie * 10 + 1;
        }
        else if (e.CommandName == "PreviousSerie")
        {
            int serie = Convert.ToInt32(ViewState["Serie"]);
            ViewState["Serie"] = serie - 1;
            ViewState["Page"] = (serie -2) * 10 + 1;
        }
        AfficheResult(dt);
        AffichePager(dt);
    }

    protected void Entete_Command(object sender, CommandEventArgs e)
    {
        ViewState["Order"] = e.CommandName;
        ViewState["Serie"] = 1;
        ViewState["Page"] = 1;
        Search();
        AfficheResult(dt);
        AffichePager(dt);
    }
    protected void dpDownSearchOption_SelectedIndexChanged(object sender, EventArgs e)
    {
        ViewState["Order"] = "TextualData.textualDataInfoID";
        ViewState["SearchOption"] = dpDownSearchOption.SelectedIndex;
        ViewState["Serie"] = 1;
        ViewState["Page"] = 1;
        Search();
        AfficheResult(dt);
        AffichePager(dt);        
    }
}
