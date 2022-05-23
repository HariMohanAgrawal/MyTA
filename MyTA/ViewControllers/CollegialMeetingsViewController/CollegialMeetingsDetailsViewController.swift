//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class CollegialMeetingsDetailsViewController: UIViewController {
    @IBOutlet weak var headingLbl: UILabel!
    @IBOutlet weak var dateLbl: UILabel!
    @IBOutlet weak var startLbl: UILabel!
    @IBOutlet weak var endLbl: UILabel!
    @IBOutlet weak var hoursLbl: UILabel!
    @IBOutlet weak var meetingTypeLbl: UILabel!
    @IBOutlet weak var evidenceLbl: UILabel!
    @IBOutlet weak var descriptionLbl: UILabel!
    @IBOutlet weak var apstLbl: UILabel!
    
    var obj : CollegialMettingStruct!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if obj != nil {
            headingLbl.text = obj.heading
            dateLbl.text = obj.date
            startLbl.text = obj.m_start
            endLbl.text = obj.m_end
//            hoursLbl.text = obj.hour
            meetingTypeLbl.text = obj.m_type
            evidenceLbl.text = obj.evidence
            descriptionLbl.text = obj.m_description
            apstLbl.text = obj.apst
        }
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func editBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createCollegialMeetingsListViewController()
        viewController.obj = obj
        self.navigationController?.pushViewController(viewController, animated: true)  
    }
}
