//
//  TimePopUpViewController.swift
//

import UIKit
import DropDown

protocol closeProfessionalDevelopmentInfoPopUpTransparent {
    func closePopUpView()
}

class ProfessionalDevelopmentInfoPopUpViewController: UIViewController {
    @IBOutlet weak var popUpView: UIView!
    @IBOutlet weak var messageLbl: UILabel!

    var delegate : closeProfessionalDevelopmentInfoPopUpTransparent?
    
    override func viewDidLoad() {
        super.viewDidLoad()
    
        let dimAlphaRedColor =  UIColor.black.withAlphaComponent(0.5)
        self.view.backgroundColor = dimAlphaRedColor
        view.isOpaque = true
        
        
        
//        popUpView.layer.cornerRadius = 10.0
//        popUpView.layer.borderColor = UIColor.gray.cgColor
//        popUpView.layer.borderWidth = 0.5
//        popUpView.clipsToBounds = true
    }
    
    @IBAction func okayBtnClicked(_ sender: Any) {
        delegate?.closePopUpView()
        self.dismiss(animated: false, completion: nil)
    }
}
