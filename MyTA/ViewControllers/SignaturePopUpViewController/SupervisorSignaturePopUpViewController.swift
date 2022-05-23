//
//  TimePopUpViewController.swift
//

import UIKit
import WebKit
import SwiftSignatureView

protocol closeSuperVisorSignaturePopUpTransparent {
    func closeSignaturePopUpView(comment : String, image : UIImage)
}

class SupervisorSignaturePopUpViewController: UIViewController, SwiftSignatureViewDelegate {
    func swiftSignatureViewDidDrawGesture(_ view: ISignatureView, _ tap: UIGestureRecognizer) {
        
    }
    
    func swiftSignatureViewDidDraw(_ view: ISignatureView) {
        
    }
    
    @IBOutlet weak var popUpView: UIView!
    @IBOutlet weak var commentTextView: UITextView!
    @IBOutlet weak var signatureView: SwiftSignatureView!
    
    var delegate : closeSuperVisorSignaturePopUpTransparent!
    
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
    
    @IBAction func cancelBtnClicked(_ sender: Any) {
        self.dismiss(animated: false, completion: nil)
    }
    
    @IBAction func submitBtnClicked(_ sender: Any) {
        if (commentTextView.text?.isEmpty)! {
            iToast.show("Please enter Comment")
        }
        else if signatureView.isEmpty {
            iToast.show("Please write your signature")
        }
        else {
            delegate.closeSignaturePopUpView(comment : commentTextView.text!, image: signatureView.signature!)
            self.dismiss(animated: false, completion: nil)
        }
    }
}
