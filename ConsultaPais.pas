unit ConsultaPais;

interface

uses
  Winapi.Windows, Winapi.Messages,
  System.SysUtils, System.Variants, System.Classes,
  System.JSON,
  System.NetEncoding,
  System.Net.HttpClient,
  System.Net.HttpClientComponent,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    edtNomePais: TEdit;
    btnConsultar: TButton;
    edtNomeOficial: TEdit;
    edtCapital: TEdit;
    edtRegiao: TEdit;
    edtPopulacao: TEdit;
    edtMoeda: TEdit;
    txtNomeOficial: TStaticText;
    txtCapital: TStaticText;
    txtRegiao: TStaticText;
    txtPopulacao: TStaticText;
    txtMoeda: TStaticText;
    txtInforme: TStaticText;
    procedure btnConsultarClick(Sender: TObject);
  private
    procedure LimparCampos;
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.LimparCampos;
begin
  edtNomeOficial.Clear;
  edtCapital.Clear;
  edtRegiao.Clear;
  edtPopulacao.Clear;
  edtMoeda.Clear;
end;

procedure TForm1.btnConsultarClick(Sender: TObject);
var
  HTTP: TNetHTTPClient;
  Response: IHTTPResponse;
  URL, Pais: string;
  JSONValue: TJSONValue;
  JSONArray: TJSONArray;
  JSONObject, NameObj, CurrencyObj: TJSONObject;
  CurrencyPair: TJSONPair;
begin
  LimparCampos;

  Pais := Trim(edtNomePais.Text);
  if Pais = '' then
  begin
    ShowMessage('Informe o nome do país.');
    Exit;
  end;

  Pais := TNetEncoding.URL.Encode(Pais);

  HTTP := TNetHTTPClient.Create(nil);
  try
    URL := 'https://restcountries.com/v3.1/name/' + Pais;
    try
      Response := HTTP.Get(URL);
    except
      on E: Exception do
      begin
        ShowMessage('Erro ao acessar API: ' + E.Message);
        Exit;
      end;
    end;

    if Response.StatusCode <> 200 then
    begin
      ShowMessage('País não encontrado.');
      Exit;
    end;

    JSONValue := TJSONObject.ParseJSONValue(Response.ContentAsString);
    if not Assigned(JSONValue) then
    begin
      ShowMessage('Erro ao interpretar JSON.');
      Exit;
    end;

    try
      JSONArray := JSONValue as TJSONArray;
      JSONObject := JSONArray.Items[0] as TJSONObject;

      try
        NameObj := JSONObject.GetValue('name') as TJSONObject;
        edtNomeOficial.Text := NameObj.GetValue('official').Value;

        edtCapital.Text := JSONObject.GetValue('capital').AsType<TJSONArray>.Items[0].Value;

        edtRegiao.Text := JSONObject.GetValue('region').Value;

        edtPopulacao.Text := JSONObject.GetValue('population').Value;

        CurrencyObj := JSONObject.GetValue('currencies') as TJSONObject;
        CurrencyPair := CurrencyObj.Pairs[0];
        edtMoeda.Text := (CurrencyPair.JsonValue as TJSONObject).GetValue('name').Value;
      except
        on E: Exception do
          ShowMessage('Erro ao processar dados JSON: ' + E.Message);
      end;
    finally
      JSONValue.Free;
    end;
  finally
    HTTP.Free;
  end;
end;

end.
