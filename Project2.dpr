program Project2;

uses
  Forms,
  puissance4 in 'puissance4.pas' {Form1},
  About in '..\..\..\..\..\PROGRAM FILES\BORLAND\DELPHI4\OBJREPOS\ABOUT.pas' {AboutBox},
  Unit1 in 'Unit1.pas' {AboutBox1},
  Unit2 in 'Unit2.pas' {AboutBox2},
  Unit3 in 'Unit3.pas' {AboutBox3};

{$R *.RES}

begin
  Application.Initialize;
  Application.Title := 'Puissance 4';
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TAboutBox1, AboutBox1);
  Application.CreateForm(TAboutBox2, AboutBox2);
  Application.CreateForm(TAboutBox3, AboutBox3);
  Application.Run;
end.
