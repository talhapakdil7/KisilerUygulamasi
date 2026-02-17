//
//  Kisiler.swift
//  KisilerUygulamasi
//
//  Created by Talha Pakdil on 10.02.2026.
//

import Foundation


class Kisiler:Identifiable { //listeleme işlemi için
    
    var kisi_id:Int?
    var kisi_ad:String?
    var kisi_tel:String?
    
    init() {
        
    }
    
    init(kisi_id: Int, kisi_ad: String, kisi_tel: String) {
        self.kisi_id = kisi_id
        self.kisi_ad = kisi_ad
        self.kisi_tel = kisi_tel
    }
}
