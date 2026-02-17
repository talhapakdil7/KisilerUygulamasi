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
    
    
    func kullaniciYukle(){
        
                var liste = [Kisiler]()
                let k1 = Kisiler(kisi_id: 1, kisi_ad: "ahmet", kisi_tel: "121212")
                let k2 = Kisiler(kisi_id: 2, kisi_ad: "asdsads", kisi_tel: "121212")
                let k3 = Kisiler(kisi_id: 3, kisi_ad: "adasd", kisi_tel: "3333")
                
                liste.append(k1)
                liste.append(k2)
                liste.append(k3)
                
                kisilerListesi = liste
                

        
    }
    
    
    func sil(kisiId:Int)
    {
    
        print("kişiyi sil \(kisiId)")
    }
    
    
    func ara(aramakelime:String){
        
        print("\(aramakelime) arandı")
    }
}
