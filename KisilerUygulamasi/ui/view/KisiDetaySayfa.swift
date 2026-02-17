//
//  KisiDetaySayfa.swift
//  KisilerUygulamasi
//
//  Created by Talha Pakdil on 10.02.2026.
//

import SwiftUI

struct KisiDetaySayfa: View {
    
    @State private var kisiAd = ""
    @State private var kisiTel = ""
    
    var kisiler = Kisiler()
    
   var viewmodel = KisiDetayViewModel()
    
    var body: some View {
        
        VStack(spacing: 100){
            
            TextField("kisi ad", text: $kisiAd).textFieldStyle(RoundedBorderTextFieldStyle()).padding(10)
            
            TextField("kisi tel", text: $kisiTel).textFieldStyle(RoundedBorderTextFieldStyle()).padding(10)
            
            
            Button("güncelle"){
                viewmodel.guncelle(kisiler.kisi_id!, kisiler.kisi_ad!, kisiler.kisi_tel!)
            }
            
            
        }.navigationTitle("Kişi Detay")
            .onAppear{
                
                kisiAd = kisiler.kisi_ad!
                kisiTel = kisiler.kisi_tel!
               
            }
    }
  
}

#Preview {
    KisiDetaySayfa()
}
