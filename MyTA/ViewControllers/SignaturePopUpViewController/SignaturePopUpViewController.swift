//
//  TimePopUpViewController.swift
//

import UIKit
import WebKit
import SwiftSignatureView

protocol closeSignaturePopUpTransparent {
    func closeSignaturePopUpView(image : UIImage)
}

class SignaturePopUpViewController: UIViewController, SwiftSignatureViewDelegate {
    func swiftSignatureViewDidDrawGesture(_ view: ISignatureView, _ tap: UIGestureRecognizer) {
        
    }
    
    func swiftSignatureViewDidDraw(_ view: ISignatureView) {
        
    }
    
    @IBOutlet weak var popUpView: UIView!
    @IBOutlet weak var signatureView: SwiftSignatureView!
    var nameStr : String = ""
    var addressStr : String = ""
    var delegate : closeSignaturePopUpTransparent!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        let dimAlphaRedColor =  UIColor.black.withAlphaComponent(0.5)
        self.view.backgroundColor = dimAlphaRedColor
        view.isOpaque = true
          
        signatureView.layer.borderWidth = 1
        signatureView.layer.borderColor = UIColor.black.cgColor
        signatureView.layer.cornerRadius = 10 
        signatureView.layer.masksToBounds = true
    }
    
    @IBAction func okayBtnClicked(_ sender: Any) {
        if !signatureView.isEmpty {
            delegate.closeSignaturePopUpView(image: signatureView.signature!)
        }
        self.dismiss(animated: false, completion: nil)
    }
}
