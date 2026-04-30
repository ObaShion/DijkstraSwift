//
//  File.swift
//  DijkstraSwift
//
//  Created by 大場史温 on 2026/04/30.
//

import Foundation

@main
struct main {
    static func main(){
        let graph = [[Edge(to: 1, cost: 5), Edge(to: 2, cost: 1), Edge(to: 3, cost: 4)], // 0
                     [Edge(to: 4, cost: 2)], // 1
                     [Edge(to: 3, cost: 2)], // 2
                     [Edge(to: 4, cost: 5), Edge(to: 5, cost: 6)], // 3
                     [Edge(to: 6, cost: 1), Edge(to: 7, cost: 3)], // 4
                     [Edge(to: 7, cost: 2)], // 5
                     [Edge(to: 7, cost: 4)], // 6
                     []
        ]
        
        let path = dijkstra(graph: graph, start: 0, goal: nodes.count - 1)
        print(path)
    }
}

