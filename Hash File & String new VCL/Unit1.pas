unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Hash, System.IOUtils, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Buttons,
  System.ImageList, Vcl.ImgList, Vcl.Clipbrd;

type
  TForm1 = class(TForm)
    GroupBox1: TGroupBox;
    Edit1: TEdit;
    Panel1: TPanel;
    GroupBox2: TGroupBox;
    Edit2: TEdit;
    Label2: TLabel;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    StatusBar1: TStatusBar;
    SpeedButton1: TSpeedButton;
    Edit8: TEdit;
    Label3: TLabel;
    Label1: TLabel;
    Label19: TLabel;
    Edit9: TEdit;
    SpeedButton2: TSpeedButton;
    Label4: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    Edit10: TEdit;
    Label10: TLabel;
    Edit11: TEdit;
    Edit12: TEdit;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Edit13: TEdit;
    Edit14: TEdit;
    Label14: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Edit15: TEdit;
    Label15: TLabel;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    SpeedButton3: TSpeedButton;
    ImageList1: TImageList;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
    SpeedButton7: TSpeedButton;
    SpeedButton8: TSpeedButton;
    SpeedButton9: TSpeedButton;
    SpeedButton10: TSpeedButton;
    SpeedButton11: TSpeedButton;
    SpeedButton12: TSpeedButton;
    SpeedButton13: TSpeedButton;
    SpeedButton14: TSpeedButton;
    CheckBox1: TCheckBox;
    ComboBox1: TComboBox;
    Button1: TButton;
    Label16: TLabel;
    ComboBox2: TComboBox;
    Label17: TLabel;
    Button2: TButton;
    procedure Edit1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ComboBox1Change(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
    procedure SpeedButton7Click(Sender: TObject);
    procedure SpeedButton8Click(Sender: TObject);
    procedure SpeedButton9Click(Sender: TObject);
    procedure SpeedButton10Click(Sender: TObject);
    procedure SpeedButton11Click(Sender: TObject);
    procedure SpeedButton13Click(Sender: TObject);
    procedure SpeedButton14Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure Button1Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
  private
    { Private-Deklarationen }
    FSplitFileSize: Int64;
    procedure LoadButtonGlyphs;
  public
    { Public-Deklarationen }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}
// Determination of the exact file size in bytes
function GetFileSize(const AFile: string): Int64;
var
  SR: TSearchRec;
begin
  if FindFirst(AFile, 0, SR) = 0 then begin
    Int64Rec(Result).Lo := SR.FindData.nFileSizeLow;
    Int64Rec(Result).Hi := SR.FindData.nFileSizeHigh;
    System.SysUtils.FindClose(SR);
  end else
    Result := -1;
end;

// populate buttons with images from an image list
procedure TForm1.LoadButtonGlyphs;
var
  i: Integer;
  btn: TSpeedButton;
begin
  for i := 0 to ComponentCount - 1 do
  begin
    if Components[i] is TSpeedButton then
    begin
      // check whether the component is a SpeedButton
      btn := TSpeedButton(Components[i]);
      if (btn.Tag >= 0) and (btn.Tag < ImageList1.Count) then
      begin
        // emptying the glyph
        btn.Glyph.Assign(nil);
        // draw the image
        ImageList1.GetBitmap(btn.Tag, btn.Glyph);
      end;
    end;
  end;
end;

procedure TForm1.SpeedButton10Click(Sender: TObject);
begin
  Clipboard.AsText := Edit12.Text;
end;

procedure TForm1.SpeedButton11Click(Sender: TObject);
begin
  Clipboard.AsText := Edit15.Text;
end;

procedure TForm1.SpeedButton13Click(Sender: TObject);
begin
  Clipboard.AsText := Edit11.Text;
end;

procedure TForm1.SpeedButton14Click(Sender: TObject);
begin
  Clipboard.AsText := Edit13.Text;
end;

procedure TForm1.SpeedButton1Click(Sender: TObject);
begin
  Clipboard.AsText := Edit10.Text;
end;

// file calculation
procedure TForm1.SpeedButton2Click(Sender: TObject);
var
  ShaHex224, ShaHex256, ShaHex384, ShaHex512,
  ShaHex512_224, ShaHex512_256 : string;
  Md5Hex: string;
  JenkinsHash: Integer;
  HashSigned, HashVal : Integer;
  HashUnsigned, PositiveHash : Cardinal;  // or UInt32
  Hash: THashBobJenkins;
  HashInt, HashIntBob : Integer;
  HashHex, HashStr: string;
begin
  if OpenDialog1.Execute then
  begin
    Edit9.Text := ExtractFileName(OpenDialog1.FileName);

    // hash file defaut unicode calculate
    if ComboBox2.ItemIndex = 0 then
    begin
      try
        Edit10.Text := THashSHA1.GetHashStringFromFile(OpenDialog1.FileName);
        ShaHex224 := THashSHA2.GetHashStringFromFile(OpenDialog1.FileName, THashSHA2.TSHA2Version.SHA224);
        ShaHex256 := THashSHA2.GetHashStringFromFile(OpenDialog1.FileName, THashSHA2.TSHA2Version.SHA256);
        ShaHex384 := THashSHA2.GetHashStringFromFile(OpenDialog1.FileName, THashSHA2.TSHA2Version.SHA384);
        ShaHex512 := THashSHA2.GetHashStringFromFile(OpenDialog1.FileName, THashSHA2.TSHA2Version.SHA512);
        ShaHex512_224 := THashSHA2.GetHashStringFromFile(OpenDialog1.FileName, THashSHA2.TSHA2Version.SHA512_224);
        ShaHex512_256 := THashSHA2.GetHashStringFromFile(OpenDialog1.FileName, THashSHA2.TSHA2Version.SHA512_256);
        Md5Hex := THashMD5.GetHashStringFromFile(OpenDialog1.FileName);

        Edit2.Text := ShaHex224;
        Edit3.Text := ShaHex256;
        Edit4.Text := ShaHex384;
        Edit5.Text := ShaHex512;
        Edit6.Text := ShaHex512_224;
        Edit7.Text := ShaHex512_256;
        Edit8.Text := Md5Hex;

        HashSigned := THashFNV1a32.GetHashValue(OpenDialog1.FileName);
        HashUnsigned := Cardinal(HashSigned);
        Edit11.Text := THashFNV1a32.GetHashString(IntToStr(HashUnsigned));
        Edit12.Text := IntToHex(Cardinal(THashFNV1a32.GetHashValue(OpenDialog1.FileName)), 8);
      except
        on E: Exception do
          ShowMessage('Hash SHA failed : ' + E.Message);
      end;

      // Non-cryptographic hash
      try
        Hash := THashBobJenkins.Create;
        Hash.Update(OpenDialog1.FileName);
        HashInt := Hash.HashAsInteger;
        HashHex := Hash.HashAsString;

        Edit13.Text := THashBobJenkins.GetHashString(HashHex);
        HashVal := THashBobJenkins.GetHashValue(OpenDialog1.FileName);
        // Option 1: As an unsigned 32-bit number (0 to 4,294,967,295)
        PositiveHash := Cardinal(HashVal);
        Edit14.Text := IntToStr(PositiveHash);
        // Option 2: Remove the sign bit (0 to 2,147,483,647; remains an integer)
        HashVal := HashVal and $7FFFFFFF;
        Edit15.Text := IntToStr(HashVal);
      except
        on E: Exception do
          ShowMessage('Hash "BobJenkins" failed : ' + E.Message);
      end;
    end;

    // hash file utf-8 unicode calculate
    if ComboBox2.ItemIndex = 1 then
    begin
      try
        Edit10.Text := THashSHA1.GetHashStringFromFile(UTF8Encode(OpenDialog1.FileName));
        ShaHex224 := THashSHA2.GetHashStringFromFile(UTF8Encode(OpenDialog1.FileName), THashSHA2.TSHA2Version.SHA224);
        ShaHex256 := THashSHA2.GetHashStringFromFile(UTF8Encode(OpenDialog1.FileName), THashSHA2.TSHA2Version.SHA256);
        ShaHex384 := THashSHA2.GetHashStringFromFile(UTF8Encode(OpenDialog1.FileName), THashSHA2.TSHA2Version.SHA384);
        ShaHex512 := THashSHA2.GetHashStringFromFile(UTF8Encode(OpenDialog1.FileName), THashSHA2.TSHA2Version.SHA512);
        ShaHex512_224 := THashSHA2.GetHashStringFromFile(UTF8Encode(OpenDialog1.FileName), THashSHA2.TSHA2Version.SHA512_224);
        ShaHex512_256 := THashSHA2.GetHashStringFromFile(UTF8Encode(OpenDialog1.FileName), THashSHA2.TSHA2Version.SHA512_256);
        Md5Hex := THashMD5.GetHashStringFromFile(UTF8Encode(OpenDialog1.FileName));

        Edit2.Text := ShaHex224;
        Edit3.Text := ShaHex256;
        Edit4.Text := ShaHex384;
        Edit5.Text := ShaHex512;
        Edit6.Text := ShaHex512_224;
        Edit7.Text := ShaHex512_256;
        Edit8.Text := Md5Hex;

        HashSigned := THashFNV1a32.GetHashValue(UTF8Encode(OpenDialog1.FileName));
        HashUnsigned := Cardinal(HashSigned);
        Edit11.Text := THashFNV1a32.GetHashString(IntToStr(HashUnsigned));
        Edit12.Text := IntToHex(Cardinal(THashFNV1a32.GetHashValue(UTF8Encode(OpenDialog1.FileName))), 8);
      except
        on E: Exception do
          ShowMessage('Hash SHA failed : ' + E.Message);
      end;

      // Non-cryptographic hash
      try
        Hash := THashBobJenkins.Create;
        Hash.Update(UTF8Encode(OpenDialog1.FileName));
        HashInt := Hash.HashAsInteger;
        HashHex := Hash.HashAsString;

        Edit13.Text := THashBobJenkins.GetHashString(HashHex);
        HashVal := THashBobJenkins.GetHashValue(UTF8Encode(OpenDialog1.FileName));
        // Variante 1: Als vorzeichenlose 32-Bit-Zahl (0 bis 4.294.967.295)
        PositiveHash := Cardinal(HashVal);
        Edit14.Text := IntToStr(PositiveHash);
        // Variante 2: Vorzeichen-Bit abschneiden (0 bis 2.147.483.647, bleibt Integer)
        HashVal := HashVal and $7FFFFFFF;
        Edit15.Text := IntToStr(HashVal);
      except
        on E: Exception do
          ShowMessage('Hash "BobJenkins" failed : ' + E.Message);
      end;
    end;

    // display file size
    FSplitFileSize := GetFileSize(OpenDialog1.FileName);
    StatusBar1.Panels[3].Text := Format(' %.0n bytes', [FSplitFileSize * 1.0]);
    StatusBar1.Panels[1].Text := OpenDialog1.FileName;
  end;
end;

procedure TForm1.SpeedButton3Click(Sender: TObject);
begin
  Clipboard.AsText := Edit2.Text;
end;

procedure TForm1.SpeedButton4Click(Sender: TObject);
begin
  Clipboard.AsText := Edit3.Text;
end;

procedure TForm1.SpeedButton5Click(Sender: TObject);
begin
  Clipboard.AsText := Edit4.Text;
end;

procedure TForm1.SpeedButton6Click(Sender: TObject);
begin
  Clipboard.AsText := Edit5.Text;
end;

procedure TForm1.SpeedButton7Click(Sender: TObject);
begin
  Clipboard.AsText := Edit6.Text;
end;

procedure TForm1.SpeedButton8Click(Sender: TObject);
begin
  Clipboard.AsText := Edit7.Text;
end;

procedure TForm1.SpeedButton9Click(Sender: TObject);
begin
  Clipboard.AsText := Edit8.Text;
end;

// export hashes to file
procedure TForm1.Button1Click(Sender: TObject);
var
  SL: TStringList;
  i: Integer;
  s : string;
begin
  if SaveDialog1.Execute then
  begin
    // create memory access
    SL := TStringList.Create;
      try
        // Fill the list with the hashes and the names of the boxes.
        for i := 2 to 8  do
        begin
            s := TEdit(findcomponent('Edit' + IntToStr(i))).Text;
            SL.Add(TLabel(findcomponent('Label' + IntToStr(i))).Caption + ' : ' + s);
        end;
        for i := 10 to 15  do
        begin
            s := TEdit(findcomponent('Edit' + IntToStr(i))).Text;
            SL.Add(TLabel(findcomponent('Label' + IntToStr(i))).Caption + ' : ' + s);
        end;
        // export the list to *.ini file
        SL.SaveToFile(SaveDialog1.FileName);
      finally
        // release list in memory
        SL.Free;
      end;
  end;
end;

// clear all boxes
procedure TForm1.Button2Click(Sender: TObject);
var
  i : integer;
begin
  Edit1.Clear;
  for i := 2 to 15 do
       begin
          TEdit(findcomponent('Edit' + inttostr(i))).Clear;
       end;

  StatusBar1.Panels[1].Text := '';
  StatusBar1.Panels[3].Text := '0 bytes';
end;

procedure TForm1.CheckBox1Click(Sender: TObject);
begin
  if CheckBox1.Checked = true then
  begin
    SetWindowPos(Handle, HWND_TOPMOST, Left,Top, Width,Height,
             SWP_NOACTIVATE or SWP_NOMOVE or SWP_NOSIZE);
  end else begin
    SetWindowPos(Handle, HWND_TOPMOST, Left,Top, Width,Height,
             SWP_NOACTIVATE or SWP_NOMOVE or SWP_NOSIZE);
  end;
  StatusBar1.SetFocus;
end;

// type upper(lower case
procedure TForm1.ComboBox1Change(Sender: TObject);
var
  i : integer;
begin
  if ComboBox1.ItemIndex = 0 then
  begin
    for i := 2 to 15 do
       begin
          TEdit(findcomponent('Edit' + inttostr(i))).Text :=
            UpperCase(TEdit(findcomponent('Edit' + inttostr(i))).Text);
       end;
  end;

  if ComboBox1.ItemIndex = 1 then
  begin
    for i := 2 to 15 do
       begin
          TEdit(findcomponent('Edit' + inttostr(i))).Text :=
            LowerCase(TEdit(findcomponent('Edit' + inttostr(i))).Text);
       end;
  end;
end;

// calculate unicode hash string
procedure TForm1.Edit1Change(Sender: TObject);
var
  ShaHex224, ShaHex256, ShaHex384, ShaHex512,
  ShaHex512_224, ShaHex512_256 : string;
  Md5Hex: string;
  JenkinsHash: Integer;
  HashSigned, HashVal : Integer;
  HashUnsigned, PositiveHash : Cardinal;  // or UInt32
  Hash: THashBobJenkins;
  HashInt, HashIntBob : Integer;
  HashHex, HashStr: string;
begin
  // calculate lower hash strings default unicode
  if ComboBox2.ItemIndex = 0 then
  begin
    try
      Edit10.Text := THashSHA1.GetHashString(Edit1.Text);
      ShaHex224 := THashSHA2.GetHashString(Edit1.Text, THashSHA2.TSHA2Version.SHA224);
      ShaHex256 := THashSHA2.GetHashString(Edit1.Text, THashSHA2.TSHA2Version.SHA256);
      ShaHex384 := THashSHA2.GetHashString(Edit1.Text, THashSHA2.TSHA2Version.SHA384);
      ShaHex512 := THashSHA2.GetHashString(Edit1.Text, THashSHA2.TSHA2Version.SHA512);
      ShaHex512_224 := THashSHA2.GetHashString(Edit1.Text, THashSHA2.TSHA2Version.SHA512_224);
      ShaHex512_256 := THashSHA2.GetHashString(Edit1.Text, THashSHA2.TSHA2Version.SHA512_256);
      Md5Hex := THashMD5.GetHashString(Edit1.Text);

      Edit2.Text := ShaHex224;
      Edit3.Text := ShaHex256;
      Edit4.Text := ShaHex384;
      Edit5.Text := ShaHex512;
      Edit6.Text := ShaHex512_224;
      Edit7.Text := ShaHex512_256;
      Edit8.Text := Md5Hex;

      HashSigned := THashFNV1a32.GetHashValue(Edit1.Text);
      HashUnsigned := Cardinal(HashSigned);
      Edit11.Text := THashFNV1a32.GetHashString(IntToStr(HashUnsigned));
      Edit12.Text := IntToHex(Cardinal(THashFNV1a32.GetHashValue(Edit1.Text)), 8);
    except
      on E: Exception do
        ShowMessage('Hash SHA failed : ' + E.Message);
    end;

    // Non-cryptographic hash
    try
      Hash := THashBobJenkins.Create;
      Hash.Update(Edit1.Text);
      HashInt := Hash.HashAsInteger;
      HashHex := Hash.HashAsString;

      Edit13.Text := THashBobJenkins.GetHashString(HashHex);
      HashVal := THashBobJenkins.GetHashValue(Edit1.Text);
      // Option 1: As an unsigned 32-bit number (0 to 4,294,967,295)
      PositiveHash := Cardinal(HashVal);
      Edit14.Text := IntToStr(PositiveHash);
      // Option 2: Remove the sign bit (0 to 2,147,483,647; remains an integer)
      HashVal := HashVal and $7FFFFFFF;
      Edit15.Text := IntToStr(HashVal);
    except
      on E: Exception do
        ShowMessage('Hash "BobJenkins" failed : ' + E.Message);
    end;
  end;

  // calculate upper hash strings utf-8 unicode
  if ComboBox2.ItemIndex = 1 then
  begin
    try
      Edit10.Text := THashSHA1.GetHashString(UTF8Encode(Edit1.Text));
      ShaHex224 := THashSHA2.GetHashString(UTF8Encode(Edit1.Text), THashSHA2.TSHA2Version.SHA224);
      ShaHex256 := THashSHA2.GetHashString(UTF8Encode(Edit1.Text), THashSHA2.TSHA2Version.SHA256);
      ShaHex384 := THashSHA2.GetHashString(UTF8Encode(Edit1.Text), THashSHA2.TSHA2Version.SHA384);
      ShaHex512 := THashSHA2.GetHashString(UTF8Encode(Edit1.Text), THashSHA2.TSHA2Version.SHA512);
      ShaHex512_224 := THashSHA2.GetHashString(UTF8Encode(Edit1.Text), THashSHA2.TSHA2Version.SHA512_224);
      ShaHex512_256 := THashSHA2.GetHashString(UTF8Encode(Edit1.Text), THashSHA2.TSHA2Version.SHA512_256);
      Md5Hex := THashMD5.GetHashString(UTF8Encode(Edit1.Text));

      Edit2.Text := ShaHex224;
      Edit3.Text := ShaHex256;
      Edit4.Text := ShaHex384;
      Edit5.Text := ShaHex512;
      Edit6.Text := ShaHex512_224;
      Edit7.Text := ShaHex512_256;
      Edit8.Text := Md5Hex;

      HashSigned := THashFNV1a32.GetHashValue(UTF8Encode(Edit1.Text));
      HashUnsigned := Cardinal(HashSigned);
      Edit11.Text := THashFNV1a32.GetHashString(IntToStr(HashUnsigned));
      Edit12.Text := IntToHex(Cardinal(THashFNV1a32.GetHashValue(Edit1.Text)), 8);
    except
      on E: Exception do
        ShowMessage('Hash SHA failed : ' + E.Message);
    end;

    // Non-cryptographic hash
    try
      Hash := THashBobJenkins.Create;
      Hash.Update(UTF8Encode(Edit1.Text));
      HashInt := Hash.HashAsInteger;
      HashHex := Hash.HashAsString;

      Edit13.Text := THashBobJenkins.GetHashString(UTF8Encode(HashHex));
      HashVal := THashBobJenkins.GetHashValue(Edit1.Text);
      // Option 1: As an unsigned 32-bit number (0 to 4,294,967,295)
      PositiveHash := Cardinal(HashVal);
      Edit14.Text := IntToStr(PositiveHash);
      // Option 2: Remove the sign bit (0 to 2,147,483,647; remains an integer)
      HashVal := HashVal and $7FFFFFFF;
      Edit15.Text := IntToStr(HashVal);
    except
      on E: Exception do
        ShowMessage('Hash "BobJenkins" failed : ' + E.Message);
    end;
  end;
  ComboBox1.OnChange(sender);
end;

// clear the boxes if no string exists
procedure TForm1.Edit1KeyPress(Sender: TObject; var Key: Char);
var
  i : integer;
begin
  if Edit1.Text = '' then
  begin
    for i := 2 to 15 do
       begin
          TEdit(findcomponent('Edit' + inttostr(i))).Clear;
       end;

    StatusBar1.Panels[1].Text := '';
    StatusBar1.Panels[3].Text := '0 kb';
  end;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  // load the glyphs from the ImageList into the buttons
  LoadButtonGlyphs;
  // optional: cleanly delete the previous image
  SpeedButton2.Glyph := nil;
  // Load index 0 from the ImageList
  ImageList1.GetBitmap(1, SpeedButton2.Glyph);
end;

end.
