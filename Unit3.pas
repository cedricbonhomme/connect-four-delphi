unit Unit3;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls;

type
  TAboutBox3 = class(TForm)
    Panel1: TPanel;
    OKButton: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    procedure OKButtonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  AboutBox3: TAboutBox3;

implementation


{$R *.DFM}

procedure TAboutBox3.OKButtonClick(Sender: TObject);
begin
aboutbox3.visible:=false;
end;

end.
 
