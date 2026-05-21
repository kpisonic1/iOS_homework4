    //
    //  Keychain.swift
    //  Homework4
    //
    //  Created by Karla Pisonic on 20.05.2026..
    //

    import Foundation
    import Security

    final class Keychain {
        enum StorageKey: String {
            case token = "auth_token"
            case username = "auth_username"
        }
        
        static func saveTokenToKeychain(_ token: String) {
            let data = Data(token.utf8)
            var query = keychainQuery(for: StorageKey.token.rawValue)
            query[kSecValueData] = data
            
            SecItemDelete(query as CFDictionary)
            SecItemAdd(query as CFDictionary, nil)
        }
        
        static func loadTokenFromKeychain() -> String? {
            var query = keychainQuery(for: StorageKey.token.rawValue)
            query[kSecReturnData] = true
            query[kSecMatchLimit] = kSecMatchLimitOne
            
            var result: AnyObject?
            SecItemCopyMatching(query as CFDictionary, &result)
            guard let data = result as? Data else {
                return nil
            }
            
            return String(data: data, encoding: .utf8)
            
        }
        
        static func deleteTokenFromKeychain() {
            SecItemDelete(keychainQuery(for: StorageKey.token.rawValue) as CFDictionary)
        }
        
        static func saveUsernameToKeychain(_ username: String) {
            let data = Data(username.utf8)
            var query = keychainQuery(for: StorageKey.username.rawValue)
            query[kSecValueData] = data
            
            SecItemDelete(query as CFDictionary)
            SecItemAdd(query as CFDictionary, nil)
        }
        
        static func loadUsernameFromKeychain() -> String? {
            var query = keychainQuery(for: StorageKey.username.rawValue )
            query[kSecReturnData] = true
            query[kSecMatchLimit] = kSecMatchLimitOne
            
            var result: AnyObject?
            SecItemCopyMatching(query as CFDictionary, &result)
            
            guard let data = result as? Data else {
                return nil
            }
            
            return String(data: data, encoding: .utf8)
        }
    }

    extension Keychain {
        private static func keychainQuery(for key: String) -> [CFString: Any] {
            [
                kSecClass: kSecClassGenericPassword,
                kSecAttrAccount: key
            ]
        }
    }
