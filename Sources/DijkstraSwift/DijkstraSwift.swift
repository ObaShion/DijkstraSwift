// The Swift Programming Language
// https://docs.swift.org/swift-book

// 以下を参考に実装：
// https://youtu.be/X1AsMlJdiok?si=JntMqPnUbIyHwyL1

import CoreLocation

struct Edge {
    let to: Int // どこに
    let cost: Int // いくらコストがかかるか
}


// dijkstra
func dijkstra(graph: [[Edge]], start: Int, goal: Int) -> [Int] {
    let n: Int = graph.count // グラフのノードの数
    var dist = Array(repeating: Int.max, count: n) // 各ノードとの距離が無限大
    var visited = Array(repeating: false, count: n) // 確定したかどうか
    var prev = Array(repeating: -1, count: n)
    
    dist[start] = 0 // 始点に0を書き込む [0, ∞, ∞, ∞, ...]
    
    for _ in 0..<n {
        
        var minDist = Int.max
        var nodeIndex = -1
        
        // 最もコストが小さい頂点を探す
        for i in 0..<n {
            if !visited[i] && dist[i] < minDist {
                minDist = dist[i]
                nodeIndex = i
            }
        }
        
        if nodeIndex == -1 { break } // ノードが一つしかない場合
        visited[nodeIndex] = true
        
        // 隣接するノードの値を更新
        for edge in graph[nodeIndex] {
            let newDist = edge.cost + dist[nodeIndex]
            if newDist < dist[edge.to] {
                dist[edge.to] = newDist
                prev[edge.to] = nodeIndex
            }
        }
    }
    let path = reconstructPath(prev: prev, start: start, goal: goal)
    return path
}

// 経路の復元
func reconstructPath(prev: [Int], start: Int, goal: Int) -> [Int] {
    var path: [Int] = []
    var current = goal
    
    while current != -1 {
        path.append(current)
        current = prev[current]
    }
    
    return path.reversed()
}

// 緯度経度から距離を測定してコストを決定
func NodeToGraph(Nodes: [CLLocation]) -> [[Edge]] {
    let n = Nodes.count
    var graph: [[Edge]] = Array(repeating: [], count: n)
    
    for i in 0..<n {
        for j in 0..<n {
            if i == j { continue }
            
            let distance = Nodes[i].distance(from: Nodes[j])
            let cost = Int(distance)
            
            graph[i].append(Edge(to: j, cost: cost))
        }
    }
    return graph
}
