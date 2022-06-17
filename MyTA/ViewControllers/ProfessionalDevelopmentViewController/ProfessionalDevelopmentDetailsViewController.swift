//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class ProfessionalDevelopmentDetailsViewController: UIViewController {
    @IBOutlet weak var professionalTitleLbl: UILabel!
    @IBOutlet weak var startTimeLbl: UILabel!
    @IBOutlet weak var endTimeLbl: UILabel!
    @IBOutlet weak var stateLbl: UILabel!
    @IBOutlet weak var professionalActivityLbl: UILabel!
    @IBOutlet weak var apstLbl: UILabel!
    @IBOutlet weak var summaryLbl: UILabel!
    
    var obj : ProfessionEngagementStruct!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        professionalTitleLbl.text = obj.title
        startTimeLbl.text = obj.start_time
        endTimeLbl.text = obj.end_time
        stateLbl.text = obj.jurisdiction
        professionalActivityLbl.text = obj.professional_activity
        apstLbl.text = obj.add_apst.replacingOccurrences(of:"&amp", with:"\n")
        summaryLbl.text = obj.summary
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func editBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createProfessionalDevelopmentListViewController()
        viewController.obj = obj
        self.navigationController?.pushViewController(viewController, animated: true)
    }  
}
