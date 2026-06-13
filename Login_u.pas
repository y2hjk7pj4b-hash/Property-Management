unit Login_u;
//Xihlovo Makondo
interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.ImageList,Vcl.StdCtrls, Vcl.Imaging.jpeg, Vcl.ExtCtrls,Vcl.ImgList;

type
  TFrmLogin_u = class(TForm)
    imgLogin: TImage;
    lblText1: TLabel;
    lblText2: TLabel;
    dpbLogin: TGroupBox;
    lblLogin: TLabel;
    lblSignUp: TLabel;
    edtUsername: TEdit;
    edtPassword: TEdit;
    lblUsername: TLabel;
    lblPassword: TLabel;
    lblText3: TLabel;
    pnlExit: TPanel;
    pnlAbout: TPanel;
    pnlTs: TPanel;
    memTsCs: TMemo;
    lblText5: TLabel;
    gpbAssist: TGroupBox;
    pnlHelp: TPanel;
    imgView: TImage;
    procedure lblLoginMouseEnter(Sender: TObject);
    procedure lblLoginMouseLeave(Sender: TObject);
    procedure lblSignUpMouseEnter(Sender: TObject);
    procedure lblSignUpMouseLeave(Sender: TObject);
    procedure lblSignUpClick(Sender: TObject);
    procedure lblLoginClick(Sender: TObject);
    procedure pnlTsClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure pnlAboutClick(Sender: TObject);
    procedure lblExitClick(Sender: TObject);
    procedure pnlExitClick(Sender: TObject);
    procedure lblText5Click(Sender: TObject);
    procedure lblText5MouseEnter(Sender: TObject);
    procedure lblText5MouseLeave(Sender: TObject);
    procedure pnlHelpClick(Sender: TObject);
    procedure imgViewMouseEnter(Sender: TObject);
    procedure imgViewMouseLeave(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sLine:string;
   tFile:Textfile;
  end;

var
  FrmLogin_u: TFrmLogin_u;

implementation
 uses
 signup_u,Properties_u,dmGrandeurs_u;
{$R *.dfm}

procedure TFrmLogin_u.FormActivate(Sender: TObject);
begin
memTsCs.visible:=false; //Hides the memo component that can only be displayed when one of the panels with the texfiles is clicked
edtPassword.PasswordChar:='*'; // Hides the password as its being entered
end;

procedure TFrmLogin_u.imgViewMouseEnter(Sender: TObject);
begin
edtPassword.PasswordChar:=#0; // shows the password when the mouse enters the eye image
imgView.Picture.loadfromfile('Show.Jpeg'); // Displays the image that show the password
end;

procedure TFrmLogin_u.imgViewMouseLeave(Sender: TObject);
begin
edtPassword.PasswordChar:='*'; // Hides the password as its being entered
imgView.Picture.loadfromfile('Hide.Jpeg'); // Displays the image that hides the password
end;

procedure TFrmLogin_u.lblExitClick(Sender: TObject);
begin
Application.Terminate;
end;

procedure TFrmLogin_u.lblLoginClick(Sender: TObject);
begin
  with dmGrandeurs do
   begin
   tblUsers.First;
   while not tblUsers.eof do
    begin
    //Allows the user to access the system after verifying if that certain user has an account in the database
    if (tblUsers['Username']=edtUsername.Text) and (tblUsers['Password']=edtPassword.text) then
     begin
     frmproperties_u.Show;
     frmlogin_u.hide;
     //Stops the pointer from searching further if the specified file has been found
     break;
     end;
     tblUsers.Next;
     end;
     // Throws an error message when the input in the input boxes doesn't match the data in the database
      if (tblUsers['Username']<>edtUsername.Text) and (tblUsers['Password']<>edtPassword.text) then
      begin
     Showmessage('Please enter correct credentials');
       exit;
      end;
     end;
      //Displays a message when the user attempts to login without entering their login information
    if (edtusername.Text ='') and (edtpassword.Text='') then
     begin
     Showmessage('Please enter your username and password to log in');
     exit;
     end;
   end;


procedure TFrmLogin_u.lblLoginMouseEnter(Sender: TObject);
begin
LblLogin.font.Style:=[fsUnderline];
end;

procedure TFrmLogin_u.lblLoginMouseLeave(Sender: TObject);
begin
LblLogin.font.Style:=[FsBold];
end;

procedure TFrmLogin_u.lblSignUpClick(Sender: TObject);
begin
FrmSignup_u.Show;
FrmSignup_u.pgcRegister.ActivePageindex:=0 //Displays the first tabsheet when the sign up label is clicked
end;

procedure TFrmLogin_u.lblSignUpMouseEnter(Sender: TObject);
begin
//As the mouse enters the sign up label , the label becomes more defined
lblSignUp.font.Style:=[fsUnderline];
end;

procedure TFrmLogin_u.lblSignUpMouseLeave(Sender: TObject);
begin
//As the mouse enters the sign up label , the label becomes less defined
lblSignUp.font.Style:=[FsBold];
end;

procedure TFrmLogin_u.lblText5Click(Sender: TObject);
begin
FrmSignup_u.Show;
frmsignup_u.pgcRegister.ActivePageindex:=1;   //Displays the second tabsheet when the register agency label is clicked
frmlogin_u.hide;
end;

procedure TFrmLogin_u.lblText5MouseEnter(Sender: TObject);
begin
 lblText5.font.Style:=[fsUnderline];     //Underlines the label when the mouse enters
end;

procedure TFrmLogin_u.lblText5MouseLeave(Sender: TObject);
begin
 lbltext5.font.Style:=[FsBold];
end;

procedure TFrmLogin_u.pnlAboutClick(Sender: TObject);
begin
// A textfile consisting of information about the system
 memtscs.Show;
 assignfile(tFile,'About.txt');
  reset(tFile);
  if fileexists('About.txt')= false then
   begin
     Showmessage('Cannot display Terms and Conditions at the moment, try again later');
     exit;
   end

   else
   while not eof (tFile)  do
     begin
       readln(tFile,sline);
       memtscs.Lines.Add(sLine);
     end;
 closefile(tFile);
end;

procedure TFrmLogin_u.pnlExitClick(Sender: TObject);
begin
Application.Terminate;    //Closes the program
end;

procedure TFrmLogin_u.pnlHelpClick(Sender: TObject);
begin
// A textfile that gives the user instructions on how to use the program
 memtscs.visible:=true;
 assignfile(tFile,'Help.txt');
  reset(tFile);
  if fileexists('Help.txt')= false then   //Checks if the file exists or not
   begin
     Showmessage('Cannot display Terms and Conditions at the moment, try again later');
     exit;
   end

   else
   while not eof (tFile)  do
     begin
       readln(tFile,sline); //Reads the lines of the textfile individually
       memtscs.Lines.Add(sLine);
     end;
 closefile(tFile); //Closes the file after reading through it
end;

procedure TFrmLogin_u.pnlTsClick(Sender: TObject);
begin
// A textfile consisting of the Terms and Conditions of the system
 memtscs.visible:=true;
 assignfile(tFile,'TsnCs.txt');
  reset(tFile);
  if fileexists('TsnCs.txt')= false then   //Checks if the file exists or not
   begin
     Showmessage('Cannot display Terms and Conditions at the moment, try again later');
     exit;
   end

   else
   while not eof (tFile)  do
     begin
       readln(tFile,sline); //Reads the lines of the textfile individually
       memtscs.Lines.Add(sLine);
     end;
 closefile(tFile); //Closes the file after reading through it
end;
end.
