//
//  KisiDetayViewModel.swift
//  KisilerUygulamasi
//
//  Created by Talha Pakdil on 17.02.2026.
//

import Foundation


class KisiDetayViewModel {
    
    let db:FMDatabase?
    
    init(){
       
        let veritabaniYolu = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true).first!
        let hedefYol = URL(fileURLWithPath: veritabaniYolu).appendingPathComponent("rehber.sqlite")
        db = FMDatabase(path: hedefYol.path)
        
    }
    
    
    func guncelle(_ kisiId:Int,_ kisiAd: String, _ kisiTel: String){
        
        db?.open()



do{
    
    try db!.executeUpdate("UPDATE kisiler set kisi_ad =?, kisi_tel =? where kisi_id =?", values: [kisiAd,kisiTel,kisiId])
    
   
}
catch{
    print(error.localizedDescription)
}



        db?.close()
        
    }
}
