//
//  TimePopUpViewController.swift
//

import UIKit
import DropDown

protocol closePlanPopUpTransparent {
    func closeTimePopUpView()
}

class SuccessfullyCreatedPopUpViewController: UIViewController {
    @IBOutlet weak var popUpView: UIView!
    @IBOutlet weak var messageLbl: UILabel!

    var messageStr = ""

    var delegate : closePlanPopUpTransparent?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        messageLbl.text = messageStr
    
        let dimAlphaRedColor =  UIColor.black.withAlphaComponent(0.5)
        self.view.backgroundColor = dimAlphaRedColor
        view.isOpaque = true
        
        
        
//        popUpView.layer.cornerRadius = 10.0
//        popUpView.layer.borderColor = UIColor.gray.cgColor
//        popUpView.layer.borderWidth = 0.5
//        popUpView.clipsToBounds = true
    }
    
    @IBAction func okayBtnClicked(_ sender: Any) {
        delegate?.closeTimePopUpView()
        self.dismiss(animated: false, completion: nil)
    }
}
