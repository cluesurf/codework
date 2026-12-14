{$mode objfpc}{$H+}
program FinalMethods;

type
  TTokenIssuer = class
  public
    function Algorithm: string; virtual; final;
    function IssuerLabel: string; virtual;
  end;

  TCustomIssuer = class(TTokenIssuer)
  public
    function IssuerLabel: string; override;
    // function Algorithm: string; override; // Compile error: Cannot override final method
  end;

function TTokenIssuer.Algorithm: string;
begin
  Result := 'SHA-256';
end;

function TTokenIssuer.IssuerLabel: string;
begin
  Result := 'default';
end;

function TCustomIssuer.IssuerLabel: string;
begin
  Result := 'custom';
end;

var
  Issuer: TCustomIssuer;
begin
  Issuer := TCustomIssuer.Create;
  try
    WriteLn(Issuer.Algorithm, ' ', Issuer.IssuerLabel);
  finally
    Issuer.Free;
  end;
end.
