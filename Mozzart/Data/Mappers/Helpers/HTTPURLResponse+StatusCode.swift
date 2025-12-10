//
//  HTTPURLResponse+StatusCode.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

extension HTTPURLResponse {
    private static let OK_200 = 200
    
    var isOK: Bool {
        statusCode == HTTPURLResponse.OK_200
    }
}
