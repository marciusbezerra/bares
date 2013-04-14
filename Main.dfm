object Form1: TForm1
  Left = 237
  Top = 250
  Width = 773
  Height = 592
  Caption = 'BARES - RELA'#199#195'O DE BARES'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 765
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      765
      41)
    object Label1: TLabel
      Left = 8
      Top = 16
      Width = 33
      Height = 13
      Caption = 'Busca:'
    end
    object edBusca: TEdit
      Left = 48
      Top = 12
      Width = 705
      Height = 21
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 0
      OnChange = edBuscaChange
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 512
    Width = 765
    Height = 46
    Align = alBottom
    TabOrder = 1
    object DBNavigator1: TDBNavigator
      Left = 9
      Top = 14
      Width = 232
      Height = 25
      DataSource = DataSource1
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost, nbCancel]
      TabOrder = 0
    end
    object Button1: TButton
      Left = 248
      Top = 14
      Width = 75
      Height = 25
      Caption = '&Atualizar'
      TabOrder = 1
      OnClick = Button1Click
    end
    object GroupBox1: TGroupBox
      Left = 328
      Top = -1
      Width = 521
      Height = 44
      Caption = 'Listagem filtrada'
      TabOrder = 2
      object Button2: TButton
        Left = 7
        Top = 15
        Width = 75
        Height = 25
        Caption = '&Visualizar'
        TabOrder = 0
        OnClick = Button2Click
      end
      object ckFiltroConheco: TCheckBox
        Left = 88
        Top = 20
        Width = 73
        Height = 17
        Caption = 'Conheco'
        TabOrder = 1
      end
      object cbFiltroDias: TComboBox
        Left = 168
        Top = 16
        Width = 97
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 0
        TabOrder = 2
        Text = 'Todos os dias'
        Items.Strings = (
          'Todos os dias'
          'Nas sextas'
          'Nos s'#225'bados'
          'Nos domingos')
      end
      object cbFiltroBairros: TComboBox
        Left = 272
        Top = 15
        Width = 153
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 3
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 41
    Width = 765
    Height = 176
    Align = alTop
    TabOrder = 2
    DesignSize = (
      765
      176)
    object Label2: TLabel
      Left = 8
      Top = 8
      Width = 31
      Height = 13
      Caption = 'Nome:'
      FocusControl = DBEdit2
    end
    object Label3: TLabel
      Left = 240
      Top = 8
      Width = 23
      Height = 13
      Anchors = [akTop, akRight]
      Caption = 'Rua:'
      FocusControl = DBEdit3
    end
    object Label4: TLabel
      Left = 472
      Top = 8
      Width = 40
      Height = 13
      Anchors = [akTop, akRight]
      Caption = 'N'#250'mero:'
      FocusControl = DBEdit4
    end
    object Label5: TLabel
      Left = 528
      Top = 8
      Width = 30
      Height = 13
      Anchors = [akTop, akRight]
      Caption = 'Bairro:'
      FocusControl = DBEdit5
    end
    object Label6: TLabel
      Left = 8
      Top = 48
      Width = 96
      Height = 13
      Caption = 'Ponto de refer'#234'ncia:'
      FocusControl = DBEdit6
    end
    object Label7: TLabel
      Left = 240
      Top = 48
      Width = 45
      Height = 13
      Caption = 'Telefone:'
      FocusControl = DBEdit7
    end
    object Label8: TLabel
      Left = 360
      Top = 48
      Width = 56
      Height = 13
      Caption = 'O que toca:'
      FocusControl = DBEdit8
    end
    object Label9: TLabel
      Left = 8
      Top = 88
      Width = 83
      Height = 13
      Caption = 'Entrada + Covert:'
      FocusControl = DBEdit9
    end
    object Label10: TLabel
      Left = 248
      Top = 88
      Width = 22
      Height = 13
      Caption = 'Obs:'
      FocusControl = DBEdit10
    end
    object DBEdit2: TDBEdit
      Left = 8
      Top = 24
      Width = 225
      Height = 21
      Anchors = [akLeft, akTop, akRight]
      CharCase = ecUpperCase
      DataField = 'Nome'
      DataSource = DataSource1
      TabOrder = 0
    end
    object DBEdit3: TDBEdit
      Left = 240
      Top = 24
      Width = 225
      Height = 21
      Anchors = [akTop, akRight]
      CharCase = ecUpperCase
      DataField = 'Rua'
      DataSource = DataSource1
      TabOrder = 1
    end
    object DBEdit4: TDBEdit
      Left = 472
      Top = 24
      Width = 49
      Height = 21
      Anchors = [akTop, akRight]
      CharCase = ecUpperCase
      DataField = 'Numero'
      DataSource = DataSource1
      TabOrder = 2
    end
    object DBEdit5: TDBEdit
      Left = 528
      Top = 24
      Width = 225
      Height = 21
      Anchors = [akTop, akRight]
      CharCase = ecUpperCase
      DataField = 'Bairro'
      DataSource = DataSource1
      TabOrder = 3
    end
    object DBEdit6: TDBEdit
      Left = 8
      Top = 64
      Width = 225
      Height = 21
      CharCase = ecUpperCase
      DataField = 'PontoReferencia'
      DataSource = DataSource1
      TabOrder = 4
    end
    object DBEdit7: TDBEdit
      Left = 240
      Top = 64
      Width = 113
      Height = 21
      CharCase = ecUpperCase
      DataField = 'Telefone'
      DataSource = DataSource1
      TabOrder = 5
    end
    object DBEdit8: TDBEdit
      Left = 360
      Top = 64
      Width = 393
      Height = 21
      Anchors = [akLeft, akTop, akRight]
      CharCase = ecUpperCase
      DataField = 'Toca'
      DataSource = DataSource1
      TabOrder = 6
    end
    object DBEdit9: TDBEdit
      Left = 8
      Top = 104
      Width = 89
      Height = 21
      DataField = 'EntradaCouver'
      DataSource = DataSource1
      TabOrder = 7
    end
    object DBEdit10: TDBEdit
      Left = 248
      Top = 104
      Width = 505
      Height = 21
      Anchors = [akLeft, akTop, akRight]
      CharCase = ecUpperCase
      DataField = 'Obs'
      DataSource = DataSource1
      TabOrder = 9
    end
    object DBRadioGroup1: TDBRadioGroup
      Left = 212
      Top = 130
      Width = 543
      Height = 39
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Avalia'#231#227'o: '
      Columns = 5
      DataField = 'Nota'
      DataSource = DataSource1
      Items.Strings = (
        'P'#233'ssimo'
        'Razo'#225'vel'
        'Bom'
        'Muito bom'
        #211'timo')
      TabOrder = 11
      Values.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5')
    end
    object GroupBox2: TGroupBox
      Left = 8
      Top = 129
      Width = 201
      Height = 40
      Caption = 'Dias de funcionamento: '
      TabOrder = 10
      object DBCheckBox1: TDBCheckBox
        Left = 8
        Top = 16
        Width = 49
        Height = 17
        Caption = 'Sexta'
        DataField = 'Sexta'
        DataSource = DataSource1
        TabOrder = 0
        ValueChecked = 'True'
        ValueUnchecked = 'False'
      end
      object DBCheckBox2: TDBCheckBox
        Left = 64
        Top = 16
        Width = 65
        Height = 17
        Caption = 'Sabado'
        DataField = 'Sabado'
        DataSource = DataSource1
        TabOrder = 1
        ValueChecked = 'True'
        ValueUnchecked = 'False'
      end
      object DBCheckBox3: TDBCheckBox
        Left = 128
        Top = 16
        Width = 65
        Height = 17
        Caption = 'Domingo'
        DataField = 'Domingo'
        DataSource = DataSource1
        TabOrder = 2
        ValueChecked = 'True'
        ValueUnchecked = 'False'
      end
    end
    object DBRadioGroup2: TDBRadioGroup
      Left = 104
      Top = 88
      Width = 139
      Height = 39
      Caption = 'Conhe'#231'o: '
      Columns = 2
      DataField = 'Conheco'
      DataSource = DataSource1
      Items.Strings = (
        'Sim'
        'N'#227'o')
      TabOrder = 8
      Values.Strings = (
        'True'
        'False')
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 217
    Width = 765
    Height = 295
    Align = alClient
    TabOrder = 3
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 763
      Height = 293
      Align = alClient
      DataSource = DataSource1
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
    end
  end
  object cn: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;User ID=Admin;Data Source=D:\Se' +
      'rvicos\Para o CD RW\Prog\Delphi\Bares\Bares.mdb;Mode=Share Deny ' +
      'None;Extended Properties="";Jet OLEDB:System database="";Jet OLE' +
      'DB:Registry Path="";Jet OLEDB:Database Password="";Jet OLEDB:Eng' +
      'ine Type=5;Jet OLEDB:Database Locking Mode=1;Jet OLEDB:Global Pa' +
      'rtial Bulk Ops=2;Jet OLEDB:Global Bulk Transactions=1;Jet OLEDB:' +
      'New Database Password="";Jet OLEDB:Create System Database=False;' +
      'Jet OLEDB:Encrypt Database=False;Jet OLEDB:Don'#39't Copy Locale on ' +
      'Compact=False;Jet OLEDB:Compact Without Replica Repair=False;Jet' +
      ' OLEDB:SFP=False'
    LoginPrompt = False
    Mode = cmShareDenyNone
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 656
    Top = 176
  end
  object qryBares: TADOQuery
    Connection = cn
    BeforePost = qryBaresBeforePost
    Parameters = <>
    SQL.Strings = (
      'select * from bares order by nome')
    Left = 592
    Top = 176
    object qryBaresCodigo: TAutoIncField
      FieldName = 'Codigo'
      ReadOnly = True
    end
    object qryBaresNome: TWideStringField
      FieldName = 'Nome'
      Size = 50
    end
    object qryBaresRua: TWideStringField
      FieldName = 'Rua'
      Size = 200
    end
    object qryBaresNumero: TWideStringField
      FieldName = 'Numero'
      Size = 10
    end
    object qryBaresBairro: TWideStringField
      FieldName = 'Bairro'
      Size = 50
    end
    object qryBaresPontoReferencia: TWideStringField
      FieldName = 'PontoReferencia'
      Size = 200
    end
    object qryBaresTelefone: TWideStringField
      FieldName = 'Telefone'
      Size = 15
    end
    object qryBaresSexta: TBooleanField
      FieldName = 'Sexta'
    end
    object qryBaresSabado: TBooleanField
      FieldName = 'Sabado'
    end
    object qryBaresDomingo: TBooleanField
      FieldName = 'Domingo'
    end
    object qryBaresToca: TWideStringField
      FieldName = 'Toca'
      Size = 200
    end
    object qryBaresEntradaCouver: TFloatField
      FieldName = 'EntradaCouver'
      DisplayFormat = '##,###,###,##0.00'
    end
    object qryBaresObs: TWideStringField
      FieldName = 'Obs'
      Size = 255
    end
    object qryBaresNota: TFloatField
      FieldName = 'Nota'
    end
    object qryBaresConheco: TBooleanField
      FieldName = 'Conheco'
    end
  end
  object DataSource1: TDataSource
    DataSet = qryBares
    Left = 496
    Top = 176
  end
  object qryBairros: TADOQuery
    Connection = cn
    Parameters = <>
    SQL.Strings = (
      
        'select "(Todos)" as Bairro from Bares union SELECT distinct Bair' +
        'ro FROM Bares ORDER BY Bairro;')
    Left = 376
    Top = 280
    object qryBairrosBairro: TWideStringField
      FieldName = 'Bairro'
      Size = 255
    end
  end
  object dsBairros: TDataSource
    DataSet = qryBairros
    Left = 440
    Top = 280
  end
end
