//
//  LoadingState.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import Foundation

//UI state, not networking
enum LoadingState<T> {
    case loading
    case loaded(T)
    case failedLoading(Error)
}
