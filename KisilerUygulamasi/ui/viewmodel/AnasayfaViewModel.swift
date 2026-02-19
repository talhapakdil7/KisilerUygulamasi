//
//  AnasayfaViewModel.swift
//  KisilerUygulamasi
//
//  Created by Talha Pakdil on 17.02.2026.
//

import Foundation
import Combine


class AnasayfaViewModel : ObservableObject{
    
    @Published  var kisilerListesi = [Kisiler]()
    
    let db:FMDatabase?
    
    init(){
       
        let veritabaniYolu = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true).first!
        let hedefYol = URL(fileURLWithPath: veritabaniYolu).appendingPathComponent("rehber.sqlite")
        db = FMDatabase(path: hedefYol.path)
        
    }
    
    func kullaniciYukle(){
        
            
                 
                db?.open()
        
        var liste = [Kisiler]()
        
        do{
            
            let result = try db!.executeQuery("SELECT * FROM kisiler", values: nil)
            
            while result.next(){
                
                let kisi_id = Int(result.string(forColumn: "kisi_id"))!
                let kisi_ad = result.string(forColumn: "kisi_ad")!
                let kisi_tel = result.string(forColumn: "kisi_tel")!
                
                
                let yeniKisi = Kisiler(kisi_id: kisi_id, kisi_ad: kisi_ad, kisi_tel: kisi_tel)
                
                liste.append(yeniKisi)
                
                
               
            }
            
        }
        catch{
            print(error.localizedDescription)
        }
        
        self.kisilerListesi = liste
        
                db?.close()
                

        
    }
    
    
    func sil(kisiId:Int)
    {
        db?.open()

var liste = [Kisiler]()

do{
    
    let result = try db!.executeQuery("DELETE FROM kisiler where kisi_id = ?", values: [kisiId])
    
    while result.next(){
        
        let kisi_id = Int(result.string(forColumn: "kisi_id"))!
        let kisi_ad = result.string(forColumn: "kisi_ad")!
        let kisi_tel = result.string(forColumn: "kisi_tel")!
        
        
        let yeniKisi = Kisiler(kisi_id: kisi_id, kisi_ad: kisi_ad, kisi_tel: kisi_tel)
        
        liste.append(yeniKisi)
        
        
       
    }
    
}
catch{
    print(error.localizedDescription)
}

self.kisilerListesi = liste

        db?.close()
        
      
    }
    
    
    func ara(aramakelime:String){
        
        db?.open()

var liste = [Kisiler]()

do{
    
    let result = try db!.executeQuery("SELECT * FROM kisiler where kisi_ad like ?", values: ["%\(aramakelime)%"])
  
    kullaniciYukle()
}
catch{
    print(error.localizedDescription)
}

self.kisilerListesi = liste

        db?.close()
        
    }
}
