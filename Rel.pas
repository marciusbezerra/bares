unit Rel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QuickRpt, DB, ADODB, QRCtrls, ExtCtrls;

type
  TfmRel = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    DetailBand1: TQRBand;
    qryRel: TADOQuery;
    QRGroup1: TQRGroup;
    qryRelNome: TWideStringField;
    qryRelBairro: TWideStringField;
    qryRelTelefone: TWideStringField;
    qryRelSexta: TBooleanField;
    qryRelSabado: TBooleanField;
    qryRelDomingo: TBooleanField;
    qryRelEntradaCouver: TFloatField;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText12: TQRDBText;
    QRLabel1: TQRLabel;
    QRDBText2: TQRDBText;
    qryRelEndereco: TWideStringField;
    qryRelObsToca: TWideStringField;
    QRLabel2: TQRLabel;
    lbDias: TQRLabel;
    procedure lbDiasPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmRel: TfmRel;

implementation

uses Main;

{$R *.dfm}

procedure TfmRel.lbDiasPrint(sender: TObject; var Value: String);
begin
  Value := '';
  if qryRelSexta.AsBoolean = True then
    Value := Value + ' Sexta';
  if qryRelSabado.AsBoolean = True then
    Value := Value + ' Sábado';
  if qryRelDomingo.AsBoolean = True then
    Value := Value + ' Domingo';
  if Value <> '' then
    Value := '(' + Trim(Value) + ')';
end;

end.
