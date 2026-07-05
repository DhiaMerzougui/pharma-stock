program p_fiche;

uses
  Forms,
  fiche in 'fiche.pas' {Form1};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
