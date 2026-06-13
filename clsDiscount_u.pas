unit clsDiscount_u;

interface
Type
TDiscount = Class(tObject)
  private
  Var
  fAmount:real;
  fIsCash:boolean;
  public
  Constructor Create (rAmount:real;bCash:boolean);
  Procedure SetAmount (rAmount:real);
  Function GetAmount :real;     //Returns the amount of the price of a house
  Procedure SetisCash (bCash:boolean);
  Function GetisCash :boolean;

  function getDiscount : real;
End;
implementation

{ TDiscount }

constructor TDiscount.Create(rAmount:real;bCash:boolean);
begin
fAmount:=rAmount;  //fAmount is assigned to the variable that will take in the price of the house chosen for purchase
fIsCash:=bCash;   //fIsCash is assigned to the variable that will determine if the check box for cash has been clicked
end;

function TDiscount.GetAmount: real;
begin
Result:=fAmount;
end;

function TDiscount.getDiscount: real;
begin
if fIsCash = True then    //Checks if the check box for Cash has been clicked and applies the 10% discount
  begin
   Result:=fAmount*0.1;
  end
  else
  Result:=fAmount;
end;

function TDiscount.GetisCash: boolean;
begin
//Returns an indication of whether the check box for cash was clicked
Result:=fiscash;
end;

procedure TDiscount.SetAmount(rAmount: real);
begin
//rAmount is assigned to fAmount.
fAmount:=rAmount;
end;

procedure TDiscount.SetisCash(bCash: boolean);
begin
fIsCash:=bCash;
end;

end.
