//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

struct CollegialMettingStruct {
   var id: String!
    var heading: String!
    var date: String!
    var m_start: String!
    var m_end: String!
    var m_type: String!
    var apst: String!
    var evidence: String!
    var m_description: String!
    var status: String!
    var created_on: String!
}

class CollegialMeetingsListTableViewCell: UITableViewCell {
    @IBOutlet weak var headingLbl: UILabel!
    @IBOutlet weak var dateLbl: UILabel!
    @IBOutlet weak var timeLbl: UILabel!
}

class CollegialMeetingsListViewController: UIViewController {
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var tblView: UITableView!
    var listArr : [CollegialMettingStruct] = []

    override func viewDidLoad() {
        super.viewDidLoad()  
        
        tblView.tableFooterView = UIView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        
        self.getCollegialMettingListAPI()
    } 
    
    @IBAction func createCollegialMeetingsBtnTap(_ sender: Any) {
        self.navigationController?.pushViewController(UIStoryboard.createCollegialMeetingsListViewController(), animated: true)
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    func getCollegialMettingListAPI() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.COLLEGIAL_METTING_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.listArr.removeAll()
                    for i in 0..<json["data"].count {
                        let data = json["data"][i]
                        self.listArr.append(CollegialMettingStruct.init(id: data["id"].stringValue,
                                                                        heading: data["heading"].stringValue,
                                                                        date: data["date"].stringValue,
                                                                        m_start: data["m_start"].stringValue,
                                                                        m_end: data["m_end"].stringValue,
                                                                        m_type: data["m_type"].stringValue,
                                                                        apst: data["apst"].stringValue,
                                                                        evidence: data["evidence"].stringValue,
                                                                        m_description: data["m_description"].stringValue,
                                                                        status: data["status"].stringValue,
                                                                        created_on: data["created_on"].stringValue))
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

extension CollegialMeetingsListViewController : UITableViewDataSource , UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.listArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CollegialMeetingsListTableViewCell") as! CollegialMeetingsListTableViewCell
        cell.headingLbl.text = self.listArr[indexPath.row].heading
        cell.dateLbl.text = "Date - " + self.listArr[indexPath.row].date
        cell.timeLbl.text = "Start Time - " + self.listArr[indexPath.row].m_start + "  |  " + "End Time - " + self.listArr[indexPath.row].m_end  
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let viewController = UIStoryboard.collegialMeetingsDetailsViewController()
        viewController.obj = self.listArr[indexPath.row]
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 95
    }
}
