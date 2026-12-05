unit Utils.Support;

interface

{$REGION 'Uses'}
uses
   System.SysUtils,
   Vcl.Forms,
   Math,
   StrUtils,
   Winapi.Windows,
   Datasnap.DBClient;
{$ENDREGION}
type
   TSupport = class
   public
      class procedure alert(const message: string; const isError: boolean = false); overload;
      class procedure alert(const message: integer; const isError: boolean = false); overload;
      class procedure alert(const error: Exception); overload;

      class function askUser(const message: string; const defaultNo: boolean): boolean;

      class procedure prepareClientDataSet(var cds: TClientDataSet);
   end;

implementation

{ TSupport }

class procedure TSupport.alert(const message: string; const isError: boolean);
begin
   if message.Trim.IsEmpty then
      Exit;

   Application.MessageBox(PChar(message),
                          PChar('Atenção!'),
                          IfThen(isError, MB_ICONERROR, MB_ICONINFORMATION));
end;

class procedure TSupport.alert(const message: integer; const isError: boolean);
begin
   alert(message.ToString, isError);
end;

class procedure TSupport.alert(const error: Exception);
begin
   alert(error.Message, true);
end;

class function TSupport.askUser(const message: string; const defaultNo: boolean): boolean;
begin
   Result := (Application.MessageBox(PChar(message), PChar('Atenção!'),
       MB_ICONQUESTION + MB_YESNO + IfThen(defaultNo, MB_DEFBUTTON2, 0)) = IDYES);
end;

class procedure TSupport.prepareClientDataSet(var cds: TClientDataSet);
begin
   if cds.Active then
   begin
      cds.EmptyDataSet;
      cds.Close;
   end;

   cds.CreateDataSet;
   cds.DisableControls;
end;

end.
