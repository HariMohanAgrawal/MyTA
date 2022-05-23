//
//  ServerClass.swift
//  Amistos
//

//


import UIKit
import Alamofire
import SwiftyJSON

public struct ERNetworkManagerResponse {    /// The server's response to the URL request
    public let responseDict: NSDictionary?
    /// The error encountered while executing or validating the request.
    public let message: String?
    /// Status of the request.
    public let success: Bool?
    var _metrics: AnyObject?
    init(response: NSDictionary?, status: Bool?,error: String?) {
        self.message = error
        self.responseDict = response
        self.success = status
    }
}

class ServerClass: NSObject {
    var arrRes = [[String:AnyObject]]()
    class var sharedInstance:ServerClass {
        struct Singleton {
            static let instance = ServerClass()
        }
        return Singleton.instance
    }
    
    private static var Manager: Alamofire.Session = {
        // Create the server trust policies
        let serverTrustPolicies: [String: ServerTrustEvaluating] = [
            TRUST_BASE_URL: DisabledTrustEvaluator()  
        ]
        // Create custom manager
        let configuration = URLSessionConfiguration.default
        configuration.httpAdditionalHeaders = HTTPHeaders.default.dictionary
        let manager = Alamofire.Session(
            configuration: URLSessionConfiguration.default,
            serverTrustManager: ServerTrustManager(evaluators: serverTrustPolicies)
        )
        return manager
    }()
    
    func getRequestWithUrlParameters(_ sendJson:[String:Any], path:String, successBlock:@escaping (_ response: JSON )->Void , errorBlock: @escaping (_ error: NSError) -> Void ){
        var headerField : HTTPHeaders = []

        if UserDefaults.standard.object(forKey: USER_DEFAULTS_KEYS.LOGIN_TOKEN) != nil {
            let tokenString = UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.LOGIN_TOKEN) as! String
            headerField = ["X-Requested-With":"XMLHttpRequest", "Authorization": "Bearer " + tokenString]
        }
        else {
            headerField = ["X-Requested-With":"XMLHttpRequest"]
        }
        AF.request(_: path ,method: .get, parameters: nil, encoding: JSONEncoding.default, headers: headerField).responseJSON(completionHandler:{  response in
        switch response.result {
            case .success(let value):
//                if response.response?.statusCode == 200 {
                    successBlock(JSON(value))
//                }
            case .failure(let error):
                errorBlock(error as NSError)
            }
        })
    }
    
    func postRequestWithUrlParameters(_ sendJson:[String:Any], path:String, successBlock:@escaping (_ response: JSON )->Void , errorBlock: @escaping (_ error: NSError) -> Void ){
        var headerField : HTTPHeaders = []
        
        if UserDefaults.standard.object(forKey: USER_DEFAULTS_KEYS.LOGIN_TOKEN) != nil {
            let tokenString = UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.LOGIN_TOKEN) as! String
            headerField = ["X-Requested-With":"XMLHttpRequest", "Authorization": "Bearer " + tokenString]
        }
        else {
            headerField = ["X-Requested-With":"XMLHttpRequest"]
        }
        AF.request(_: path ,method: .post, parameters: sendJson, encoding: JSONEncoding.default, headers: headerField).responseJSON(completionHandler:{  response in
        switch response.result {
            case .success(let value):
                    successBlock(JSON(value))
            case .failure(let error):
                errorBlock(error as NSError)
            }
        })
    }
    
    func putRequestWithUrlParameters(_ sendJson:[String:Any], path:String, successBlock:@escaping (_ response: JSON )->Void , errorBlock: @escaping (_ error: NSError) -> Void ){
        var headerField : HTTPHeaders = []
        
        if UserDefaults.standard.object(forKey: USER_DEFAULTS_KEYS.LOGIN_TOKEN) != nil {
            let tokenString = UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.LOGIN_TOKEN) as! String
            headerField = ["X-Requested-With":"XMLHttpRequest", "Authorization": "Bearer " + tokenString]
        }
        else {
            headerField = ["X-Requested-With":"XMLHttpRequest"]
        }
        AF.request(_: path ,method: .put, parameters: sendJson, encoding: JSONEncoding.default, headers: headerField).responseJSON(completionHandler:{  response in
        switch response.result {
            case .success(let value):
                    successBlock(JSON(value))
            case .failure(let error):
                errorBlock(error as NSError)
            }
        })
    }
    
    class func deleteRequestWithUrlParameters(_ sendJson:[String:Any], path:String, successBlock:@escaping (_ response: JSON )->Void , errorBlock: @escaping (_ error: NSError) -> Void ){
        var headerField : HTTPHeaders = []
        
        if UserDefaults.standard.object(forKey: USER_DEFAULTS_KEYS.LOGIN_TOKEN) != nil {
            let tokenString = UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.LOGIN_TOKEN) as! String
            headerField = ["X-Requested-With":"XMLHttpRequest", "Authorization": "Bearer " + tokenString]
        }
        else {
            headerField = ["X-Requested-With":"XMLHttpRequest"]
        }
        AF.request(_: path ,method: .delete, parameters: sendJson, encoding: JSONEncoding.default, headers: headerField).responseJSON(completionHandler:{  response in
        switch response.result {
            case .success(let value):
                    successBlock(JSON(value))
            case .failure(let error):
                errorBlock(error as NSError)
            }
        })
    }
    
    func sendMultipartRequestToServerWithParameter(urlString:String, sendJson:[String:String], successBlock:@escaping (_ response: JSON)->Void , errorBlock: @escaping (_ error: NSError) -> Void ){
        var headerField : HTTPHeaders = []
       
        if UserDefaults.standard.object(forKey: USER_DEFAULTS_KEYS.LOGIN_TOKEN) != nil {
            let tokenString = UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.LOGIN_TOKEN) as! String
            headerField = ["X-Requested-With":"XMLHttpRequest", "Authorization": "Bearer " + tokenString]
        }
        else {
            headerField = ["X-Requested-With":"XMLHttpRequest"]
        }
        AF.upload(multipartFormData: { (multipartFormData) in
            for(key, value) in sendJson {
                multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
            }
        }, to: urlString, headers: headerField).responseJSON(completionHandler:
        { (response) in
            switch response.result {
            case .success(let value):
                    successBlock(JSON(value))
            case .failure(let error):
                errorBlock(error as NSError)
            }
        })
    }

    func sendImageMultipartRequestToServerWithToken(urlString:String,sendJson:[String:String], imageUrl:[URL],imageKeyName:[String], successBlock:@escaping (_ response: JSON)->Void , errorBlock: @escaping (_ error: NSError) -> Void ){
        var headerField : HTTPHeaders = []
       
        if UserDefaults.standard.object(forKey: USER_DEFAULTS_KEYS.LOGIN_TOKEN) != nil {
            let tokenString = UserDefaults.standard.value(forKey: USER_DEFAULTS_KEYS.LOGIN_TOKEN) as! String
            headerField = ["X-Requested-With":"XMLHttpRequest", "Authorization": "Bearer " + tokenString]
        }
        else {
            headerField = ["X-Requested-With":"XMLHttpRequest"]
        }
        AF.upload(multipartFormData: { (multipartFormData) in
            for i in 0..<imageUrl.count {
                multipartFormData.append(imageUrl[i], withName: imageKeyName[i])
            }
            for(key, value) in sendJson {
                multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
            }
        }, to: urlString, headers: headerField).responseJSON(completionHandler:
        { (response) in
            switch response.result {
            case .success(let value):
                    successBlock(JSON(value))
            case .failure(let error):
                errorBlock(error as NSError)
            }
        })
    }
}

