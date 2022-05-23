//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class ProfessionalJournalDetailsViewController: UIViewController {
    @IBOutlet weak var subjectLbl: UILabel!
    @IBOutlet weak var apstLbl: UILabel!
   @IBOutlet weak var journalLbl: UILabel!
    @IBOutlet weak var dateLbl: UILabel!
    
    var obj : ProfessionJournalStruct!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        subjectLbl.text = obj.heading
        apstLbl.text = obj.apst
        journalLbl.text = obj.jounal_writing
        dateLbl.text = obj.created_on
 }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func editBtnTap(_ sender: Any) {
        let viewController = UIStoryboard.createProfessionaJournalViewController()
        viewController.obj = obj
        self.navigationController?.pushViewController(viewController, animated: true)
    }
}
