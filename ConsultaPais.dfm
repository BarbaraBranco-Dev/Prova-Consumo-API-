object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object edtNomePais: TEdit
    Left = 24
    Top = 81
    Width = 121
    Height = 23
    TabOrder = 0
  end
  object btnConsultar: TButton
    Left = 302
    Top = 80
    Width = 75
    Height = 25
    Caption = 'Consultar'
    TabOrder = 1
    OnClick = btnConsultarClick
  end
  object edtNomeOficial: TEdit
    Left = 148
    Top = 136
    Width = 229
    Height = 23
    ReadOnly = True
    TabOrder = 2
  end
  object edtCapital: TEdit
    Left = 148
    Top = 165
    Width = 229
    Height = 23
    ReadOnly = True
    TabOrder = 3
  end
  object edtRegiao: TEdit
    Left = 148
    Top = 194
    Width = 229
    Height = 23
    ReadOnly = True
    TabOrder = 4
  end
  object edtPopulacao: TEdit
    Left = 148
    Top = 223
    Width = 229
    Height = 23
    ReadOnly = True
    TabOrder = 5
  end
  object edtMoeda: TEdit
    Left = 148
    Top = 252
    Width = 229
    Height = 23
    ReadOnly = True
    TabOrder = 6
  end
  object txtNomeOficial: TStaticText
    Left = 24
    Top = 136
    Width = 118
    Height = 19
    Caption = 'Nome Oficial do Pa'#237's:'
    TabOrder = 7
  end
  object txtCapital: TStaticText
    Left = 98
    Top = 165
    Width = 44
    Height = 19
    Caption = 'Capital:'
    TabOrder = 8
  end
  object txtRegiao: TStaticText
    Left = 99
    Top = 194
    Width = 43
    Height = 19
    Caption = 'Regi'#227'o:'
    TabOrder = 9
  end
  object txtPopulacao: TStaticText
    Left = 79
    Top = 223
    Width = 63
    Height = 19
    Caption = 'Popula'#231#227'o:'
    TabOrder = 10
  end
  object txtMoeda: TStaticText
    Left = 98
    Top = 256
    Width = 44
    Height = 19
    Caption = 'Moeda:'
    TabOrder = 11
  end
  object txtInforme: TStaticText
    Left = 24
    Top = 56
    Width = 283
    Height = 19
    Caption = 'Informe nome do Pa'#237's que deseja obter informa'#231#245'es:'
    TabOrder = 12
  end
end
