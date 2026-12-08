//
//  ExampleTabView.swift
//  SwiftBeaconExample
//

import SwiftUI

struct ExampleTabView: View {
    var body: some View {
        TabView {
            ContentView()
                .tabItem {
                    Label("Playground", systemImage: "slider.horizontal.3")
                }

            LazyEvaluationView()
                .tabItem {
                    Label("Evaluation", systemImage: "function")
                }

            DependencyInjectionView()
                .tabItem {
                    Label("Injection", systemImage: "arrow.triangle.branch")
                }
        }
    }
}

struct ExampleTabView_Previews: PreviewProvider {
    static var previews: some View {
        ExampleTabView()
    }
}
