//
//  ContentView.swift
//  KisilerUygulamasi
//
//  Created by Talha Pakdil on 10.02.2026.
//

import SwiftUI

struct Anasayfa: View {
    
  
    
  @State private var aramaKelimesi = ""
    
  @ObservedObject var viewmodel = AnasayfaViewModel()
    
    init(){
        
        let appearance = UINavigationBarAppearance()

        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance
        
    }
    
    
    
    
    var body: some View {
        
        NavigationStack{
            
            List{
                ForEach(viewmodel.kisilerListesi){ kisi in
                    NavigationLink(destination: KisiDetaySayfa(kisiler: kisi)) //icine herhangı bır widget koyulabılır
                    {
                       KisillerSatir(kisi: kisi)
                    }
                    
                }.onDelete(perform: sil)
                
            }.navigationTitle("Kişiler").navigationBarTitleDisplayMode( .large)
                .toolbar{
                    ToolbarItem(placement: .topBarTrailing){
                        NavigationLink( destination: KisiKayitSayfa()){
                            Image(systemName: "plus")
                        }
                    }
                    
                }
                
                
        }.onAppear(){
            
            viewmodel.kullaniciYukle( )
        }
            .searchable(text: $aramaKelimesi,prompt: "ara").onChange(of: aramaKelimesi){
            _ ,s in
                    viewmodel.ara(aramakelime: s)
        }
        
    }
    
    func sil(at offset:IndexSet){
        
        let kisi = viewmodel.kisilerListesi[offset.first!]
        viewmodel.kisilerListesi.remove(at: offset.first!)
        
        viewmodel.sil(kisiId: kisi.kisi_id!)
    }
}

#Preview {
    Anasayfa()
}
