//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class ProfessionalMembershipDetailsViewController: UIViewController {
    @IBOutlet weak var headingLbl: UILabel!
    @IBOutlet weak var dateLbl: UILabel!
    @IBOutlet weak var roleLbl: UILabel!
    @IBOutlet weak var subjectLbl: UILabel!
    @IBOutlet weak var activitesLbl: UILabel!
    @IBOutlet weak var apstLbl: UILabel!
    @IBOutlet weak var associationNameLbl: UILabel!
    @IBOutlet weak var associationSubjectLbl: UILabel!
    @IBOutlet weak var associationActivitiesLbl: UILabel!
    
    var obj : ProfessionalMembershipStruct!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        if obj != nil {
            headingLbl.text = obj.heading
            dateLbl.text = obj.date
            roleLbl.text = obj.role
            subjectLbl.text = obj.subject
            activitesLbl.text = obj.activity
            apstLbl.text = obj.apst
            associationNameLbl.text = obj.t_association_name
            associationSubjectLbl.text = obj.t_association_subject
            associationActivitiesLbl.text = obj.t_association_activity
        }
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func editBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createProfessionalMembershipViewController()  
        viewController.obj = obj
        self.navigationController?.pushViewController(viewController, animated: true)
    }
}
