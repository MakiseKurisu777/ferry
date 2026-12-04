import Foundation

/// 内置推荐音源。每个源带三个镜像，按顺序尝试，避免国内直连 raw 失败。
struct FerryRecommendedSource: Identifiable, Hashable {
    let id: String
    let name: String
    let note: String
    let mirrors: [String]

    static let all: [FerryRecommendedSource] = [
        .init(id: "xinglan", name: "星澜聚合", note: "mp3 320k，实测最快",
              mirrors: mirrors(owner: "pdone", repo: "lx-music-source", path: "xinglan/latest.js")),
        .init(id: "nianxin", name: "念心", note: "mp3，稳定",
              mirrors: mirrors(owner: "hwxlikemi", repo: "lxs", path: "念心音源-V1.0.1.js")),
        .init(id: "fish", name: "Fish", note: "m4a 320k，备用",
              mirrors: mirrors(owner: "pdone", repo: "lx-music-source", path: "fish/latest.js")),
        .init(id: "qingliang", name: "轻量", note: "m4a 128k，兜底",
              mirrors: mirrors(owner: "pdone", repo: "lx-music-source", path: "qingliang/latest.js")),
        .init(id: "helloworld", name: "HelloWorld", note: "flac，偶尔超时",
              mirrors: mirrors(owner: "pdone", repo: "lx-music-source", path: "helloworld/latest.js")),
    ]

    private static func mirrors(owner: String, repo: String, path: String) -> [String] {
        let encoded = path.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? path
        return [
            "https://cdn.jsdelivr.net/gh/\(owner)/\(repo)@main/\(encoded)",
            "https://gh-proxy.com/https://raw.githubusercontent.com/\(owner)/\(repo)/main/\(encoded)",
            "https://raw.githubusercontent.com/\(owner)/\(repo)/main/\(encoded)",
        ]
    }
}

/// 平台 key → 中文名，用于音源卡片。
enum FerryPlatformName {
    static func display(_ key: String) -> String {
        switch key {
        case "wy": return "网易云"
        case "tx": return "QQ"
        case "kg": return "酷狗"
        case "kw": return "酷我"
        case "mg": return "咪咕"
        case "qs": return "汽水"
        case "local": return "本地"
        default: return key.uppercased()
        }
    }

    static func summary(_ capabilities: [String: [String]]?) -> String {
        let keys = (capabilities ?? [:]).keys.filter { $0 != "local" }
            .sorted { display($0) < display($1) }
        return keys.map(display).joined(separator: " · ")
    }
}
