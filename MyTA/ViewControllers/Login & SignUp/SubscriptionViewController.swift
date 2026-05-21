//
//  SubscriptionViewController.swift
//  VanityPass
//
//  Created by Amit on 12/03/19.
//  Copyright © 2019 Amit. All rights reserved.
//

import UIKit
import StoreKit

class SubscriptionViewController: UIViewController {
    @IBOutlet weak var monthlyBtn: UIButton!
    @IBOutlet weak var yearlyBtn: UIButton!
    @IBOutlet weak var monthlyPriceLbl: UILabel!
    @IBOutlet weak var yearlyPriceLbl: UILabel!

    let nonrenewingSubscriptionProductId = "com.myta.subscription"
    let nonrenewingYearlySubscriptionProductId = "com.myta.subscriptionYearly"
    var priceIndex : Int = 1
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        SKPaymentQueue.default().add(self)
        
        self.yearlyBtn.layer.borderColor = default_ThemeColor.cgColor
        self.monthlyBtn.layer.borderColor = UIColor.clear.cgColor
        
        self.getSubscriptionPriceApi()
    }
    
    func getSubscriptionPriceApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.GET_SUBSCRIPTION_PRICE_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.monthlyPriceLbl.text = "$" + json["data"]["monthly_price"].stringValue
                    self.yearlyPriceLbl.text = "$" + json["data"]["yearly_price"].stringValue  
                }
                else {
                    iToast.show(json["message"].stringValue)
//                    if json["status"].stringValue == "Subscription Expired" {
//                        self.navigationController?.pushViewController(UIStoryboard.subscriptionViewController(), animated: true)
//                    }
                }
            }, errorBlock: { (NSError) in
                iToast.show(kUnexpectedErrorAlertString)
                hideAllProgressOnView(self.view)
            })
        }
        else{
            iToast.show("Please Check internet connection")
        }
    }
    
    @IBAction func backBtnClicked(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func startBtnClicked(_ sender: Any) {
        if SKPaymentQueue.canMakePayments() {
            let productIDs = Set([nonrenewingSubscriptionProductId, nonrenewingYearlySubscriptionProductId])
            let productsRequest = SKProductsRequest(productIdentifiers: productIDs)
            productsRequest.delegate = self
            productsRequest.start()
        }
        else {
            print("Сan’t make purchases")
        }
    }
    
    func purchaseSubscriptionApi(transactionIdStr : String) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            let param1:[String:String] = ["date": Date().toString(dateFormat: "yyyy-MM-dd"),
                                          "transactionId": transactionIdStr,
                                          "type" : "Inapp",
                                          "duration" : "month"
            ]
            print(param1)
            ServerClass.sharedInstance.sendMultipartRequestToServerWithParameter(urlString: BASE_URL + PROJECT_URL.PURCHASE_SUBCRIPTION_API, sendJson: param1, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue  
                if success  == "true"  {
                    iToast.show(json["message"].stringValue)
                    initialiseAppWithController(UIStoryboard.loginViewController())  
                }
                else {
                    iToast.show(json["message"].stringValue)
//                    if json["status"].stringValue == "Subscription Expired" {
//                        self.navigationController?.pushViewController(UIStoryboard.subscriptionViewController(), animated: true)
//                    }
                }
            }, errorBlock: { (NSError) in
                iToast.show(kUnexpectedErrorAlertString)
                hideAllProgressOnView(self.view)
            })
        }
        else{
            iToast.show("Please Check internet connection")
        }
    }
    
    @IBAction func monthlyBtnClicked(_ sender: Any) {
        self.monthlyBtn.layer.borderColor = default_ThemeColor.cgColor
        self.yearlyBtn.layer.borderColor = UIColor.clear.cgColor
        priceIndex = 0
    }
    
    @IBAction func yearBtnClicked(_ sender: Any) {
        self.yearlyBtn.layer.borderColor = default_ThemeColor.cgColor
        self.monthlyBtn.layer.borderColor = UIColor.clear.cgColor
        priceIndex = 1
    }
}

extension SubscriptionViewController : SKProductsRequestDelegate, SKPaymentTransactionObserver {
    func productsRequest(_ request: SKProductsRequest, didReceive response: SKProductsResponse) {
        let count: Int = response.products.count
        if count > 0 {
            let product: SKProduct = response.products[priceIndex]
            print("Sending the Payment Request to Apple")  
            let payment = SKPayment(product: product)
            SKPaymentQueue.default().add(payment)
        }
        else {
            print("No products")
        }
    }
    
    private func request(request: SKRequest!, didFailWithError error: NSError!) {
        print(error!)
    }
    
    func paymentQueue(_ queue: SKPaymentQueue, updatedTransactions transactions: [SKPaymentTransaction]) {
        for transaction: AnyObject in transactions {
            if let trans: SKPaymentTransaction = transaction as? SKPaymentTransaction {
                print(trans.transactionState)
                switch trans.transactionState {
                case .purchased:
                    
                    SKPaymentQueue.default().finishTransaction(transaction as! SKPaymentTransaction)
                    iToast.show("purchased successfuly")
                    self.purchaseSubscriptionApi(transactionIdStr: transaction.transactionIdentifier!)
                    break
                    
                case .failed:
                    SKPaymentQueue.default().finishTransaction(transaction as! SKPaymentTransaction)
                    iToast.show("failed")
                    break
                    
                case .restored:
                    SKPaymentQueue.default().finishTransaction(transaction as! SKPaymentTransaction)
                    iToast.show("restored successfuly")
                    self.purchaseSubscriptionApi(transactionIdStr: transaction.transactionIdentifier!)
                    break
                    
                default:
                    break
                }
            }
        }
    }
    
    private func complete(transaction: SKPaymentTransaction) {
        print("complete...")
        SKPaymentQueue.default().finishTransaction(transaction)
      }
     
      private func restore(transaction: SKPaymentTransaction) {
        guard let productIdentifier = transaction.original?.payment.productIdentifier else { return }
     
        print("restore... \(productIdentifier)")
        SKPaymentQueue.default().finishTransaction(transaction)
      }
     
      private func fail(transaction: SKPaymentTransaction) {
        print("fail...")
        if let transactionError = transaction.error as NSError?,
          let localizedDescription = transaction.error?.localizedDescription,
            transactionError.code != SKError.paymentCancelled.rawValue {
            print("Transaction Error: \(localizedDescription)")
          }

        SKPaymentQueue.default().finishTransaction(transaction)
      }
}
