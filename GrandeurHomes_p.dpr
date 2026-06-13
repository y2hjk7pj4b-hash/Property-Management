program GrandeurHomes_p;

uses
  Vcl.Forms,
  Login_u in 'Login_u.pas' {FrmLogin_u},
  SignUp_u in 'SignUp_u.pas' {frmSignUp_u},
  clsDiscount_u in 'clsDiscount_u.pas' {/Systems_u in 'Systems_u.pas' {Systems_u},
  Properties_u in 'Properties_u.pas' {frmproperties_u},
  dmGrandeurs_u in 'dmGrandeurs_u.pas' {dmGrandeurs: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmLogin_u, FrmLogin_u);
  Application.CreateForm(TfrmSignUp_u, frmSignUp_u);
  Application.CreateForm(TfrmSignUp_u, frmSignUp_u);
  Application.CreateForm(Tfrmproperties_u, frmproperties_u);
  Application.CreateForm(Tfrmproperties_u, frmproperties_u);
  Application.CreateForm(TdmGrandeurs, dmGrandeurs);
  Application.CreateForm(TdmGrandeurs, dmGrandeurs);
  Application.Run;
end.
