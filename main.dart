import 'dart:io';

import 'kendaraan.dart';

void main(){

    bool jalan = true;
    List <Kendaraan> daftarkendaraan = [];
    int nomor = 1;


    tampilmenu(){
        print('======================================================');
        print('------Sistem Manajemen Penyewaan Kendaraan (CLI)------');
        print('======================================================');
        print('1. Tambah Kendaraan');
        print('2. Lihat Kendaraan');
        print('3. Hapus Kendaraan');
        print('4. Keluar');
        print('======================================================');
    }

    tambahkendaraan(){
        print('==============================');
        print('-------Tambah Kendaraan-------');
        print('==============================');
        print('1. Mobil');
        print('2. Motor');
        print('==============================');
        stdout.write('Pilih Jenis Kendaraan : (1/2)');
        var inputkendaraan = int.parse(stdin.readLineSync()!); 
        switch(inputkendaraan){
            case 1 :
            stdout.write('Input Merk Mobil : ');
            var inputmobil = stdin.readLineSync()!;
            stdout.write('input Harga Sewa : ');
            var inputsewa = double.parse(stdin.readLineSync()!);
            stdout.write('Piihan Transmisi (1. Matic / 2. Manual) : ');
            var inputtrans = int.parse(stdin.readLineSync()!);
            stdout.write('Apakah kendaraan menggunakan asuransi tambahan (ya / tidak) : ');
            var verifasuran = stdin.readLineSync()!;
            var inputasuran = 0;
            if(verifasuran == 'ya'){
                stdout.write('Input Lama Sewa : ');
                var inputlama = int.parse(stdin.readLineSync()!);
                inputasuran = int.parse(stdin.readLineSync()!);
            }
            var transmisi;
            if(inputtrans == 1){
                transmisi = 'Matic';
            }else if(inputtrans == 2){
                transmisi = 'Manual';
            }else{
                transmisi = '';
            }

            

           

            
            
        
        }

}

}