unit SignUp_u;
//Xihlovo Makondo
interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,Properties_u,
  Vcl.Imaging.jpeg, Vcl.ComCtrls,dmGrandeurs_u;

type
  TfrmSignUp_u = class(TForm)
    pgcRegister: TPagecontrol;
    tbsSignup:Ttabsheet;
    tbsRegisterAgency:Ttabsheet;
    pnlExit:TPanel;
    pnlExit1:TPanel;
    pnlBack1: TPanel;
    pnlBack: TPanel;
    pnlRegisterAgency:TPanel;
    pnlRegister:TPanel;
    imgSignUp: TImage;
    gpbSignUp: TGroupBox;
    edtUsername: TEdit;
    edtUserSurname: TEdit;
    edtpassword: TEdit;
    edtPhoneNo: TEdit;
    edtEmail: TEdit;
    edtUserID: TEdit;
    lblUsername: TLabel;
    lblSurname: TLabel;
    lblUserID: TLabel;
    lblPhoneNo: TLabel;
    lblEmail: TLabel;
    lblPassword: TLabel;
    lblText1: TLabel;
    lblText2: TLabel;
    lblsignup: TLabel;
    lbltext3: TLabel;
    lblgender: TLabel;
    edtAgencyName: TEdit;
    edtAgencyLicence:TEdit;
    edtCustServNo: TEdit;
    rgpGender: TRadioGroup;
    procedure lblsignupMouseEnter(Sender: TObject);
    procedure lblsignupMouseLeave(Sender: TObject);
    procedure lblsignupClick(Sender: TObject);
    procedure pnlRegisterAgencyClick(Sender: TObject);
    procedure pnlExit1Click(Sender: TObject);
    procedure pnlBackClick(Sender: TObject);
    procedure pnlBack1Click(Sender: TObject);
    procedure pnlExitClick(Sender: TObject);
    procedure edtUserSurnameKeyPress(Sender: TObject; var Key: Char);
    procedure edtUserIDKeyPress(Sender: TObject; var Key: Char);
    procedure edtPhoneNoKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSignUp_u: TfrmSignUp_u;

implementation
uses
Login_u;
{$R *.dfm}

procedure TfrmSignUp_u.edtPhoneNoKeyPress(Sender: TObject; var Key: Char);
begin
// The code prevents the user from inputting letters when enetering their Mobile Number
if not (key in['0'..'9',#8]) then
  begin
    key:=#0;
     Showmessage('No letters allowed in this field');
  end;
end;

procedure TfrmSignUp_u.edtUserIDKeyPress(Sender: TObject; var Key: Char);
begin
// The code prevents the user from inputting letters when enetering their Identification Number
if not (key in['0'..'9',#8]) then
  begin
    key:=#0;
     Showmessage('No letters allowed in this field');
  end;
end;

procedure TfrmSignUp_u.edtUserSurnameKeyPress(Sender: TObject; var Key: Char);
begin
// The code prevents the user from inputting numbers when enetering their surname
if not (key in['A'..'Z','a'..'z',#8]) then
  begin
    key:=#0;
     Showmessage('No numbers allowed in this field');
  end;
end;

procedure TfrmSignUp_u.lblsignupClick(Sender: TObject);
var
// Inserts the new user's details into the database
sGender:string;
 begin
  if (rgpGender.ItemIndex = 0) then
    begin
      sGender:='Male';
    end
    else
    sGender:='Female';
    //Ensures that the user did not leave out any information
  if (edtUsername.Text ='') or (edtUserID.Text='') or (edtPhoneNo.Text='') or (edtpassword.Text='') or (edtUserSurname.Text='') or (edtEmail.Text='') or (rgpGender.ItemIndex=-1) then
    begin
      Showmessage('Please enter the information you left out');
      exit;
    end;
  with dmGrandeurs do
  begin
   while not tblUsers.eof do
   begin
   // Ensures that the username of this new user doesn't match the username of any other user in the system
   //The username is the primary key for the database
    if tblUsers['Username']=edtUsername.Text then
     begin
       Showmessage('Username already exists, please pick another one');
       exit;
       edtUsername.clear;
       edtUsername.SetFocus;
     end;

    tblUsers.Open;
    tblUsers.Insert;
    tblUsers['Username']:=edtUsername.Text;
    tblUsers['User_ID']:=edtUserid.Text;
    tblUsers['Mobile_Number']:=edtPhoneno.text;
    tblUsers['Password']:=edtPassword.Text;
    tblUsers['Surname']:=edtUsersurname.Text;
    tblUsers['Email']:=edtEmail.Text;
    tblUsers['Gender']:=sGender;
    tblUsers.Post;
    Showmessage('Welcome to Grandeur Homes');
    frmProperties_u.Show;
    frmsignup_u.Close;
   end;
   end;
 end;


procedure TfrmSignUp_u.lblsignupMouseEnter(Sender: TObject);
begin
LblSignUp.font.Style:=[fsUnderline];
end;

procedure TfrmSignUp_u.lblsignupMouseLeave(Sender: TObject);
begin
LblSignUp.font.Style:=[FsBold];
end;

procedure TfrmSignUp_u.pnlBack1Click(Sender: TObject);
begin
frmLogin_u.show;
frmsignup_u.Close;
end;

procedure TfrmSignUp_u.pnlBackClick(Sender: TObject);
begin
frmLogin_u.show;
frmsignup_u.Close;
end;

procedure TfrmSignUp_u.pnlExit1Click(Sender: TObject);
begin
Application.Terminate;
end;

procedure TfrmSignUp_u.pnlExitClick(Sender: TObject);
begin
Application.Terminate;
end;

procedure TfrmSignUp_u.pnlRegisterAgencyClick(Sender: TObject);
begin
//Ensures that the user did not leave out any of their information out
if (edtAgencyname.Text='') or (edtAgencyLicence.Text='')or (edtCustServNo.Text ='') then
  begin
    Showmessage('Please enter the information you may have left out');
    exit;
  end;
With dmGrandeurs do
 begin
 // Inserts the data of the agency that wants to sign up for their business to advertise houses on the system
 qryAgencies.Close;
 qryAgencies.SQL.Clear;
 qryAgencies.SQL.Text:='INSERT INTO TblAgencies (Agency_Name , Agency_License, Cust_Service_No) Values ('+quotedstr(edtAgencyName.text)+','+quotedstr(edtAgencyLicence.text)+','+quotedstr(edtCustServNo.text)+')';
 qryAgencies.ExecSQL;
 Showmessage('Agency has been registered. Thank you for choosing Grandeur Homes');
 end;
end;

end.
