//
//  KisiKayitViewModel.swift
//  KisilerUygulamasi
//
//  Created by Talha Pakdil on 17.02.2026.
//

import Foundation

class KisiKayitViewModel {

    let db: FMDatabase?

    init() {

        let veritabaniYolu = NSSearchPathForDirectoriesInDomains(
            .documentDirectory,
            .userDomainMask,
            true
        ).first!

        let hedefYol = URL(fileURLWithPath: veritabaniYolu)
            .appendingPathComponent("rehber.sqlite")

        db = FMDatabase(path: hedefYol.path)
    }

    func Kaydet(_ kisiAd: String, _ kisiTel: String) {

        db?.open()

        do {

            try db!.executeUpdate(
                "INSERT INTO kisiler (kisi_ad, kisi_tel) VALUES (?,?)",
                values: [kisiAd, kisiTel]
            )
            

        } catch {
            print(error.localizedDescription)
        }

        db?.close()
    }
    
    
}
