//
//  LessonPlanInfoViewController.swift
//

import UIKit
import DropDown

protocol closeLessonPlanInfoPopUpTransparent {
    func closeInfoPopUpView()
}

class LessonPlanInfoViewController: UIViewController {
    @IBOutlet weak var popUpView: UIView!
//    @IBOutlet weak var messageLbl: UILabel!

    var messageStr = ""

    var delegate : closeLessonPlanInfoPopUpTransparent?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
//        messageLbl.text = messageStr
    
        let dimAlphaRedColor =  UIColor.black.withAlphaComponent(0.5)
        self.view.backgroundColor = dimAlphaRedColor
        view.isOpaque = true
        
        
        
//        popUpView.layer.cornerRadius = 10.0
//        popUpView.layer.borderColor = UIColor.gray.cgColor
//        popUpView.layer.borderWidth = 0.5
//        popUpView.clipsToBounds = true
    }
    
    @IBAction func closeBtnClicked(_ sender: Any) {
        self.dismiss(animated: false, completion: nil)
    }
}
