program kasir;
uses wincrt;

var
  Minyak, Beras, Gula, Kecap, Telur, pembelian, total : LongInt;
  jlhminyak, jlhberas, jlhgula, jlhkecap, jlhtelur : integer;
  member : string;
  pajak : real;
  alatpembayaran : string;

begin
  writeln ();
  Minyak := 20000;
  Beras := 25000;
  Gula := 18000;
  Kecap := 15000;
  Telur := 3000;

  writeln(' DAFTAR HARGA BARANG ');
  writeln('1. Minyak : Rp', Minyak);
  writeln('2. Beras  : Rp', Beras);
  writeln('3. Gula   : Rp', Gula);
  writeln('4. Kecap  : Rp', Kecap);
  writeln('5. Telur  : Rp', Telur);
  writeln('');
  writeln;

  
  write('Kamu beli minyak berapa? '); 
  readln(jlhminyak);
  write('Kamu beli beras berapa? '); 
  readln(jlhberas);
  write('Kamu beli gula berapa? '); 
  readln(jlhgula);
  write('Kamu beli kecap berapa? '); 
  readln(jlhkecap);
  write('Kamu beli telur berapa? '); 
  readln(jlhtelur);

  
  pembelian := (jlhminyak * Minyak) + (jlhberas * Beras) + (jlhgula * Gula) + (jlhkecap * Kecap) + (jlhtelur * Telur);

  writeln;
  write('Apakah kamu member? (ya / tidak): ');
  readln(member);

  if (member = 'ya') then
    pajak := 0
  else
    pajak := pembelian * 0.1;

  total := pembelian + round(pajak);

  
  if pembelian > 200000 then
    total := total - 15000;

  writeln;

  write('Kamu pakai alat pembayaran apa? (qris/debit/tunai): ');
  readln(alatpembayaran);


  if alatpembayaran = 'qris' then
    total := total - 10000
  else if alatpembayaran = 'debit' then
    total := total - 15000
  else if alatpembayaran = 'tunai' then
    total := total - 5000;

  writeln;
  writeln(' STRUK BELANJA ');
  writeln('Total sebelum potongan & pajak : Rp', pembelian);
  writeln('Pajak                           : Rp', round(pajak));
  writeln('Total akhir setelah potongan     : Rp', total);


  if (member = 'ya') or (member = 'Y') then
    writeln('Status pelanggan : Member')
  else
    writeln('Status pelanggan : Bukan Member');

  writeln('Metode pembayaran : ', alatpembayaran);
  writeln;

  readln;
end.