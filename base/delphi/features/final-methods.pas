program FinalMethods;

{$APPTYPE CONSOLE}

type
  TTokenIssuer = class
  public
    function Algorithm: string; virtual; final;
    function LabelText: string; virtual;
  end;

  TCustomIssuer = class(TTokenIssuer)
  public
    function LabelText: string; override;
    // function Algorithm: string; override; // Compile error: Cannot override a final method
  end;

function TTokenIssuer.Algorithm: string;
begin
  Result := 'SHA-256';
end;

function TTokenIssuer.LabelText: string;
begin
  Result := 'default';
end;

function TCustomIssuer.LabelText: string;
begin
  Result := 'custom';
end;

var
  Issuer: TCustomIssuer;
begin
  Issuer := TCustomIssuer.Create;
  try
    WriteLn(Issuer.Algorithm, ' ', Issuer.LabelText);
  finally
    Issuer.Free;
  end;
end.
