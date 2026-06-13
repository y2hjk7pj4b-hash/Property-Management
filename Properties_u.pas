unit Properties_u;
//Xihlovo Makondo
interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.jpeg,
  Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.WinXCtrls, Vcl.Buttons, System.ImageList,
  Vcl.ImgList, Data.DB, Vcl.Grids, Vcl.DBGrids, Vcl.DBCtrls,clsDiscount_u,Math,
  Vcl.Samples.Calendar;

type
  Tfrmproperties_u = class(TForm)
    pgcProperties: TPageControl;
    tbsHome: TTabSheet;
    lblText1: TLabel;
    lblText2: TLabel;
    lblText3: TLabel;
    tbsBuy: TTabSheet;
    tbsAgents: TTabSheet;
    tbsAccount: TTabSheet;
    imgAccount: TImage;
    lblAccountpage: TLabel;
    BitBtnDelete: TBitBtn;
    gpbAccount: TGroupBox;
    lblUsername: TLabel;
    edtUsername: TEdit;
    lblSurname: TLabel;
    edtUserSurname: TEdit;
    lblUserID: TLabel;
    edtUserID: TEdit;
    lblPhoneNo: TLabel;
    edtPhoneNo: TEdit;
    edtEmail: TEdit;
    lblEmail: TLabel;
    edtpassword: TEdit;
    lblPassword: TLabel;
    pnlExit:TPanel;
    pnlAccount:TPanel;
    pnlAgents:TPanel;
    pnlBuy1:TPanel;
    chkCash:TCheckbox;
    chkCard:TCheckbox;
    pnlBack: TPanel;
    cmbBanks: TComboBox;
    Label9: TLabel;
    dbgAgencies: TDBGrid;
    gpbAgencies: TGroupBox;
    NvgAgencies: TDBNavigator;
    lblAgency: TLabel;
    sbxSearch: TSearchBox;
    lblSearch: TLabel;
    lblAgencyLicence: TLabel;
    Label5: TLabel;
    lblLicence: TLabel;
    Label4: TLabel;
    lblContactNo: TLabel;
    bitbtnUpdate: TBitBtn;
    Label20: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    lblName:TLabel;
    lblpropertyname:TLabel;
    dtpPurchase: TDateTimePicker;
    tbsPayment:TTabsheet;
    Label1: TLabel;
    lblAgencyName: TLabel;
    Label2: TLabel;
    lblGender: TLabel;
    Panel1: TPanel;
    pnlBack3: TPanel;
    pnlBuy: TPanel;
    imgHouse: TImage;
    lblname1: TLabel;
    lblDescription: TLabel;
    lblAgency1: TLabel;
    lblPrice: TLabel;
    pnl3: TPanel;
    dbgProperties: TDBGrid;
    pnlFinalize: TPanel;
    Memdescription: TMemo;
    pnlExit5: TPanel;
    pnlBack4: TPanel;
    Label6: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    edtAccountNumber:TEdit;
    edtDiscount: TEdit;
    lblDiscount: TLabel;
    lblTotalAmount: TLabel;
    edtTotal: TEdit;
    GroupBox1: TGroupBox;
    edtCost: TEdit;
    Label11: TLabel;
    pnlPurchase:TPanel;
    btnSort: TButton;
    tbsReceipt: TTabSheet;
    imgBackground2: TImage;
    gpbReciept: TGroupBox;
    Label13: TLabel;
    Label17: TLabel;
    gpbappointment: TGroupBox;
    pnlbook: TPanel;
    lblUsername1: TLabel;
    lblPropertyName1: TLabel;
    lblAgencyName1: TLabel;
    lblBank1: TLabel;
    lblPrice1: TLabel;
    imgHouse1: TImage;
    Panel2: TPanel;
    pnlExit3: TPanel;
    pnlBack5: TPanel;
    Label21: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    lblDate: TLabel;
    sbxSearchhouse: TSearchBox;
    btnSearch: TButton;
    pnlCheaper: TPanel;
    Panel3: TPanel;
    lblPrice2: TLabel;
    lblTotalPrice: TLabel;
    pnlrefresh: TPanel;
    dtpAppointment: TDateTimePicker;
    procedure lblAccountClick(Sender: TObject);
    procedure lblBuyClick(Sender: TObject);
    procedure lblAgentsClick(Sender: TObject);
    procedure pnlBuy1Click(Sender: TObject);
    procedure pnlAgentsClick(Sender: TObject);
    procedure pnlExitClick(Sender: TObject);
    procedure pnlBackClick(Sender: TObject);
    procedure btbtnClose2Click(Sender: TObject);
    procedure btbtnExit2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure dbgAgenciesCellClick(Column: TColumn);
    procedure btbtnExitClick(Sender: TObject);
    procedure sbxSearchInvokeSearch(Sender: TObject);
    procedure NvgAgenciesClick(Sender: TObject; Button: TNavigateBtn);
    procedure lblSearchClick(Sender: TObject);
    procedure pnlExit1Click(Sender: TObject);
    procedure pnlBack1Click(Sender: TObject);
    procedure bitbtnUpdateClick(Sender: TObject);
    procedure BitBtnDeleteClick(Sender: TObject);
    procedure dbgPropertiesCellClick(Column: TColumn);
    procedure pnlFinalizeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tbsAccountShow(Sender: TObject);
    procedure pnlAccountClick(Sender: TObject);
    procedure Panel1Click(Sender: TObject);
    procedure pnlBack3Click(Sender: TObject);
    procedure pnlExit5Click(Sender: TObject);
    procedure pnlBack4Click(Sender: TObject);
    procedure tbsPaymentShow(Sender: TObject);
    procedure pnlPurchaseClick(Sender: TObject);
    procedure chkCashClick(Sender: TObject);
    procedure pnlBack2Click(Sender: TObject);
    procedure chkCardClick(Sender: TObject);
    procedure edtAccountNumberClick(Sender: TObject);
    procedure sbxSearchChange(Sender: TObject);
    procedure btnSortClick(Sender: TObject);
    procedure pnlbookClick(Sender: TObject);
    procedure tbsReceiptShow(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure pnlCheaperClick(Sender: TObject);
    procedure Panel3Click(Sender: TObject);
    procedure pnlrefreshClick(Sender: TObject);
    procedure dtpAppointmentChange(Sender: TObject);
    procedure tbsBuyShow(Sender: TObject);
    procedure edtPhoneNoKeyPress(Sender: TObject; var Key: Char);
    procedure edtUserSurnameKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
objDiscount: TDiscount;
  public
    { Public declarations }
  end;

var
  frmproperties_u: Tfrmproperties_u;
  sArrBanks:Array [1..4] of string = ('Capitec','FNB','Nedbank','ABSA');  // Array that contains the 4 banks
implementation
uses
Login_u, dmGrandeurs_u;
{$R *.dfm}

procedure Tfrmproperties_u.lblAgentsClick(Sender: TObject);
begin
tbsAgents.Show; // Displays the agency tabsheets
end;

procedure Tfrmproperties_u.lblBuyClick(Sender: TObject);
begin
tbsbuy.Show;
end;

procedure Tfrmproperties_u.lblSearchClick(Sender: TObject);
begin
gpbAgencies.show;
//Displays the information of the agency that was searched on the search box by clicking the search label
if assigned(dbgagencies.DataSource) and Assigned(dbgagencies.DataSource.DataSet) then
  begin
if not dbgagencies.DataSource.DataSet.isEmpty then
  begin
  lblAgency.caption:=dbgagencies.datasource.DataSet.FieldByName('Agency_Name').AsString;
  lblLicence.caption:=dbgagencies.datasource.DataSet.FieldByName('Agency_Licence').AsString;
  lblContactNo.caption:=dbgagencies.datasource.DataSet.FieldByName('Cust_Service_No').AsString;
  end;
  end;
end;

procedure Tfrmproperties_u.NvgAgenciesClick(Sender: TObject;
  Button: TNavigateBtn);
begin
 gpbAgencies.show;
 //Displays the information of the agency that was searched on the search box by navigating
if assigned(dbgagencies.DataSource) and Assigned(dbgagencies.DataSource.DataSet) then
  begin
if not dbgagencies.DataSource.DataSet.isEmpty then
  begin
  lblAgency.caption:=dbgagencies.datasource.DataSet.FieldByName('Agency_Name').AsString;
  lblLicence.caption:=dbgagencies.datasource.DataSet.FieldByName('Agency_Licence').AsString;
  lblContactNo.caption:=dbgagencies.datasource.DataSet.FieldByName('Cust_Service_No').AsString;
  end;
  end;
end;

procedure Tfrmproperties_u.Panel1Click(Sender: TObject);
begin
Application.Terminate;
end;

procedure Tfrmproperties_u.Panel3Click(Sender: TObject);
begin
//Display the maximum/highest amount.
with dmGrandeurs do
 begin
 qryProperties.close;
 qryProperties.sql.clear;
 qryProperties.SQL.Text:='SELECT MAX(Property_Price) AS Expensive_Home FROM tblProperties';
 qryProperties.Open;
 lblPrice2.caption:= Floattostrf(qryProperties['Expensive_Home'],ffCurrency,10,2);
 lblTotalPrice.visible:=true;
 lblPrice2.Visible:=true;
 end;
end;

procedure Tfrmproperties_u.BitBtnDeleteClick(Sender: TObject);
begin
with dmGrandeurs do
 begin
 //This use of a query deletes the account of the user if they wish to delete their account
 qryUsers.close;
 qryUsers.SQL.Clear;
 qryUsers.SQL.Text:='DELETE from tblUsers where Username ='+quotedstr(edtUsername.text)+' AND User_ID ='+quotedstr(edtUserID.text);
 qryUsers.ExecSQL;
 Showmessage('Thank you for being part of the Grandeur Family. Hope to help you find your next home. Goodbye');
 end;

 // Closes the properties_u form and opens the main form of the login page
 FrmProperties_u.Close;
 frmLogin_u.Show;
 frmLogin_u.edtUsername.text:='';
 frmLogin_u.edtpassword.text:='';
end;

procedure Tfrmproperties_u.bitbtnUpdateClick(Sender: TObject);
begin
with dmGrandeurs do
 begin
 tblUsers.Open;
 tblUsers.first;
   // Looks for the record with the Username on the username edit box to ensure that the right record is being edited
  if (tblUsers.Locate('Username',Frmlogin_u.edtUsername.text,[])) then
     begin
     tblUsers.Edit;
     tblUsers['Username']:=edtUsername.text;
     tblUsers['Password']:=edtPassword.text;
     tblUsers['Surname']:=edtUserSurname.text;
     tblUsers['Email']:=edtEmail.text;
     tblUsers['Mobile_Number']:=edtPhoneNo.text;
     tblUsers.Post;
     end;
     Showmessage('Succesfully Updated');
 end;
end;

procedure Tfrmproperties_u.btbtnClose2Click(Sender: TObject);
begin
tbsHome.Show;  // Displays the home tabsheet
end;

procedure Tfrmproperties_u.btbtnExit2Click(Sender: TObject);
begin
application.Terminate;     //Terminates the program
end;

procedure Tfrmproperties_u.btbtnExitClick(Sender: TObject);
begin
application.terminate;
end;

procedure Tfrmproperties_u.btnSearchClick(Sender: TObject);
begin
with dmGrandeurs do
 begin
 qryProperties.close;
 qryProperties.sql.clear;
 qryProperties.SQL.Text := 'SELECT * FROM tblProperties WHERE Property_Name LIKE '+quotedstr('%'+sbxSearchHouse.text+'%');
 qryProperties.Open;
 end;
end;

procedure Tfrmproperties_u.btnSortClick(Sender: TObject);
begin
with dmGrandeurs do
 begin
   qryAgencies.close;
   qryAgencies.sql.clear;
   qryAgencies.sql.add('Select * from tblAgencies order by  Agency_Name ASC');
   qryAgencies.open;
 end;
end;

procedure Tfrmproperties_u.chkCardClick(Sender: TObject);
var
sPropertyName:string;
rAmount:real;
bCash:boolean;
begin
 ChkCash.Checked:=False;
 edtDiscount.Text:='No discount'; // displays if the user clicks the card check box
 bCash:=chkCash.Checked;
 pnlPurchase.enabled:=true;
 sPropertyName:=lblpropertyname.Caption;

 With dmGrandeurs do
 begin
   tblProperties.Open;
   tblProperties.First;
   while not tblproperties.eof do
  begin
    if tblProperties['Property_Name']=sPropertyname then
     begin
     //Instantiates the object and uses the class to determine if the user qualifies for a discount
       rAmount:=tblProperties.FieldByName('Property_Price').AsFloat;
       ObjDiscount:= tDiscount.create(rAmount,bCash);
       objdiscount.GetisCash;
       edtTotal.text:=Floattostr(objDiscount.getDiscount);
       objdiscount.Free;
       break;
     end;
     tblproperties.Next;
   end;
 end;
end;

procedure Tfrmproperties_u.chkCashClick(Sender: TObject);
var
rAmount:real;
sPropertyname:string;
bCash:boolean;
begin
ChkCard.Checked:=False;
bCash:=chkCash.Checked;
pnlPurchase.enabled:=True;
sPropertyName:=lblpropertyname.Caption;

With dmGrandeurs do
 begin
   tblProperties.Open;
   tblProperties.First;
   while not tblproperties.eof do
  begin
 //The use of the class to calculate the discount amount given to customers that pay in cash
    if tblProperties['Property_Name']=sPropertyname then
     begin
       rAmount:=tblProperties.FieldByName('Property_Price').AsFloat; // The price of a house is assigned to rAmount
       ObjDiscount:= tDiscount.create(rAmount,bCash);  // The Objdiscount class is instatiated
       objdiscount.GetisCash;  // Fetches the Price amount from rAmount
       edtDiscount.Text:='10% discount';     // Displays on the edit box only if the customer clicks the Cash Check box
       edtTotal.text:=Floattostr(objDiscount.getDiscount);  // displays the discounted amount on the database
       objdiscount.Free;
       break;   // stops looking through the database once the wanted record is found
     end;
     tblproperties.Next;
   end;
 end;
end;

procedure Tfrmproperties_u.dbgAgenciesCellClick(Column: TColumn);
begin
 gpbAgencies.show; //Displays the group box on the Agency tabsheet
if assigned(dbgagencies.DataSource) and Assigned(dbgagencies.DataSource.DataSet) then
  begin
  if not dbgagencies.DataSource.DataSet.isEmpty then
  begin
  {Assigns the information from the database to the output components}
  lblAgency.caption:=dbgagencies.datasource.DataSet.FieldByName('Agency_Name').AsString;
  lblLicence.caption:=dbgagencies.datasource.DataSet.FieldByName('Agency_Licence').AsString;
  lblContactNo.caption:=dbgagencies.datasource.DataSet.FieldByName('Cust_Service_No').AsString;
  end;
  end;
end;

procedure Tfrmproperties_u.dbgPropertiesCellClick(Column: TColumn);
var
rPrice:real;
begin
 if assigned(dbgProperties.DataSource) and Assigned(dbgProperties.DataSource.DataSet) then
  begin
  if not dbgProperties.DataSource.DataSet.isEmpty then
   begin
   rPrice:=dbgProperties.datasource.DataSet.FieldByName('Property_Price').AsFloat;  //Assigning a Currency value from the database
   lblName1.caption:=dbgProperties.datasource.DataSet.FieldByName('Property_Name').AsString;
   lblPrice.caption:=floattostrf(rPrice,ffCurrency,10,2); // Displaying the Price of the house that the customer wishes to purchase
   lblAgency1.caption:=dbgProperties.datasource.DataSet.FieldByName('Agency').AsString;
   memdescription.text:=dbgProperties.datasource.DataSet.FieldByName('Property_Description').AsString;
     //Displays the different houses as the user scouts for the house they wish to purchase
    if lblName1.Caption='De Kleine Prince, Prince Alber' then
     begin
     imgHouse.Picture.LoadFromFile('AdobeStock_775180915_Preview.jpeg');
     end
     else
     if lblName1.Caption='Maison Cabrière – Boutique Hot' then
     begin
     imgHouse.Picture.LoadFromFile('AdobeStock_674240850_Preview.jpeg');
     end
     else
     if lblName1.Caption='Lemuria, Betty’s Bay' then
     begin
     imgHouse.Picture.LoadFromFile('AdobeStock_700624224_Preview.jpeg');
     end
     else
     if lblName1.Caption='Kyalami AH' then
     begin
     imgHouse.Picture.LoadFromFile('AdobeStock_709290617_Preview.jpeg');
     end
     else
     if lblName1.Caption='Kyalami De Klerk' then
     begin
     imgHouse.Picture.LoadFromFile('AdobeStock_748823147_Preview.jpeg');
     end
     else
     if lblName1.Caption='Waterfall mystic valley' then
     begin
     imgHouse.Picture.LoadFromFile('AdobeStock_755976811_Preview.jpeg');
     end
     else
     if lblName1.Caption='Vorna Valley' then
     begin
     imgHouse.Picture.LoadFromFile('AdobeStock_645900719_Preview.jpeg');
     end
     else
     if lblName1.Caption='VNorth Estate' then
     begin
     imgHouse.Picture.LoadFromFile('LuxHome.jpeg');
     end
     else
     if lblName1.Caption='Riversand' then
     begin
     imgHouse.Picture.LoadFromFile('AdobeStock_705099940_Preview.jpeg');
     end
     else
     if lblName1.Caption='Midrand high town estate' then
     begin
     imgHouse.Picture.LoadFromFile('AdobeStock_696525706_Preview.jpeg');
     end;
   end;
  end;
end;


procedure Tfrmproperties_u.dtpAppointmentChange(Sender: TObject);
var
dDate:tDate;
begin
dDate:=dtpAppointment.Date;
lblDate.Caption:= datetostr(dDate);
lblDate.Visible:=true;
end;

procedure Tfrmproperties_u.edtAccountNumberClick(Sender: TObject);
begin
edtAccountNumber.Color:=clWhite;
end;

procedure Tfrmproperties_u.edtPhoneNoKeyPress(Sender: TObject; var Key: Char);
begin
// The code prevents the user from inputting letters when enetering their Mobile Number
if not (key in['0'..'9',#8]) then
  begin
    key:=#0;
     Showmessage('No letters allowed in this field');
  end;
end;

procedure Tfrmproperties_u.edtUserSurnameKeyPress(Sender: TObject;
  var Key: Char);
begin
// The code prevents the user from inputting numbers when enetering their surname
if not (key in['A'..'Z','a'..'z',#8]) then
  begin
    key:=#0;
    Showmessage('No numbers allowed in this field');
  end;
end;

procedure Tfrmproperties_u.FormActivate(Sender: TObject);
var
i:integer;
begin
pgcProperties.ActivePage:= tbsHome;
gpbAgencies.hide;
lblDate.Visible:=false;
 for i := 1 to 4 do  // Loops through the array 4 times to display the 4 banks in the array
 begin
  cmbBanks.items.add(sArrBanks[i]);  // Array populates the Combobox with the different banks that the user wishes to use
 end;

 {As the account tabsheet is displayed the information of the user that logged in is displayed}
with dmGrandeurs do
 begin
   edtUsername.Enabled:=false; // Disables the username edit box because the user cannot change their username as the username field is the primary key
   edtUserID.Enabled:=false; //Restricts the change of the User ID
   if (tblUsers.Locate('Username',frmLogin_u.edtUsername.text,[])) then
   begin
   edtUsername.text:=dmGrandeurs.tblUsers['Username'];
   edtuserSurname.text:=dmGrandeurs.tblUsers['Surname'];
   edtPassword.text:=dmGrandeurs.tblUsers['Password'];
   edtEmail.text:=dmGrandeurs.tblUsers['Email'];
   edtUserID.text:=dmGrandeurs.tblUsers['User_ID'];
   edtPhoneNo.text:=dmGrandeurs.tblUsers['Mobile_Number'];
   lblGender.Caption:=dmGrandeurs.tblUsers['Gender'];
   end;
 end;

end;

procedure Tfrmproperties_u.FormShow(Sender: TObject);
begin
// Connects the database datasource dynamically
dbgAgencies.DataSource:=dmGrandeurs.dtsAgencies;
dbgProperties.DataSource:=dmGrandeurs.dtsProperties;
nvgAgencies.DataSource:=dmGrandeurs.dtsAgencies;
end;

procedure Tfrmproperties_u.lblAccountClick(Sender: TObject);
begin
tbsHome.Show;  //Displays the home tabsheets
end;

procedure Tfrmproperties_u.pnlBack1Click(Sender: TObject);
begin
tbsHome.show;
end;

procedure Tfrmproperties_u.pnlBack2Click(Sender: TObject);
begin
tbsHome.Show;
end;

procedure Tfrmproperties_u.pnlBack3Click(Sender: TObject);
begin
TbsHome.Show;
end;

procedure Tfrmproperties_u.pnlBack4Click(Sender: TObject);
begin
tbsHome.show;
end;

procedure Tfrmproperties_u.pnlBackClick(Sender: TObject);
begin
 frmLogin_u.show;
 frmproperties_u.Close; //Closes the Properties unit
end;

procedure Tfrmproperties_u.pnlbookClick(Sender: TObject);
var
sLine:string;
tfile:textfile;
dDate:tDate;
begin
// Validates if the user has chosen a date for their appointment to go view a house
if lblDate.Caption= 'Date' then
  begin
  Showmessage('Please select a date for your appointment');
  exit;
  end
  else
  begin
  //Creates a text file for the appointments made to go view a house
   assignfile(tFile,'Appointments.txt');
   if fileexists('Appointments.txt')= false then
   begin
   Rewrite(tFile);
   Writeln(tFile,lblUsername1.caption+', '+lblAgencyname1.caption+', '+lblPrice.caption+', '+lblBank1.caption+', '+lblpropertyname1.caption+', '+ lblDate.caption);
   end
    else
   if fileexists('Appointments.txt')= true then
    begin
    // Continues writing to the Appointments text file and saves the information on it
     append(tFile);
     Writeln(tFile,lblUsername1.caption+', '+lblAgencyname1.caption+', '+lblPrice.caption+', '+lblBank1.caption+', '+lblpropertyname1.caption+', '+ lblDate.caption);
    end;
    closefile(tFile);
    showmessage('Booking approved. Thank you for choosing Grandeur Homea.');
    tbsHome.Show;
  end;
end;

procedure Tfrmproperties_u.pnlAccountClick(Sender: TObject);
begin
tbsAccount.Show;
end;

procedure Tfrmproperties_u.pnlAgentsClick(Sender: TObject);
begin
tbsAgents.show;
end;

procedure Tfrmproperties_u.pnlBuy1Click(Sender: TObject);
begin
tbsBuy.Show; //Displays the buy tabsheet
end;

procedure Tfrmproperties_u.pnlCheaperClick(Sender: TObject);
begin
// Displays the minimum/lowest amount
with dmGrandeurs do
 begin
 qryProperties.close;
 qryProperties.sql.clear;
 qryProperties.SQL.Text:='SELECT MIN(Property_Price) AS Cheaper_Home FROM tblProperties';
 qryProperties.Open;
 lblPrice2.caption:= Floattostrf(qryProperties['Cheaper_Home'],ffCurrency,10,2);
 lblTotalPrice.visible:=true;
 lblPrice2.Visible:=true;
 end;
end;

procedure Tfrmproperties_u.pnlExit1Click(Sender: TObject);
begin
application.terminate;
end;

procedure Tfrmproperties_u.pnlExit5Click(Sender: TObject);
begin
Application.Terminate;
end;

procedure Tfrmproperties_u.pnlExitClick(Sender: TObject);
begin
application.Terminate;
end;

procedure Tfrmproperties_u.pnlFinalizeClick(Sender: TObject);
var
sAgencyName, sPropertyName:string;
begin
 sAgencyName:=lblAgency1.Caption;
 sPropertyName:=lblName1.Caption;
 // Ensures that the user chooses a house on the database and not the template
if (sPropertyName='Huang-Li Abode') or (sAgencyName='Agency') then
  begin
    Showmessage('Please choose a property to purchase');
  end
  else
tbsPayment.show; // displays the payment tabsheet
end;

procedure Tfrmproperties_u.pnlPurchaseClick(Sender: TObject);
var
sUsername,sPaymentid,sBank,sAccountNumber,sCustID,sPropertyName,sAgency:string;
rPrice:real;
dDate:Tdatetime;
bCash:Boolean;
begin
 with dmGrandeurs do
 begin
  while not tblPayments.eof do
  begin
  //Assigning the input information into the variables
  sPaymentid:='PN'+inttostr(Randomrange(1000,9001)); // Creates a payment ID that will be used as a primary key to identify the transaction
  sBank:=cmbBanks.Items.Text;
  sAccountNumber:=edtAccountNumber.text;
  sCustID:=edtUserID.Text;
  sUsername:=lblName.Caption;
  ddate:=dtpPurchase.DateTime;
  dDate:=now;// The purchase date is assigned as now to ensure that the payment was made the minute the customer clicks the purchase panel
  sPropertyName:=lblpropertyname.Caption;
  sAgency:=lblAgency1.caption;
  bCash:=chkCash.Checked;
  rPrice:=strtofloat(edtTotal.Text);


   tblPayments.Open;
   tblPayments.Insert;
   // Ensures that the user enters their bank account number
   if sAccountNumber <>'' then
    begin
     tblPayments['Account_Number']:=sAccountNumber;
    end
    else
    begin
      Showmessage('Please enter the account number present in front of your bank carc. Thank you');
      edtAccountNumber.setfocus; //Places the cursor on the account number edit box
      edtAccountNumber.Color:=clGray; //Changes the color of the edit box to help the customer locate where they left out
      exit;
    end;
    //Inserts the payment information into the payment table
   tblPayments['Bank']:=sBank;
   tblPayments['Payment_ID']:=sPaymentID;
   tblPayments['Cust_Name']:=sUsername;
   tblPayments['Cust_ID']:=sCustID;
   tblPayments['Day_Of_Purchase']:=dDate;
   tblPayments['Amount_Paid']:=rPrice;
   tblPayments['Property_Name']:=sPropertyName;
   tblPayments['Agency_Name']:=sAgency;
   tblPayments['Cash']:=bCash;
   tblPayments.Post;
   Showmessage('Thank you for choosing Grandeur Homes');
   tbsReceipt.Show;
   exit;
  end;
 end;
 end;

procedure Tfrmproperties_u.pnlrefreshClick(Sender: TObject);
begin
//selects all the records in the table and clears the search box
sbxSearchhouse.clear;
with dmGrandeurs do
 begin
 qryProperties.close;
 qryProperties.sql.clear;
 qryProperties.SQL.Text := 'SELECT * FROM tblProperties';
 qryProperties.Open;
 end;
end;

procedure Tfrmproperties_u.sbxSearchChange(Sender: TObject);
begin
  gpbAgencies.show;
 //   Searches for the entered information from the database, filters it and displays on the output components
 if assigned(dbgagencies.DataSource) and Assigned(dbgagencies.DataSource.DataSet) then
  begin
  if not dbgagencies.DataSource.DataSet.isEmpty then
   begin
  lblAgency.caption:=dbgagencies.datasource.DataSet.FieldByName('Agency_Name').AsString;
  lblLicence.caption:=dbgagencies.datasource.DataSet.FieldByName('Agency_Licence').AsString;
  lblContactNo.caption:=dbgagencies.datasource.DataSet.FieldByName('Cust_Service_No').AsString;
   end;
  end;
end;

procedure Tfrmproperties_u.sbxSearchInvokeSearch(Sender: TObject);
begin
 gpbAgencies.show;
 //   Searches for the entered information from the database, filters it and displays on the output components
 if assigned(dbgagencies.DataSource) and Assigned(dbgagencies.DataSource.DataSet) then
  begin
  if not dbgagencies.DataSource.DataSet.isEmpty then
   begin
  lblAgency.caption:=dbgagencies.datasource.DataSet.FieldByName('Agency_Name').AsString;
  lblLicence.caption:=dbgagencies.datasource.DataSet.FieldByName('Agency_Licence').AsString;
  lblContactNo.caption:=dbgagencies.datasource.DataSet.FieldByName('Cust_Service_No').AsString;
   end;
  end;
end;

procedure Tfrmproperties_u.tbsAccountShow(Sender: TObject);
begin
{As the account tabsheet is displayed the information of the user that logged in is displayed}
with dmGrandeurs do
 begin
   edtUsername.Enabled:=false; // Disables the username edit box because the user cannot change their username as the username field is the primary key
   edtUserID.Enabled:=false; //Restricts the change of the User ID
   if (tblUsers.Locate('Username',frmLogin_u.edtUsername.text,[])) then  //Locates a specific user with the same Username in the database
   begin
   edtUsername.text:=dmGrandeurs.tblUsers['Username'];
   edtuserSurname.text:=dmGrandeurs.tblUsers['Surname'];
   edtPassword.text:=dmGrandeurs.tblUsers['Password'];
   edtEmail.text:=dmGrandeurs.tblUsers['Email'];
   edtUserID.text:=dmGrandeurs.tblUsers['User_ID'];
   edtPhoneNo.text:=dmGrandeurs.tblUsers['Mobile_Number'];
   lblGender.Caption:=dmGrandeurs.tblUsers['Gender'];
   end;
 end;
end;

procedure Tfrmproperties_u.tbsBuyShow(Sender: TObject);
begin
lblTotalPrice.visible:=false;
lblPrice2.Visible:=false;
end;

procedure Tfrmproperties_u.tbsPaymentShow(Sender: TObject);
begin
//Assignung the information tht was displayed from the database to the tabsheet that handles payments
lblName.caption:=frmLogin_u.edtUsername.text;
lblpropertyname.caption:=lblName1.caption;
edtCost.text:=lblPrice.caption;
edtTotal.Text:=lblPrice.caption;
lblAgencyname.caption:=lblAgency1.caption;
edtTotal.Enabled:=false;
edtDiscount.Enabled:=false;
pnlPurchase.enabled:=false;
edtCost.Enabled:=false;
dtpPurchase.Enabled:=false;
end;

procedure Tfrmproperties_u.tbsReceiptShow(Sender: TObject);
begin
// Displays the user's information and the users receipt after purchasing a house
lblUsername1.Caption:=edtUsername.Text;
lblBank1.Caption:=cmbBanks.Text;
lblPrice.caption:=edtCost.Text;
lblPropertyname1.Caption:=lblPropertyname.Caption;
lblAgencyName1.Caption:=lblAgencyName.Caption;
ImgHouse1.Picture:=imgHouse.Picture;
end;

end.
