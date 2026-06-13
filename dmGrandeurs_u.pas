unit dmGrandeurs_u;
//Xihlovo Makondo
interface

uses
  System.SysUtils, System.Classes,ADODB,DB;

type
  TdmGrandeurs = class(TDataModule)
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
     ConGrandeurs: TADOConnection;
    tblUsers: TADOTable;     // Connects to tblUsers in the database
    qryUsers: TADOQuery;     // Connects to tblUsers in the database but as a query
    dtsqryusers: TDataSource;
    dtstblUsers: TDataSource;
    qryAgencies: TADOQuery;   // Connects to tblAgencies in the database but as a query
    dtsqryAgencies: TDataSource;
    tblAgencies: TADOTable;     // Connects to tblAgencies in the database
    dtsAgencies: TDataSource;
    tblProperties: TADOTable;   // Connects to tblProperties in the database
    dtsProperties: TDataSource;
    qryProperties: TADOQuery;   // Connects to tblProperties in the database but as a query
    dtsqryProperties: TDataSource  ;
    tblPayments: TADOTable;   // Connects to tblPayments in the database
    dtsPayments: TDataSource;
  end;

var
  dmGrandeurs: TdmGrandeurs;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmGrandeurs.DataModuleCreate(Sender: TObject);
begin
//Assigns conGrandeurs to the datamodule
ConGrandeurs:=TADOConnection.Create(dmGrandeurs);
//Assigns tblUsers to the datamodule
tblUsers:=TADOTable.Create(dmGrandeurs);
qryUsers:=TADOQuery.Create(dmGrandeurs);
dtstblUsers:=TDatasource.Create(dmGrandeurs);
dtsqryUsers:=TDatasource.create(dmGrandeurs);
// Assigns tblAgencies to the datamodule
tblAgencies:=TADOTable.Create(dmGrandeurs);
qryAgencies:=TADOQuery.Create(dmGrandeurs);
dtsAgencies:=TDatasource.Create(dmGrandeurs);
dtsqryAgencies:=TDatasource.create(dmGrandeurs);
//Assigns tblProperties to the datamodule
tblProperties:=TADOTable.Create(dmGrandeurs);
qryProperties:=TADOQuery.Create(dmGrandeurs);
dtsProperties:=TDatasource.Create(dmGrandeurs);
dtsqryProperties:=TDatasource.create(dmGrandeurs);
//Assigns tblPayments to the datamodule
tblPayments:=TADOTable.Create(dmGrandeurs);
dtsPayments:=TDatasource.create(dmGrandeurs);

//Set up for the connection to the Database
ConGrandeurs.ConnectionString:='Provider=Microsoft.Jet.OLEDB.4.0;Data Source=dbGrandeurs.mdb;Mode=ReadWrite;Persist Security Info=False';
ConGrandeurs.LoginPrompt:=False;
ConGrandeurs.Open;

//Set up for the tables
tblUsers.Connection:=ConGrandeurs;
tblUsers.TableName:='tblUsers';
tblAgencies.Connection:=ConGrandeurs;
tblAgencies.TableName:='tblAgencies';
tblProperties.Connection:=ConGrandeurs;
tblProperties.TableName:='tblProperties';
tblpayments.Connection:=ConGrandeurs;
tblPayments.Tablename:='tblPayments';

//Set up for the queries
qryUsers.Connection:=ConGrandeurs;
qryUsers.SQL.text:='SELECT * from tblUsers';
qryAgencies.Connection:=ConGrandeurs;
qryAgencies.SQL.text:='SELECT * from tblAgencies';
qryProperties.Connection:=ConGrandeurs;
qryProperties.SQL.text:='SELECT * from tblProperties';

//Set up for the data sources
dtstblUsers.DataSet:=tblUsers;
dtsAgencies.DataSet:=tblAgencies;
dtsProperties.DataSet:=tblProperties;
dtsqryProperties.DataSet:=tblProperties;
dtsqryAgencies.DataSet:=tblAgencies;
dtsqryUsers.DataSet:=tblUsers;
dtsPayments.DataSet:=tblPayments;

//Opening the tables on the database to ensure that they are live and active
tblUsers.Open;
tblAgencies.Open;
tblProperties.Open;
qryUsers.Open;
qryAgencies.Open;
qryProperties.Open;
tblPayments.open
end;

end.
