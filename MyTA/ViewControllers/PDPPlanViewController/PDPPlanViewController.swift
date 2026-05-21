//
//  PDPPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

struct PDPPlanStruct {
   var id: String!
    var p_name: String!
    var p_email: String!
    var p_phone: String!
    var p_state: String!
    var p_school: String!
    var p_type: String!
    var p_key_learn: String!
    var p_teaching_sub: String!
    var p_courses: String!
    var p_class: String!
    var p_education_status: String!
    var p_teaching_day: String!
    var s_name: String!
    var s_email: String!
    var s_phone: String!
    var s_work_location: String!
    var s_duties: String!  
    var s_teacher_reg_authority: String!
    var p_professional_goal: String!
    var p_learning: String!
    var p_evidence: String!
    var p_implement: String!
    var r_self_assessment: String!
    var r_annual_review: String!
    var teacher_checked: String!
    var supervisor_checked: String!
    var r_optional_comment: String!
    var comment: String!
    var status: String!
    var teacher_status: String!
    var created_on: String!
    var s_plearning: String!
    var s_evidence: String!
    var s_implement: String!
    var s_annual_review: String!
    var supervisor_comment: String!
    var supervisor_status: String!
    var supervisor_id: String!
    var pdp_goals_details: String!
    var is_read: String!
}

class PDPPlanTableViewCell: UITableViewCell {
    @IBOutlet weak var headingLbl: UILabel!
    @IBOutlet weak var classLbl: UILabel!
    @IBOutlet weak var dateLbl: UILabel!
    @IBOutlet weak var statusLbl: UILabel!
}

class PDPPlanViewController: UIViewController {
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var createBtn: UIButton!
    var isComingFromMore : Bool = false
    var listArr : [PDPPlanStruct] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        
        tblView.tableFooterView = UIView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
      
        var urlStr = ""
        if isComingFromMore == true {
            backBtn.isHidden = false
            createBtn.isHidden = true
            urlStr = BASE_URL + PROJECT_URL.PDP_PLAN_OBSERVATION_LIST_API
        }
        else {
            backBtn.isHidden = true
            createBtn.isHidden = false
            urlStr = BASE_URL + PROJECT_URL.PDP_PLAN_LIST_API
        }
        
        self.getPDPPlanListAPI(urlStr : urlStr)
    }
    
    @IBAction func createPdpPlanBtnTap(_ sender: Any) {
        self.navigationController?.pushViewController(UIStoryboard.createPDPPlanViewController(), animated: true)
    }
      
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
       }
    
    func getPDPPlanListAPI(urlStr : String) {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: urlStr, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.listArr.removeAll()
                    for i in 0..<json["data"].count {
                        let data = json["data"][i]
                        self.listArr.append(PDPPlanStruct.init(
                                                id: data["id"].stringValue,
                                                p_name: data["p_name"].stringValue,
                                                p_email: data["p_email"].stringValue,
                                                p_phone: data["p_phone"].stringValue,
                                                p_state: data["p_state"].stringValue,
                                                p_school: data["p_school"].stringValue,
                                                p_type: data["p_type"].stringValue,
                                                p_key_learn: data["p_key_learn"].stringValue,
                                                p_teaching_sub: data["p_teaching_sub"].stringValue,
                                                p_courses: data["p_courses"].stringValue,
                                                p_class: data["p_class"].stringValue,
                                                p_education_status: data["p_education_status"].stringValue,
                                                p_teaching_day: data["p_teaching_day"].stringValue,
                                                s_name: data["s_name"].stringValue,
                                                s_email: data["s_email"].stringValue,
                                                s_phone: data["s_phone"].stringValue,
                                                s_work_location: data["s_work_location"].stringValue,
                                                s_duties: data["s_duties"].stringValue,
                                                s_teacher_reg_authority: data["s_teacher_reg_authority"].stringValue,
                                                p_professional_goal: data["p_professional_goal"].stringValue,
                                                p_learning: data["p_learning"].stringValue,
                                                p_evidence: data["p_evidence"].stringValue,
                                                p_implement: data["p_implement"].stringValue,
                                                r_self_assessment: data["r_self_assessment"].stringValue,
                                                r_annual_review: data["r_annual_review"].stringValue,
                                                teacher_checked: data["teacher_checked"].stringValue,
                                                supervisor_checked: data["supervisor_checked"].stringValue,
                                                r_optional_comment: data["r_optional_comment"].stringValue,
                                                comment: data["comment"].stringValue,
                                                status: data["status"].stringValue,
                                                teacher_status: data["teacher_status"].stringValue,
                                                created_on: data["created_on"].stringValue,
                                                s_plearning: data["s_plearning"].stringValue,
                                                s_evidence: data["s_evidence"].stringValue,
                                                s_implement: data["s_implement"].stringValue,
                                                s_annual_review: data["s_annual_review"].stringValue,
                                                supervisor_comment: data["supervisor_comment"].stringValue,
                                                supervisor_status: data["supervisor_status"].stringValue,
                                                supervisor_id: data["supervisor_id"].stringValue,
                                                pdp_goals_details: data["pdp_goals_details"].stringValue,
                                                is_read: data["is_read"].stringValue))
                    }
                    self.tblView.reloadData()
                }
                else {
                    iToast.show(json["message"].stringValue)
//                    if json["status"].stringValue == "Subscription Expired" {
//                        self.navigationController?.pushViewController(UIStoryboard.subscriptionViewController(), animated: true)
//                    }
                }
            }, errorBlock: { (NSError) in
                iToast.show(kUnexpectedErrorAlertString)
                hideAllProgressOnView(self.view)
            })
        }
        else{
            iToast.show("Please Check internet connection")
        }
    }
}

extension PDPPlanViewController : UITableViewDataSource , UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.listArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PDPPlanTableViewCell") as! PDPPlanTableViewCell
        cell.headingLbl.text = self.listArr[indexPath.row].p_teaching_sub
        cell.classLbl.text = "Class - " + self.listArr[indexPath.row].p_courses + "  |  " + "Supervisor Name - " + self.listArr[indexPath.row].s_name
        cell.dateLbl.text = self.listArr[indexPath.row].created_on

        if self.listArr[indexPath.row].status == "0" {
            cell.statusLbl.text = "Pending"
            cell.statusLbl.textColor = pending_Color
        }
        else if self.listArr[indexPath.row].status == "1" {
            cell.statusLbl.text = "Approved"
            cell.statusLbl.textColor = approve_Color
        }
        else if self.listArr[indexPath.row].status == "2" {
            cell.statusLbl.text = "Rejected"
            cell.statusLbl.textColor = rejected_Color
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let viewController = UIStoryboard.pDPPlanDetailsViewController()
        viewController.obj = self.listArr[indexPath.row]
        viewController.isComingFromMore = isComingFromMore
        self.navigationController?.pushViewController(viewController, animated: true)  
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 95
    }
}
