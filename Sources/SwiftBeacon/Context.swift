//
//  Context.swift
//
//  Created by Nazmi Yavuz on 9.12.2024.
//

import Foundation

struct Context {
    let file, function: String
    let line: Int
    /// The call site in `filename:line function` form, without the file's directory path.
    var description: String {
        return "\((file as NSString).lastPathComponent):\(line) \(function)"
    }
}
