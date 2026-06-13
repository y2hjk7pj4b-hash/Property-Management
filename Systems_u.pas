unit Systems_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.jpeg,
  Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.WinXCtrls, Vcl.Buttons, System.ImageList,
  Vcl.ImgList, Data.DB, Vcl.Grids, Vcl.DBGrids, Vcl.DBCtrls;

type
  TSystems_u = class(TForm)
    pgcProperties: TPageControl;
    tbsHome: TTabSheet;
    lblText1: TLabel;
    lblText2: TLabel;
    lblText3: TLabel;
    tbsBuy: TTabSheet;
    tbsRent: TTabSheet;
    tbsAgents: TTabSheet;
    tbsAccount: TTabSheet;
    imgAccount: TImage;
    lblAccountpage: TLabel;
    bitbtnExit: TBitBtn;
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
    bitbtnUpdate: TBitBtn;
    BitBtnBack: TBitBtn;
    mcBookings: TMonthCalendar;
    gpbBookings: TGroupBox;
    lblBookings: TLabel;
    edtProperty: TEdit;
    lbltext5: TLabel;
    edtDate: TEdit;
    lblText6: TLabel;
    slbImages: TScrollBox;
    img1: TImage;
    pnlExit:TPanel;
    pnlAccount:TPanel;
    pnlRent:TPanel;
    pnlAgents:TPanel;
    pnlBuy1:TPanel;
    pnlBuy:TPanel;
    pnl2:TPanel;
    memDescription:TMemo;
    memDescription2:TMemo;
    memDescription3:TMemo;
    gpbOption:TRadiogroup;
    chkCash:TCheckbox;
    chkCard:TCheckbox;
    pnlBack: TPanel;
    RadioGroup1: TRadioGroup;
    GroupBox1: TGroupBox;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    RadioGroup2: TRadioGroup;
    GroupBox2: TGroupBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    Panel2: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    cmbBanks: TComboBox;
    Label9: TLabel;
    GroupBox3: TGroupBox;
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
    procedure lblAccountClick(Sender: TObject);
    procedure lblBuyClick(Sender: TObject);
    procedure lblRentClick(Sender: TObject);
    procedure lblAgentsClick(Sender: TObject);
    procedure pnlAccountClick(Sender: TObject);
    procedure pnlBuy1Click(Sender: TObject);
    procedure pnlRentClick(Sender: TObject);
    procedure pnlAgentsClick(Sender: TObject);
    procedure pnlExitClick(Sender: TObject);
    procedure pnlBackClick(Sender: TObject);
    procedure tbsAccountEnter(Sender: TObject);
    procedure tbsAccountShow(Sender: TObject);
    procedure btbtnClose2Click(Sender: TObject);
    procedure btbtnExit2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure dbgAgenciesCellClick(Column: TColumn);
    procedure btbtnExitClick(Sender: TObject);
  private
    { Private declarations }

  public
    { Public declarations }
  end;

var
  Systems_u: TSystems_u;

implementation
uses
Login_u, dmGrandeurs_u;
{$R *.dfm}

procedure TSystems_u.lblAgentsClick(Sender: TObject);
begin
tbsAgents.Show;
end;

procedure TSystems_u.lblBuyClick(Sender: TObject);
begin
tbsbuy.Show;
end;

procedure TSystems_u.btbtnClose2Click(Sender: TObject);
begin
tbsHome.Show;
end;

procedure TSystems_u.btbtnExit2Click(Sender: TObject);
begin
application.Terminate;
end;

procedure TSystems_u.btbtnExitClick(Sender: TObject);
begin
application.terminate;
end;

procedure TSystems_u.dbgAgenciesCellClick(Column: TColumn);
begin
 gpbAgencies.show;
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

procedure TSystems_u.FormActivate(Sender: TObject);
begin
pgcProperties.ActivePage:= tbsHome;
gpbAgencies.hide;
end;

procedure TSystems_u.lblAccountClick(Sender: TObject);
begin
tbsHome.Show;
end;

procedure TSystems_u.lblRentClick(Sender: TObject);
begin
tbsrent.Show;
end;

procedure TSystems_u.pnlBackClick(Sender: TObject);
begin
 frmLogin_u.show;
 frmproperties_u.Close;
end;

procedure TSystems_u.pnlAccountClick(Sender: TObject);
begin
tbsAccount.Show;
end;

procedure TSystems_u.pnlAgentsClick(Sender: TObject);
begin
tbsAgents.show;
end;

procedure TSystems_u.pnlBuy1Click(Sender: TObject);
begin
tbsBuy.Show;
end;

procedure TSystems_u.pnlExitClick(Sender: TObject);
begin
application.Terminate;
end;

procedure TSystems_u.pnlRentClick(Sender: TObject);
begin
tbsRent.Show;
end;

procedure TSystems_u.tbsAccountEnter(Sender: TObject);
begin
 with dmGrandeurs do
 begin
   if (tblUsers.Locate('Username',frmLogin_u.edtUsername.text,[])) then
   begin
   edtUsername.text:=dmGrandeurs.tblUsers['Username'];
   edtuserSurname.text:=dmGrandeurs.tblUsers['Surname'];
   edtPassword.text:=dmGrandeurs.tblUsers['Password'];
   edtEmail.text:=dmGrandeurs.tblUsers['Email'];
   edtUserID.text:=dmGrandeurs.tblUsers['User_ID'];
   edtPhoneNo.text:=dmGrandeurs.tblUsers['Mobile_Number'];
   end;
 end;
end;
procedure TSystems_u.tbsAccountShow(Sender: TObject);
begin
with dmGrandeurs do
 begin
   if (tblUsers.Locate('Username',frmLogin_u.edtUsername.text,[])) then
   begin
   edtUsername.text:=dmGrandeurs.tblUsers['Username'];
   edtuserSurname.text:=dmGrandeurs.tblUsers['Surname'];
   edtPassword.text:=dmGrandeurs.tblUsers['Password'];
   edtEmail.text:=dmGrandeurs.tblUsers['Email'];
   edtUserID.text:=dmGrandeurs.tblUsers['User_ID'];
   edtPhoneNo.text:=dmGrandeurs.tblUsers['Mobile_Number'];
   end;
 end;
end;

end.
