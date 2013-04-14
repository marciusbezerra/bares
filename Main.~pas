unit Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DBCtrls, ExtCtrls, DB, ADODB, StdCtrls, Mask;

type
  TForm1 = class(TForm)
    cn: TADOConnection;
    qryBares: TADOQuery;
    DataSource1: TDataSource;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    DBNavigator1: TDBNavigator;
    Panel4: TPanel;
    DBGrid1: TDBGrid;
    qryBaresCodigo: TAutoIncField;
    qryBaresNome: TWideStringField;
    qryBaresRua: TWideStringField;
    qryBaresNumero: TWideStringField;
    qryBaresBairro: TWideStringField;
    qryBaresPontoReferencia: TWideStringField;
    qryBaresTelefone: TWideStringField;
    qryBaresSexta: TBooleanField;
    qryBaresSabado: TBooleanField;
    qryBaresDomingo: TBooleanField;
    qryBaresToca: TWideStringField;
    qryBaresEntradaCouver: TFloatField;
    qryBaresObs: TWideStringField;
    qryBaresNota: TFloatField;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    Label8: TLabel;
    DBEdit8: TDBEdit;
    Label9: TLabel;
    DBEdit9: TDBEdit;
    Label10: TLabel;
    DBEdit10: TDBEdit;
    Button1: TButton;
    GroupBox1: TGroupBox;
    Button2: TButton;
    DBRadioGroup1: TDBRadioGroup;
    GroupBox2: TGroupBox;
    DBCheckBox1: TDBCheckBox;
    DBCheckBox2: TDBCheckBox;
    DBCheckBox3: TDBCheckBox;
    qryBaresConheco: TBooleanField;
    DBRadioGroup2: TDBRadioGroup;
    Label1: TLabel;
    edBusca: TEdit;
    ckFiltroConheco: TCheckBox;
    cbFiltroDias: TComboBox;
    qryBairros: TADOQuery;
    qryBairrosBairro: TWideStringField;
    dsBairros: TDataSource;
    cbFiltroBairros: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure qryBaresBeforePost(DataSet: TDataSet);
    procedure edBuscaChange(Sender: TObject);
  private
    procedure TrimTudo;
    procedure PreencheBairros;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses Rel, Math;

{$R *.dfm}

procedure TForm1.FormCreate(Sender: TObject);
begin
  cn.Open;
  qryBares.Open;
  PreencheBairros;
end;

procedure TForm1.PreencheBairros;
begin
  qryBairros.Close;
  qryBairros.Open;
  cbFiltroBairros.Items.Clear;
  while not qryBairros.Eof do begin
    cbFiltroBairros.Items.Add(qryBairrosBairro.AsString);
    qryBairros.Next;
  end;
  cbFiltroBairros.ItemIndex := 0;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  qryBares.Close;
  qryBares.Open;
  PreencheBairros;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  with TfmRel.Create(Self) do
  try
    qryRel.Close;
    qryRel.SQL.Clear;
    qryRel.SQL.Add('SELECT Bares.Bairro, Bares.Nome, Bares.EntradaCouver, Bares.Sexta, Bares.Sabado, Bares.Domingo, Bares.Rua & " " & Bares.Numero & " " & Bares.PontoReferencia as Endereco, Bares.Telefone, Bares.Obs & " " & Bares.Toca As ObsToca ');
    qryRel.SQL.Add('FROM Bares ');
    if ckFiltroConheco.Checked then
      qryRel.SQL.Add('where conheco = TRUE ')
    else
      qryRel.SQL.Add('where conheco = FALSE ');
    case cbFiltroDias.ItemIndex of
      1: qryRel.SQL.Add('and (sexta=TRUE or sexta is null) ');
      2: qryRel.SQL.Add('and (sabado=TRUE or sabado is null) ');
      3: qryRel.SQL.Add('and (domingo=TRUE or domingo is null) ');
    end;
    if cbFiltroBairros.ItemIndex > 0 then
      qryRel.SQL.Add('and bairro="' + cbFiltroBairros.Text + '" ');
    qryRel.SQL.Add('order by bairro, rua, nome ');
    qryRel.Open;
    QuickRep1.Preview;
  finally
    Free;
  end;
end;

procedure TForm1.TrimTudo();
var
  i: Integer;
begin
  for i := 0 to qryBares.FieldCount - 1 do begin
    if ((not qryBares.Fields[i].ReadOnly) and (not qryBares.Fields[i].IsNull)) then
      qryBares.Fields[i].Text := Trim(qryBares.Fields[i].Text);
  end;
end;

procedure TForm1.qryBaresBeforePost(DataSet: TDataSet);
begin
  TrimTudo;
end;

procedure TForm1.edBuscaChange(Sender: TObject);
begin
  qryBares.Close;
  qryBares.SQL.Clear;
  qryBares.SQL.Add('select * from bares where nome like "%' + Trim(edBusca.Text) + '%" order by nome');
  qryBares.Open;

end;

end.
