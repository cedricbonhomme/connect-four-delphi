unit puissance4;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, StdCtrls, ExtCtrls, mmsystem;

type
  TCase = record      // type da la grille de jeu
    Color : Char;
    end;

type
  TForm1 = class(TForm)
    MainMenu1: TMainMenu;
    Fichier1: TMenuItem;
    Nouveaujeu1: TMenuItem;
    PANINIT: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Button1: TButton;
    PANJEU: TPanel;
    Bouton1: TButton;
    Bouton2: TButton;
    Bouton3: TButton;
    Bouton4: TButton;
    Bouton5: TButton;
    Bouton6: TButton;
    Bouton7: TButton;
    Quitter1: TMenuItem;
    Rglesdujeu1: TMenuItem;
    Rglesdujeu2: TMenuItem;
    Apropos1: TMenuItem;
    manche: TCheckBox;
    Edit3: TEdit;
    Button2: TButton;
    Mortsubite1: TMenuItem;
    Image1: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    img4: TImage;
    img5: TImage;
    img6: TImage;
    img7: TImage;
    img8: TImage;
    img9: TImage;
    img10: TImage;
    img11: TImage;
    img12: TImage;
    img13: TImage;
    img14: TImage;
    img15: TImage;
    img16: TImage;
    img17: TImage;
    img18: TImage;
    img19: TImage;
    img20: TImage;
    img21: TImage;
    img22: TImage;
    img23: TImage;
    img24: TImage;
    img25: TImage;
    img26: TImage;
    img27: TImage;
    img28: TImage;
    img29: TImage;
    img30: TImage;
    img31: TImage;
    img32: TImage;
    img33: TImage;
    img34: TImage;
    img35: TImage;
    img36: TImage;
    img37: TImage;
    img38: TImage;
    img39: TImage;
    img40: TImage;
    img41: TImage;
    img42: TImage;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    procedure Button1Click(Sender: TObject);
    procedure Nouveaujeu1Click(Sender: TObject);
    procedure Quitter1Click(Sender: TObject);
    procedure mancheClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Mortsubite1Click(Sender: TObject);
    procedure Bouton1Click(Sender: TObject);
    procedure Bouton2Click(Sender: TObject);
    procedure Bouton3Click(Sender: TObject);
    procedure Bouton4Click(Sender: TObject);
    procedure Bouton5Click(Sender: TObject);
    procedure Bouton6Click(Sender: TObject);
    procedure Bouton7Click(Sender: TObject);
    procedure Apropos1Click(Sender: TObject);
    procedure Rglesdujeu2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);

  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;

type joueur = record                                     // infos
     nom:string[15];                                     // sur
     tour:boolean; // qui doit jouer                     // les joueurs
     nbvict:integer;  // nb de vict des joueurs
     end;

var
  Form1: TForm1;
  tab : array[1..7,1..6] of TCase;            // tableau du jeu de type Tcase
  tabjoueur : array[1..2] of joueur;          //tableau des infos sur les joueurs
  h1, h2, h3, h4, h5, h6, h7 : integer;       // pour les hauteurs des 7 colonnes
  continue : boolean;                         // pour savoir s'il fo continuer à executer les test de victoire
  exaequo : boolean;                          // en cas d'égalité (pour la procedure egalité)
  incremente : boolean;                       // pour savoir s'il fo incrémenter l'ancienne variable h? après une victoire
  manches, partjou : integer;                 // nbre de manches choisies et de parties jouées
  procedure vidgrille;                        // initialise la grille lors de la première partie
  procedure manche;                           // si l'on a decidé de faire une manche
  procedure initialisation;                   // permet de réinitialiser le jeu pour une new partie simple, ou pour une manche
  procedure horiz(x, y : integer);            // test pour victoire --
  procedure vert(x, y : integer);             // test pour victoire I
  procedure diag(a, b : integer);             // test pour victoire / ou \
  procedure egalite;                          // test en cas d'egalité

implementation

uses Unit2, Unit3;    // unit2 :'à propos', unit3 :'aide'



{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);        // bouton valider
begin
tabjoueur[1].nom:=combobox1.text;
tabjoueur[2].nom:=combobox2.text;
if ((tabjoueur[1].nom='') or (tabjoueur[2].nom='')) then     // test pr savoir si les noms ne sont pas 'vides'
showmessage('Vous devez taper un nom.')
else if ((tabjoueur[1].nom) = (tabjoueur[2].nom)) then begin   // test pr savoir si les noms sont différents
showmessage('Les deux noms doivent être différents.') end
else if ((manche.state=cbChecked) and ((strtoint(edit3.text)<=0) or (strtoint(edit3.text)>99))) then begin
showmessage('Le nombre de parties doit être compris entre 1 et 99.') end   // test le nb de manches
else
    begin
    sndPlaySound('sons\debut.wav', SND_ASYNC);
    PANJEU.show;                     // charge le pannel de jeu
    continue:=true;                  // et initialise les différentes variables
    incremente:=true;
    PANJEU.Visible := true;
    Mortsubite1.enabled:=true;      // pour que l'on puisse cliquer sur 'mort subite'
    initialisation;
    if manche.state=cbChecked then         // Si on veut une manche :
       begin
       manches:=strtoint(edit3.text);      // _ on enregistre le nb de manche si 1 <=n b <= 99
       partjou:=0;                         // _ nb de partie jouer = 0
       form1.label4.visible:=true;         // _ label indiquant
       form1.label5.visible:=true;         // le nb de victoires par parties
       tabjoueur[1].nbvict:=0; tabjoueur[2].nbvict:=0; // et l'initialise a 0.
       form1.Label5.caption:=(tabjoueur[1].nom+' : '+inttostr(tabjoueur[1].nbvict)+' - '+tabjoueur[2].nom+' : '+inttostr(tabjoueur[2].nbvict));
       end;
    vidgrille;   // appel procedure vidgrille pour charger la grille du jeu
    end;
end;

procedure vidgrille;  // pour initialiser la grille du jeu
var
  i, j : integer;
begin
h1:=1; h2:=1; h3:=1; h4:=1; h5:=1; h6:=1; h7:=1;
  for i := 1 to 7 do
  begin
    for j := 1 to 6 do
    begin
         tab[i,j].color:='n';     // ttes les cases prennent la valeur nul
    end;
  end;
showmessage(tabjoueur[1].nom+', à toi de commencer');
form1.label3.caption:=(tabjoueur[1].nom+' à toi de jouer');
tabjoueur[1].tour:=true;
tabjoueur[2].tour:=false;
end;



procedure manche;            // est uniquement appelé si l'on veut faire plusieurs parties
var
   i, j : integer;
begin
continue:=false;
incremente:=false;
partjou:=partjou+1;         // incremente le nb de parties jouées
if (partjou < manches) or (manches=partjou) then
   begin
  for i := 1 to 7 do
      begin
    for j := 1 to 6 do
         begin
         tab[i,j].color:='n';
         end;
      end;
form1.img1.picture.LoadFromFile('images\cadre.bmp'); form1.img22.picture.LoadFromFile('images\cadre.bmp');
form1.img2.picture.LoadFromFile('images\cadre.bmp'); form1.img23.picture.LoadFromFile('images\cadre.bmp');
form1.img3.picture.LoadFromFile('images\cadre.bmp'); form1.img24.picture.LoadFromFile('images\cadre.bmp');
form1.img4.picture.LoadFromFile('images\cadre.bmp'); form1.img25.picture.LoadFromFile('images\cadre.bmp');
form1.img5.picture.LoadFromFile('images\cadre.bmp'); form1.img26.picture.LoadFromFile('images\cadre.bmp');
form1.img6.picture.LoadFromFile('images\cadre.bmp'); form1.img27.picture.LoadFromFile('images\cadre.bmp');
form1.img7.picture.LoadFromFile('images\cadre.bmp'); form1.img28.picture.LoadFromFile('images\cadre.bmp');
form1.img8.picture.LoadFromFile('images\cadre.bmp'); form1.img29.picture.LoadFromFile('images\cadre.bmp');
form1.img9.picture.LoadFromFile('images\cadre.bmp'); form1.img30.picture.LoadFromFile('images\cadre.bmp');
form1.img10.picture.LoadFromFile('images\cadre.bmp');form1.img31.picture.LoadFromFile('images\cadre.bmp');
form1.img11.picture.LoadFromFile('images\cadre.bmp');form1.img32.picture.LoadFromFile('images\cadre.bmp');
form1.img12.picture.LoadFromFile('images\cadre.bmp');form1.img33.picture.LoadFromFile('images\cadre.bmp');
form1.img13.picture.LoadFromFile('images\cadre.bmp');form1.img34.picture.LoadFromFile('images\cadre.bmp');
form1.img14.picture.LoadFromFile('images\cadre.bmp');form1.img35.picture.LoadFromFile('images\cadre.bmp');
form1.img15.picture.LoadFromFile('images\cadre.bmp');form1.img36.picture.LoadFromFile('images\cadre.bmp');
form1.img16.picture.LoadFromFile('images\cadre.bmp');form1.img37.picture.LoadFromFile('images\cadre.bmp');
form1.img17.picture.LoadFromFile('images\cadre.bmp');form1.img38.picture.LoadFromFile('images\cadre.bmp');
form1.img18.picture.LoadFromFile('images\cadre.bmp');form1.img39.picture.LoadFromFile('images\cadre.bmp');
form1.img19.picture.LoadFromFile('images\cadre.bmp');form1.img40.picture.LoadFromFile('images\cadre.bmp');
form1.img20.picture.LoadFromFile('images\cadre.bmp');form1.img41.picture.LoadFromFile('images\cadre.bmp');
form1.img21.picture.LoadFromFile('images\cadre.bmp');form1.img42.picture.LoadFromFile('images\cadre.bmp');
   end;
if ((tabjoueur[1].tour = true) and (exaequo = false)) then tabjoueur[1].nbvict:=tabjoueur[1].nbvict+1    // incrémente le nombre de
else if ((tabjoueur[2].tour = true) and (exaequo = false)) then tabjoueur[2].nbvict:=tabjoueur[2].nbvict+1;  // victoire selon le joueur qui vient de jouer
if (exaequo = true) then begin tabjoueur[1].nbvict:=tabjoueur[1].nbvict; tabjoueur[2].nbvict:=tabjoueur[2].nbvict;
h1:=1; h2:=1; h3:=1; h4:=1; h5:=1; h6:=1; h7:=1;
                         end;
if ((partjou < manches) and (exaequo = false)) then // si la manche n'est pas encore finie et pas d'egalité
     begin
     if (tabjoueur[1].tour=true) then begin sndPlaySound('sons\victory.wav', SND_ASYNC); showmessage(tabjoueur[1].nom+' tu as gagné '+inttostr(tabjoueur[1].nbvict)+' partie(s).') end
     else begin sndPlaySound('sons\victory.wav', SND_ASYNC); showmessage(tabjoueur[2].nom+' tu as gagné '+inttostr(tabjoueur[2].nbvict)+' partie(s).') end;
     form1.label5.caption:=(tabjoueur[1].nom+' : '+inttostr(tabjoueur[1].nbvict)+' - '+tabjoueur[2].nom+' : '+inttostr(tabjoueur[2].nbvict));
     h1:=1; h2:=1; h3:=1; h4:=1; h5:=1; h6:=1; h7:=1;   // réinitialisation des 'hauteurs' des 7 colonnes
     end;
if (manches = partjou) then      // si la manche est terminée
     begin
     showmessage('Vous avez joué '+inttostr(manches)+' parties.');
     if tabjoueur[1].nbvict > tabjoueur[2].nbvict then begin sndPlaySound('sons\Flawless.wav', SND_ASYNC); showmessage(tabjoueur[1].nom+' tu as gagné le droit de jouer contre un adversaire à ta taille.');  sndPlaySound('sons\fatality.wav', SND_ASYNC); showmessage(tabjoueur[2].nom+' que la honte s''abatte sur toi.'); end
     else if tabjoueur[2].nbvict > tabjoueur[1].nbvict then begin sndPlaySound('sons\Flawless.wav', SND_ASYNC); showmessage(tabjoueur[2].nom+' tu as gagné le droit de jouer contre un adversaire à ta taille.');  sndPlaySound('sons\fatality.wav', SND_ASYNC); showmessage(tabjoueur[1].nom+' que la honte s''abatte sur toi.'); end
     else if tabjoueur[2].nbvict = tabjoueur[1].nbvict then begin showmessage('Bravo, vous avez réussi à trouver l''équilibre. Try again...'); end;
     form1.PANJEU.visible := false;                         // on revient
     form1.PANINIT.visible := true;                         // a l'ecran
     form1.combobox1.text:='';                                  // de départ
     form1.combobox2.text:='';                                  // avec les paramètres
     form1.Mortsubite1.enabled:=false;                      // d'origines
     form1.manche.state:=CbUnchecked;
     form1.edit3.text:='Entrer le nombre de parties';
     form1.edit3.enabled:=false;
     end;
end;




procedure initialisation;     // procedure quirecharge les images sans pions pour la nouvelle partie
var                           // est appelé a chaque fois que l'on a fini de jouer une partie simple
    i,j:integer;              // ou à la fin d'une manche,
begin                         // c-a-d quand on clique sur valider.
for i := 1 to 7 do
  begin
  for j := 1 to 6 do
    begin
    tab[i,j].color:='n';
    end;
  end;
form1.img1.picture.LoadFromFile('images\cadre.bmp'); form1.img22.picture.LoadFromFile('images\cadre.bmp');
form1.img2.picture.LoadFromFile('images\cadre.bmp'); form1.img23.picture.LoadFromFile('images\cadre.bmp');
form1.img3.picture.LoadFromFile('images\cadre.bmp'); form1.img24.picture.LoadFromFile('images\cadre.bmp');
form1.img4.picture.LoadFromFile('images\cadre.bmp'); form1.img25.picture.LoadFromFile('images\cadre.bmp');
form1.img5.picture.LoadFromFile('images\cadre.bmp'); form1.img26.picture.LoadFromFile('images\cadre.bmp');
form1.img6.picture.LoadFromFile('images\cadre.bmp'); form1.img27.picture.LoadFromFile('images\cadre.bmp');
form1.img7.picture.LoadFromFile('images\cadre.bmp'); form1.img28.picture.LoadFromFile('images\cadre.bmp');
form1.img8.picture.LoadFromFile('images\cadre.bmp'); form1.img29.picture.LoadFromFile('images\cadre.bmp');
form1.img9.picture.LoadFromFile('images\cadre.bmp'); form1.img30.picture.LoadFromFile('images\cadre.bmp');
form1.img10.picture.LoadFromFile('images\cadre.bmp');form1.img31.picture.LoadFromFile('images\cadre.bmp');
form1.img11.picture.LoadFromFile('images\cadre.bmp');form1.img32.picture.LoadFromFile('images\cadre.bmp');
form1.img12.picture.LoadFromFile('images\cadre.bmp');form1.img33.picture.LoadFromFile('images\cadre.bmp');
form1.img13.picture.LoadFromFile('images\cadre.bmp');form1.img34.picture.LoadFromFile('images\cadre.bmp');
form1.img14.picture.LoadFromFile('images\cadre.bmp');form1.img35.picture.LoadFromFile('images\cadre.bmp');
form1.img15.picture.LoadFromFile('images\cadre.bmp');form1.img36.picture.LoadFromFile('images\cadre.bmp');
form1.img16.picture.LoadFromFile('images\cadre.bmp');form1.img37.picture.LoadFromFile('images\cadre.bmp');
form1.img17.picture.LoadFromFile('images\cadre.bmp');form1.img38.picture.LoadFromFile('images\cadre.bmp');
form1.img18.picture.LoadFromFile('images\cadre.bmp');form1.img39.picture.LoadFromFile('images\cadre.bmp');
form1.img19.picture.LoadFromFile('images\cadre.bmp');form1.img40.picture.LoadFromFile('images\cadre.bmp');
form1.img20.picture.LoadFromFile('images\cadre.bmp');form1.img41.picture.LoadFromFile('images\cadre.bmp');
form1.img21.picture.LoadFromFile('images\cadre.bmp');form1.img42.picture.LoadFromFile('images\cadre.bmp');
end;





procedure TForm1.Nouveaujeu1Click(Sender: TObject);  // arrêt d'une partie en cours
begin                                                // et revient à l'ecran de départ
    form1.PANJEU.visible := false;
    form1.PANINIT.visible := true;
    form1.combobox1.text:='';
    form1.combobox2.text:='';
    form1.Mortsubite1.enabled:=false;       // mort subite redevi1 inaccessible
    form1.manche.state:=CbUnchecked;
    form1.edit3.text:='Entrer le nombre de parties';
    form1.edit3.enabled:=false;
    form1.label4.visible:=false;
    form1.label5.caption:='';
    form1.label5.visible:=false;
end;



procedure TForm1.Quitter1Click(Sender: TObject);
begin
close;
end;


procedure TForm1.mancheClick(Sender: TObject);      // si l'on choisi de faire une manche
begin                                               // il faut rendre accessible la zone
if edit3.enabled=false then                         // où l'on entre le nb de partie
   edit3.enabled:=true
else
   edit3.enabled:=false;                            // ou la rendre inaccessible si on
   edit3.text:=('Entrer le nombre de parties');     // change d'avis
end;

procedure TForm1.Button2Click(Sender: TObject);     // bouton réinitialiser
begin
combobox1.text:='';
combobox2.text:='';
manche.state:=cbUnchecked;
edit3.text:=('Entrer le nombre de parties');
edit3.enabled:=false;
end;



procedure TForm1.Mortsubite1Click(Sender: TObject);   // procedure pour les poulles mouillées !
begin
sndPlaySound('sons\coward.wav', SND_ASYNC);
if tabjoueur[1].tour then begin showmessage('T''as du sang de poulet '+tabjoueur[1].nom+' !'); showmessage(tabjoueur[2].nom+' gagne par forfait.'); end
else begin showmessage('T''as du sang de poulet '+tabjoueur[2].nom+' !'); showmessage(tabjoueur[1].nom+' gagne par forfait.') end;
form1.PANJEU.visible := false;
form1.PANINIT.visible := true;
form1.combobox1.text:='';
form1.combobox2.text:='';
form1.Mortsubite1.enabled:=false;              // mort subite redevi1 inaccessible
form1.manche.state:=CbUnchecked;
form1.edit3.text:='Entrer le nombre de parties';
form1.edit3.enabled:=false;
form1.label4.visible:=false;
form1.label5.caption:='';
form1.label5.visible:=false;
end;





// ----------------- TESTS POUR LES VICTOIRES ------------------------------
   // Test horizontal

procedure horiz(x, y : integer);
var
  nb, i : integer;
begin
  nb := 0;
  for i := 1 to 7 do
  begin
    if tab[i,y].color = tab[x,y].color then
      inc(nb)
    else
      nb := 0;
    if nb = 4 then
    begin
    if form1.manche.state=cbChecked then begin manche; end;
    if ((tabjoueur[1].tour = true) and (continue = true)) then  begin form1.label3.caption:=('Vive '+tabjoueur[1].nom); sndPlaySound('sons\victory.wav', SND_ASYNC); showmessage(tabjoueur[1].nom+' a gagné !'); sndPlaySound('sons\rire.wav', SND_ASYNC); showmessage(tabjoueur[2].nom+' est trop nul !'); end
    else if ((tabjoueur[2].tour = true) and (continue= true)) then begin form1.label3.caption:=('Vive '+tabjoueur[2].nom); sndPlaySound('sons\victory.wav', SND_ASYNC); showmessage(tabjoueur[2].nom+' a gagné !'); sndPlaySound('sons\rire.wav', SND_ASYNC); showmessage(tabjoueur[1].nom+' est trop nul !'); end;
    if (form1.manche.state=cbUnchecked) then
    begin
    form1.PANJEU.visible := false;
    form1.PANINIT.visible := true;
    form1.combobox1.text:='';
    form1.combobox2.text:='';
    form1.Mortsubite1.enabled:=false;
    form1.manche.state:=CbUnchecked;
    form1.edit3.text:='Entrer le nombre de parties';
    form1.edit3.enabled:=false;
    end;
    end;
  end;
end;


    // Test vertical

procedure vert(x, y : integer);
begin
if (y>=4) then
   begin
    if ((tab[x,y-1].color = tab[x,y].color) and (tab[x,y-2].color = tab[x,y].color) and (tab[x,y-3].color = tab[x,y].color)) then
      begin
      if form1.manche.state=cbChecked then manche;
      if ((tabjoueur[1].tour = true) and (continue=true))  then  begin form1.label3.caption:=('Vive '+tabjoueur[1].nom); sndPlaySound('sons\victory.wav', SND_ASYNC); showmessage(tabjoueur[1].nom+' a gagné!'); sndPlaySound('sons\rire.wav', SND_ASYNC); showmessage(tabjoueur[2].nom+' est trop nul!'); end
      else if ((tabjoueur[2].tour = true) and (continue= true)) then begin form1.label3.caption:=('Vive '+tabjoueur[2].nom); sndPlaySound('sons\victory.wav', SND_ASYNC); showmessage(tabjoueur[2].nom+' a gagné !'); sndPlaySound('sons\rire.wav', SND_ASYNC); showmessage(tabjoueur[1].nom+' est trop nul !'); end;
      if (form1.manche.state=cbUnchecked) then
      begin
      form1.PANJEU.visible := false;
      form1.PANINIT.visible := true;
      form1.combobox1.text:='';
      form1.combobox2.text:='';
      form1.Mortsubite1.enabled:=false;
      form1.manche.state:=CbUnchecked;
      form1.edit3.text:='Entrer le nombre de parties';
      form1.edit3.enabled:=false;
      end;
      end;
   end;
end;


    // Test diagonale

procedure diag(a, b : integer);
var
  i, x, y, nb : integer;
  ok, result : boolean;
begin
  ok := false;
  result := false;
  for i := 1 to 7 do
    if ((tab[i,3].Color = 'r') or (tab[i,3].Color = 'j')) then
      ok := true;
  if ok then
  begin
    //
    //  pour les diagonales : /
    //
    for i := 1 to 4 do
    begin
      x := i;
      y := 1;
      nb := 0;
      while ((y <= 6) and (x <= 7)) do
      begin
        if tab[x,y].color = tab[a,b].color then
          inc(nb)
        else
          nb := 0;
        if ((nb = 4) and (continue = true)) then
          begin
          result := true;
          if form1.manche.state=cbChecked then begin manche; break; end;
          if ((tabjoueur[1].tour = true) and (continue=true)) then  begin form1.label3.caption:=('Vive '+tabjoueur[1].nom); sndPlaySound('sons\victory.wav', SND_ASYNC); showmessage(tabjoueur[1].nom+' a gagné!'); sndPlaySound('sons\rire.wav', SND_ASYNC); showmessage(tabjoueur[2].nom+' est trop nul!'); end
          else if ((tabjoueur[2].tour = true) and (continue=true)) then begin form1.label3.caption:=('Vive '+tabjoueur[2].nom); sndPlaySound('sons\victory.wav', SND_ASYNC); showmessage(tabjoueur[2].nom+' a gagné!'); sndPlaySound('sons\rire.wav', SND_ASYNC); showmessage(tabjoueur[1].nom+' est trop nul!');end;
          if (form1.manche.state=cbUnchecked) then
          begin
          form1.PANJEU.visible := false;
          form1.PANINIT.visible := true;
          form1.combobox1.text:='';
          form1.combobox2.text:='';
          form1.Mortsubite1.enabled:=false;
          form1.manche.state:=CbUnchecked;
          form1.edit3.text:='Entrer le nombre de parties';
          form1.edit3.enabled:=false;
          end;
          end;
        inc(x);
        inc(y);
      end;
    end;
    if result = false then
    begin
      for i := 2 to 3 do
      begin
        x := 1;
        y := i;
        nb := 0;
        while y <= 6 do
        begin
          if tab[x,y].color = tab[a,b].color then
            inc(nb)
          else
            nb := 0;
          if ((nb = 4) and (continue = true)) then
            begin
            result := true;
            if form1.manche.state=cbChecked then begin manche; break; end;
            if ((tabjoueur[1].tour = true) and (continue=true)) then  begin form1.label3.caption:=('Vive '+tabjoueur[1].nom); sndPlaySound('sons\victory.wav', SND_ASYNC); showmessage(tabjoueur[1].nom+' a gagné!'); sndPlaySound('sons\rire.wav', SND_ASYNC); showmessage(tabjoueur[2].nom+' est trop nul!'); end
            else if ((tabjoueur[2].tour = true) and (continue=true)) then  begin form1.label3.caption:=('Vive '+tabjoueur[2].nom); sndPlaySound('sons\victory.wav', SND_ASYNC); showmessage(tabjoueur[2].nom+' a gagné!'); sndPlaySound('sons\rire.wav', SND_ASYNC); showmessage(tabjoueur[1].nom+' est trop nul!'); end;
            if (form1.manche.state=cbUnchecked) then
            begin
            form1.PANJEU.visible := false;
            form1.PANINIT.visible := true;
            form1.combobox1.text:='';
            form1.combobox2.text:='';
            form1.Mortsubite1.enabled:=false;
            form1.manche.state:=CbUnchecked;
            form1.edit3.text:='Entrer le nombre de parties';
            form1.edit3.enabled:=false;
            end;
            end;
          inc(x);
          inc(y);
        end;
      end;
      if result = false then
      begin
        //
        //  pour les diagonales : \
        //
        for i := 4 to 7 do
        begin
          x := i;
          y := 1;
          nb := 0;
          while ((y <= 6) and (x >= 1)) do
          begin
            if tab[x,y].color = tab[a,b].color then
              inc(nb)
            else
              nb := 0;
            if ((nb = 4) and (continue = true)) then
              begin
              result := true;
              if form1.manche.state=cbChecked then begin manche; break; end;
              if ((tabjoueur[1].tour = true) and (continue=true)) then  begin form1.label3.caption:=('Vive '+tabjoueur[1].nom); sndPlaySound('sons\victory.wav', SND_ASYNC); showmessage(tabjoueur[1].nom+' a gagné!'); sndPlaySound('sons\rire.wav', SND_ASYNC); showmessage(tabjoueur[2].nom+' est trop nul!'); end
              else if ((tabjoueur[2].tour = true) and (continue=true)) then  begin form1.label3.caption:=('Vive '+tabjoueur[2].nom); sndPlaySound('sons\victory.wav', SND_ASYNC); showmessage(tabjoueur[2].nom+' a gagné!'); sndPlaySound('sons\rire.wav', SND_ASYNC); showmessage(tabjoueur[1].nom+' est trop nul!'); end;
              if (form1.manche.state=cbUnchecked) then
              begin
              form1.PANJEU.visible := false;
              form1.PANINIT.visible := true;
              form1.combobox1.text:='';
              form1.combobox2.text:='';
              form1.Mortsubite1.enabled:=false;
              form1.manche.state:=CbUnchecked;
              form1.edit3.text:='Entrer le nombre de parties';
              form1.edit3.enabled:=false;
              end;
              end;
            dec(x);
            inc(y);
          end;
        end;
        if result = false then
        begin
          for i := 2 to 3 do
          begin
            x := 7;
            y := i;
            nb := 0;
            while y <= 6 do
            begin
              if tab[x,y].color = tab[a,b].color then
                inc(nb)
              else
                nb := 0;
              if ((nb = 4) and (continue = true)) then
                begin
                if form1.manche.state=cbChecked then begin manche; break; end;
                if ((tabjoueur[1].tour = true) and (continue=true)) then  begin form1.label3.caption:=('Vive '+tabjoueur[1].nom); sndPlaySound('sons\victory.wav', SND_ASYNC); showmessage(tabjoueur[1].nom+' a gagné!'); sndPlaySound('sons\rire.wav', SND_ASYNC); showmessage(tabjoueur[2].nom+' est trop nul!'); end
                else if ((tabjoueur[2].tour = true) and (continue=true)) then  begin form1.label3.caption:=('Vive '+tabjoueur[2].nom); sndPlaySound('sons\victory.wav', SND_ASYNC); showmessage(tabjoueur[2].nom+' a gagné!'); sndPlaySound('sons\rire.wav', SND_ASYNC); showmessage(tabjoueur[1].nom+' est trop nul!'); end;
                if (form1.manche.state=cbUnchecked) then
                begin
                form1.PANJEU.visible := false;
                form1.PANINIT.visible := true;
                form1.combobox1.text:='';
                form1.combobox2.text:='';
                form1.Mortsubite1.enabled:=false;
                form1.manche.state:=CbUnchecked;
                form1.edit3.text:='Entrer le nombre de parties';
                form1.edit3.enabled:=false;
                end;
                end;
              dec(x);
              inc(y);
            end;
          end;
        end;
      end;
    end;
  end;
end;


    // En cas d'égalité :

procedure egalite;
var
   i, j, nb : integer;
   ok : boolean;
begin
nb:=0; ok:=false; exaequo:=false;
for i:=1 to 7 do
    if ((tab[i,6].color='r') or (tab[i,6].color='j')) then ok := true;
if (ok = true) then
   begin
   for i:= 1 to 7 do
       begin
       for j:=1 to 6 do
           begin
           if tab[i,j].color<>'n' then inc(nb);
           end;
       end;
   if ((nb = 42) and (continue = true)) then    // donc si égalité
      begin
      exaequo:=true;
      if form1.manche.state=cbChecked then begin manche; egalite; end;
      if ((tabjoueur[1].tour = true) and (continue=true)) then showmessage('Egalité !')
      else if ((tabjoueur[2].tour = true) and (continue=true)) then showmessage('Egalité !');
      if (form1.manche.state=cbUnchecked) then
      begin
      form1.PANJEU.visible := false;
      form1.PANINIT.visible := true;
      form1.combobox1.text:='';
      form1.combobox2.text:='';
      form1.Mortsubite1.enabled:=false;
      form1.manche.state:=CbUnchecked;
      form1.edit3.text:='Entrer le nombre de parties';
      form1.edit3.enabled:=false;
      end
      end;
end;
end;

// ------------------- FINS TESTS DE VICTOIRE ------------------------------






//         Les 7 procedures suivantes correspondent aux colonnes du jeu, elles
//permettent de placer les pions se lon les différentes hauteurs (h1, h2, ..., h7).
//Chaques procedure appelle les 4 fonction de test pour les victoires si continue = true
// c-a-d si on gagne une partie hors d'1 manche.
// Ces procedures determinent egalement à qui est le tour de joueur ...

procedure TForm1.Bouton1Click(Sender: TObject);
begin
if h1>6 then begin sndPlaySound('sons\stupid.wav', SND_ASYNC); showmessage('T''as pas vu que la colonne est pleine !'); end;
if (tabjoueur[1].tour = true) and (h1<7) then
   begin
   case h1 of
     1 : form1.img1.picture.LoadFromFile('images\jaune.bmp');
     2 : form1.img8.picture.LoadFromFile('images\jaune.bmp');
     3 : form1.img15.picture.LoadFromFile('images\jaune.bmp');
     4 : form1.img22.picture.LoadFromFile('images\jaune.bmp');
     5 : form1.img29.picture.LoadFromFile('images\jaune.bmp');
     6 : form1.img36.picture.LoadFromFile('images\jaune.bmp');
   end;
sndPlaySound('sons\drop.wav', SND_ASYNC);
tab[1,h1].color:='j';      // la case prend la valeur jaune
vert(1,h1);
if (continue = true) then horiz(1,h1);
if (continue = true) then diag(1,h1);
if (continue = true) then egalite;
if (incremente = false) then h1:=1 else inc(h1);  // on incrémente h1 uniqument si les test de victoire ne donnent rien, sinon h1 = 1
tabjoueur[1].tour:=false;  // joueur 1 ne peut plus jouer
tabjoueur[2].tour:=true;   // c'est au tour du joueur 2
form1.label3.caption:=(tabjoueur[2].nom+', à toi de jouer'); // indique le nom du joueur qui doit jouer
continue:=true;
incremente:=true;
end
else if (tabjoueur[2].tour = true) and (h1<7) then
   begin
   case h1 of
     1 : form1.img1.picture.LoadFromFile('images\rouge.bmp');
     2 : form1.img8.picture.LoadFromFile('images\rouge.bmp');
     3 : form1.img15.picture.LoadFromFile('images\rouge.bmp');
     4 : form1.img22.picture.LoadFromFile('images\rouge.bmp');
     5 : form1.img29.picture.LoadFromFile('images\rouge.bmp');
     6 : form1.img36.picture.LoadFromFile('images\rouge.bmp');
   end;
sndPlaySound('sons\drop.wav', SND_ASYNC);
tab[1,h1].color:='r';          // la case prend la valeur rouge
vert(1,h1);
if (continue = true) then horiz(1,h1);
if (continue = true) then diag(1,h1);
if (continue = true) then egalite;
if (incremente = false) then h1:=1 else inc(h1);
tabjoueur[1].tour:=true;
tabjoueur[2].tour:=false;
form1.label3.caption:=(tabjoueur[1].nom+', à toi de jouer');
continue:=true;
incremente:=true;
end;
end;





procedure TForm1.Bouton2Click(Sender: TObject);
begin
if h2>6 then begin sndPlaySound('sons\stupid.wav', SND_ASYNC); showmessage('T''as pas vu que la colonne est pleine !'); end;
if (tabjoueur[1].tour = true) and (h2<7) then
   begin
   case h2 of
     1 : form1.img2.picture.LoadFromFile('images\jaune.bmp');
     2 : form1.img9.picture.LoadFromFile('images\jaune.bmp');
     3 : form1.img16.picture.LoadFromFile('images\jaune.bmp');
     4 : form1.img23.picture.LoadFromFile('images\jaune.bmp');
     5 : form1.img30.picture.LoadFromFile('images\jaune.bmp');
     6 : form1.img37.picture.LoadFromFile('images\jaune.bmp');
   end;
sndPlaySound('sons\drop.wav', SND_ASYNC);
tab[2,h2].color:='j';
vert(2,h2);
if (continue = true) then horiz(2,h2);
if (continue = true) then diag(2,h2);
if (continue = true) then egalite;
if (incremente = false) then h2:=1 else inc(h2);
tabjoueur[1].tour:=false;
tabjoueur[2].tour:=true;
form1.label3.caption:=(tabjoueur[2].nom+', à toi de jouer');
continue:=true;
incremente:=true;
end
else if (tabjoueur[2].tour = true) and (h2<7) then
   begin
   case h2 of
     1 : form1.img2.picture.LoadFromFile('images\rouge.bmp');
     2 : form1.img9.picture.LoadFromFile('images\rouge.bmp');
     3 : form1.img16.picture.LoadFromFile('images\rouge.bmp');
     4 : form1.img23.picture.LoadFromFile('images\rouge.bmp');
     5 : form1.img30.picture.LoadFromFile('images\rouge.bmp');
     6 : form1.img37.picture.LoadFromFile('images\rouge.bmp');
   end;
sndPlaySound('sons\drop.wav', SND_ASYNC);
tab[2,h2].color:='r';
vert(2,h2);
if (continue = true) then horiz(2,h2);
if (continue = true) then diag(2,h2);
if (continue = true) then egalite;
if (incremente = false) then h2:=1 else inc(h2);
tabjoueur[1].tour:=true;
tabjoueur[2].tour:=false;
form1.label3.caption:=(tabjoueur[1].nom+', à toi de jouer');
continue:=true;
incremente:=true;
end;
end;





procedure TForm1.Bouton3Click(Sender: TObject);
begin
if h3>6 then begin sndPlaySound('sons\stupid.wav', SND_ASYNC); showmessage('T''as pas vu que la colonne est pleine !'); end;
if (tabjoueur[1].tour = true) and (h3<7) then
   begin
   case h3 of
     1 : form1.img3.picture.LoadFromFile('images\jaune.bmp');
     2: form1.img10.picture.LoadFromFile('images\jaune.bmp');
     3: form1.img17.picture.LoadFromFile('images\jaune.bmp');
     4: form1.img24.picture.LoadFromFile('images\jaune.bmp');
     5: form1.img31.picture.LoadFromFile('images\jaune.bmp');
     6: form1.img38.picture.LoadFromFile('images\jaune.bmp');
   end;
sndPlaySound('sons\drop.wav', SND_ASYNC);
tab[3,h3].color:='j';
vert(3,h3);
if (continue = true) then horiz(3,h3);
if (continue = true) then diag(3,h3);
if (continue = true) then egalite;
if (incremente = false) then h3:=1 else inc(h3);
tabjoueur[1].tour:=false;
tabjoueur[2].tour:=true;
form1.label3.caption:=(tabjoueur[2].nom+', à toi de jouer');
continue:=true;
incremente:=true;
end
else if (tabjoueur[2].tour = true) and (h3<7) then
   begin
   case h3 of
     1 : form1.img3.picture.LoadFromFile('images\rouge.bmp');
     2 : form1.img10.picture.LoadFromFile('images\rouge.bmp');
     3 : form1.img17.picture.LoadFromFile('images\rouge.bmp');
     4 : form1.img24.picture.LoadFromFile('images\rouge.bmp');
     5 : form1.img31.picture.LoadFromFile('images\rouge.bmp');
     6 : form1.img38.picture.LoadFromFile('images\rouge.bmp');
   end;
sndPlaySound('sons\drop.wav', SND_ASYNC);
tab[3,h3].color:='r';
vert(3,h3);
if (continue = true) then horiz(3,h3);
if (continue = true) then diag(3,h3);
if (continue = true) then egalite;
if (incremente = false) then h3:=1 else inc(h3);
tabjoueur[1].tour:=true;
tabjoueur[2].tour:=false;
form1.label3.caption:=(tabjoueur[1].nom+', à toi de jouer');
continue:=true;
incremente:=true;
end;
end;




procedure TForm1.Bouton4Click(Sender: TObject);
begin
if h4>6 then begin sndPlaySound('sons\stupid.wav', SND_ASYNC); showmessage('T''as pas vu que la colonne est pleine !'); end;
if (tabjoueur[1].tour = true) and (h4<7) then
   begin
   case h4 of
     1 : form1.img4.picture.LoadFromFile('images\jaune.bmp');
     2 : form1.img11.picture.LoadFromFile('images\jaune.bmp');
     3 : form1.img18.picture.LoadFromFile('images\jaune.bmp');
     4 : form1.img25.picture.LoadFromFile('images\jaune.bmp');
     5 : form1.img32.picture.LoadFromFile('images\jaune.bmp');
     6 : form1.img39.picture.LoadFromFile('images\jaune.bmp');
   end;
sndPlaySound('sons\drop.wav', SND_ASYNC);
tab[4,h4].color:='j';
vert(4,h4);
if (continue = true) then horiz(4,h4);
if (continue = true) then diag(4,h4);
if (continue = true) then egalite;
if (incremente = false) then h4:=1 else inc(h4);
tabjoueur[1].tour:=false;
tabjoueur[2].tour:=true;
form1.label3.caption:=(tabjoueur[2].nom+', à toi de jouer');
continue:=true;
incremente:=true;
end
else if (tabjoueur[2].tour = true) and (h4<7) then
   begin
   case h4 of
     1 : form1.img4.picture.LoadFromFile('images\rouge.bmp');
     2 : form1.img11.picture.LoadFromFile('images\rouge.bmp');
     3 : form1.img18.picture.LoadFromFile('images\rouge.bmp');
     4 : form1.img25.picture.LoadFromFile('images\rouge.bmp');
     5 : form1.img32.picture.LoadFromFile('images\rouge.bmp');
     6 : form1.img39.picture.LoadFromFile('images\rouge.bmp');
   end;
sndPlaySound('sons\drop.wav', SND_ASYNC);
tab[4,h4].color:='r';
vert(4,h4);
if (continue = true) then horiz(4,h4);
if (continue = true) then diag(4,h4);
if (continue = true) then egalite;
if (incremente = false) then h4:=1 else inc(h4);
tabjoueur[1].tour:=true;
tabjoueur[2].tour:=false;
form1.label3.caption:=(tabjoueur[1].nom+', à toi de jouer');
continue:=true;
incremente:=true;
end;
end;






procedure TForm1.Bouton5Click(Sender: TObject);
begin
if h5>6 then begin sndPlaySound('sons\stupid.wav', SND_ASYNC); showmessage('T''as pas vu que la colonne est pleine !'); end;
if (tabjoueur[1].tour = true) and (h5<7) then
   begin
   case h5 of
     1 : form1.img5.picture.LoadFromFile('images\jaune.bmp');
     2 : form1.img12.picture.LoadFromFile('images\jaune.bmp');
     3 : form1.img19.picture.LoadFromFile('images\jaune.bmp');
     4 : form1.img26.picture.LoadFromFile('images\jaune.bmp');
     5 : form1.img33.picture.LoadFromFile('images\jaune.bmp');
     6 : form1.img40.picture.LoadFromFile('images\jaune.bmp');
   end;
sndPlaySound('sons\drop.wav', SND_ASYNC);
tab[5,h5].color:='j';
vert(5,h5);
if (continue = true) then horiz(5,h5);
if (continue = true) then diag(5,h5);
if (continue = true) then egalite;
if (incremente = false) then h5:=1 else inc(h5);
tabjoueur[1].tour:=false;
tabjoueur[2].tour:=true;
form1.label3.caption:=(tabjoueur[2].nom+', à toi de jouer');
continue:=true;
incremente:=true;
end
else if (tabjoueur[2].tour = true) and (h5<7) then
   begin
   case h5 of
     1 : form1.img5.picture.LoadFromFile('images\rouge.bmp');
     2 : form1.img12.picture.LoadFromFile('images\rouge.bmp');
     3 : form1.img19.picture.LoadFromFile('images\rouge.bmp');
     4 : form1.img26.picture.LoadFromFile('images\rouge.bmp');
     5 : form1.img33.picture.LoadFromFile('images\rouge.bmp');
     6 : form1.img40.picture.LoadFromFile('images\rouge.bmp');
   end;
sndPlaySound('sons\drop.wav', SND_ASYNC);
tab[5,h5].color:='r';
vert(5,h5);
if (continue = true) then horiz(5,h5);
if (continue = true) then diag(5,h5);
if (continue = true) then egalite;
if (incremente = false) then h5:=1 else inc(h5);
tabjoueur[1].tour:=true;
tabjoueur[2].tour:=false;
form1.label3.caption:=(tabjoueur[1].nom+', à toi de jouer');
continue:=true;
incremente:=true;
end;
end;





procedure TForm1.Bouton6Click(Sender: TObject);
begin
if h6>6 then begin sndPlaySound('sons\stupid.wav', SND_ASYNC); showmessage('T''as pas vu que la colonne est pleine !'); end;
if (tabjoueur[1].tour = true) and (h6<7) then
   begin
   case h6 of
     1 : form1.img6.picture.LoadFromFile('images\jaune.bmp');
     2 : form1.img13.picture.LoadFromFile('images\jaune.bmp');
     3 : form1.img20.picture.LoadFromFile('images\jaune.bmp');
     4 : form1.img27.picture.LoadFromFile('images\jaune.bmp');
     5 : form1.img34.picture.LoadFromFile('images\jaune.bmp');
     6 : form1.img41.picture.LoadFromFile('images\jaune.bmp');
   end;
sndPlaySound('sons\drop.wav', SND_ASYNC);
tab[6,h6].color:='j';
vert(6,h6);
if (continue = true) then horiz(6,h6);
if (continue = true) then diag(6,h6);
if (continue = true) then egalite;
if (incremente = false) then h6:=1 else inc(h6);
tabjoueur[1].tour:=false;
tabjoueur[2].tour:=true;
form1.label3.caption:=(tabjoueur[2].nom+', à toi de jouer');
continue:=true;
incremente:=true;
end
else if (tabjoueur[2].tour = true) and (h6<7) then
   begin
   case h6 of
     1 : form1.img6.picture.LoadFromFile('images\rouge.bmp');
     2 : form1.img13.picture.LoadFromFile('images\rouge.bmp');
     3 : form1.img20.picture.LoadFromFile('images\rouge.bmp');
     4 : form1.img27.picture.LoadFromFile('images\rouge.bmp');
     5 : form1.img34.picture.LoadFromFile('images\rouge.bmp');
     6 : form1.img41.picture.LoadFromFile('images\rouge.bmp');
   end;
sndPlaySound('sons\drop.wav', SND_ASYNC);
tab[6,h6].color:='r';
vert(6,h6);
if (continue = true) then horiz(6,h6);
if (continue = true) then diag(6,h6);
if (continue = true) then egalite;
if (incremente = false) then h6:=1 else inc(h6);
tabjoueur[1].tour:=true;
tabjoueur[2].tour:=false;
form1.label3.caption:=(tabjoueur[1].nom+', à toi de jouer');
continue:=true;
incremente:=true;
end;
end;




procedure TForm1.Bouton7Click(Sender: TObject);
begin
if h7>6 then begin sndPlaySound('sons\stupid.wav', SND_ASYNC); showmessage('T''as pas vu que la colonne est pleine !'); end;
if (tabjoueur[1].tour = true) and (h7<7) then
   begin
   case h7 of
     1 : form1.img7.picture.LoadFromFile('images\jaune.bmp');
     2 : form1.img14.picture.LoadFromFile('images\jaune.bmp');
     3 : form1.img21.picture.LoadFromFile('images\jaune.bmp');
     4 : form1.img28.picture.LoadFromFile('images\jaune.bmp');
     5 : form1.img35.picture.LoadFromFile('images\jaune.bmp');
     6 : form1.img42.picture.LoadFromFile('images\jaune.bmp');
   end;
sndPlaySound('sons\drop.wav', SND_ASYNC);
tab[7,h7].color:='j';
vert(7,h7);
if (continue = true) then horiz(7,h7);
if (continue = true) then diag(7,h7);
if (continue = true) then egalite;
if (incremente = false) then h7:=1 else inc(h7);
tabjoueur[1].tour:=false;
tabjoueur[2].tour:=true;
form1.label3.caption:=(tabjoueur[2].nom+', à toi de jouer');
continue:=true;
incremente:=true;
end
else if (tabjoueur[2].tour = true) and (h7<7) then
   begin
   case h7 of
     1 : form1.img7.picture.LoadFromFile('images\rouge.bmp');
     2 : form1.img14.picture.LoadFromFile('images\rouge.bmp');
     3 : form1.img21.picture.LoadFromFile('images\rouge.bmp');
     4 : form1.img28.picture.LoadFromFile('images\rouge.bmp');
     5 : form1.img35.picture.LoadFromFile('images\rouge.bmp');
     6 : form1.img42.picture.LoadFromFile('images\rouge.bmp');
   end;
sndPlaySound('sons\drop.wav', SND_ASYNC);
tab[7,h7].color:='r';
vert(7,h7);
if (continue = true) then horiz(7,h7);
if (continue = true) then diag(7,h7);
if (continue = true) then egalite;
if (incremente = false) then h7:=1 else inc(h7);
tabjoueur[1].tour:=true;
tabjoueur[2].tour:=false;
form1.label3.caption:=(tabjoueur[1].nom+', à toi de jouer');
continue:=true;
incremente:=true;
end;
end;


// ---------FINS DES PROCEDURES REGISSANTS LES 7 BOUTONS DES COLONNES ---------



procedure TForm1.Apropos1Click(Sender: TObject);    // si on clique
begin
sndPlaySound('sons\the microsoft sound.wav', SND_ASYNC);                                               // sur à propos
aboutbox2.show;
end;

procedure TForm1.Rglesdujeu2Click(Sender: TObject);
begin
aboutbox3.show;
end;


procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
sndPlaySound('sons\byebye.wav', SND_SYNC);
end;


procedure TForm1.FormCreate(Sender: TObject);
begin
sndPlaySound('sons\salut.wav', SND_ASYNC);
end;

end.

