% Step 1: Baca Data dari Excel
filename = 'DATA PENJUALAN NEW FORMAT.xlsx';
opts = detectImportOptions(filename);
data = readtable(filename, opts);

% Step 2: Ambil Kolom Stok dan Total Penjualan
stok = data.STOK;
penjualan = data.PENJUALAN;

% Gabungkan ke input untuk evalfis (harus [stok, penjualan])
inputData = [stok penjualan];

% Step 3: Load FIS File
fis = readfis('restock_system.fis');


% Step 4: Evaluasi FIS
outputRestock = evalfis(fis, inputData);

% Step 5: Tambahkan hasil ke tabel
data.RestockResult = outputRestock;

% Step 6: Simpan ke Excel baru
writetable(data, 'HASIL_RESTOCK.xlsx');

disp('Proses selesai. Hasil disimpan di HASIL_RESTOCK.xlsx');
