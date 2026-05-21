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
        
        messageLbl.text = "\"My Professional Engagements” is a unique feature of MyTeachingApp which will assist you every day to track and document your many and varied professional activities, such as\n•    learning\n•    collaborating\n•    training\n•    meetings\n•    feedback\n•    self-assessment\nand which happens all the time inside and outside of your actual classroom teaching work.\nAll what you do professionally constitutes evidence, and you simply document it at the time it is happening. Therefore, it can never be forgotten or overlooked."  
          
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
