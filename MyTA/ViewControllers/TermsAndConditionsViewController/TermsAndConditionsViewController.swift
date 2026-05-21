//
//  TermsAndConditionsViewController.swift
//  SelfE
//
//  Created by admin on 31/07/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class TermsAndConditionsViewController: UIViewController {
    @IBOutlet weak var textView: UITextView!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.termsApi()
        
//        let str = "<p><strong>Overview </strong></p>\n" +
//            "<p><strong>&nbsp;</strong></p>\n" +
//            "<p><strong>MyTeachingApp</strong> (<strong>MyTA</strong>)is committed to complying with the Privacy Act 1988 and the Australian Privacy Principles 2014 and the privacy provisions of all applicable legislations. This privacy policy covers all personal information we hold, including your teaching related work.&nbsp; We understand the sensitive nature of this information which you have provided in MyTA subscription.</p>\n" +
//            "<p>&nbsp;</p>\n" +
//            "<p><strong>Collecting information</strong></p>\n" +
//            "<p><strong>&nbsp;</strong></p>\n" +
//            "<p>When we collect both personal and professional information from a teacher, we will ensure that we do so for the sole purpose of optimizing the functionality and efficacy of <strong>MyTeachingApp</strong> and that we let teachers know that <strong>MyTA</strong> organisation and administration maintains secure servers only in Australia.&nbsp; We will only collect information and data that is necessary for the complete integration of all the functions and activities of the eight elements constituting this teaching application.</p>\n" +
//            "<p>&nbsp;</p>\n" +
//            "<p>When we collect sensitive information (as defined under State and Federal Acts of Parliament), we will treat it with the utmost respect, security and confidentiality for which it deserves.&nbsp; We will ensure that it is not collected for any purposes, other than those for which we have obtained the individual teacher&rsquo;s consent, (for R&amp;D purposes, including the collection of data and metrics which does not identify any individuals) and unless the law requires otherwise, or other exceptional circumstances as described and permitted under legislation.</p>\n" +
//            "<p>&nbsp;</p>\n" +
//            "<p>Where a teacher chooses not to provide requested information, it may result in <strong>MyTA</strong> not functioning optimally.</p>\n" +
//            "<p>&nbsp;</p>\n" +
//            "<p><strong>Disclosing information</strong></p>\n" +
//            "<p>&nbsp;</p>\n" +
//            "<p>We will only disclose personal/professional information in accordance with the Privacy Act. This means that personal information may be disclosed:</p>\n" +
//            "<ul>\n" +
//            "<li> For the purposes for which we have advised what we are collecting it, and for related purposes for which we have advised that we are collecting it, and for related purposes that the individual would reasonably expect.</li>\n" +
//            "<li> Where we have the consent of the individual to do so.</li>\n" +
//            "<li> As required by law.</li>\n" +
//            "<li> Under other circumstances where permitted under Acts of Parliament.</li>\n" +
//            "<li> In the course of our business activities (pedagogical purposes), we may need to disclose some of your personal/professional information (e.g. to your supervisor) to relevant staff and always with your consent and permission.</li>\n" +
//            "</ul>\n" +
//            "<p>&nbsp;</p>\n" +
//            "<p><strong>Security</strong></p>\n" +
//            "<p>&nbsp;</p>\n" +
//            "<p>Our goal is to protect the personal/prfessional information collected by our ICT business practices and its affiliations.&nbsp; Personal and professional information will be managed confidentially and securely.</p>\n" +
//            "<p>&nbsp;</p>\n" +
//            "<p><strong>Data quality</strong></p>\n" +
//            "<p>&nbsp;</p>\n" +
//            "<p>We will take all reasonable steps to ensure that the data we collect, use or disclose is accurate, complete and up to date, and has been obtained directly from individual teachers or government institutions and/or teaching accreditation authorities throughout the 6 States and 2 Territories of the Commonwealth of Australia.</p>\n" +
//            "<p>&nbsp;</p>\n" +
//            "<p><strong>Privacy inquiries</strong></p>\n" +
//            "<p>&nbsp;</p>\n" +
//            "<p>Privacy related inquiries or concerns can be directed to our administration on <a href=\"mailto:info@myteachingapp.com.au\">info@myteachingapp.com.au</a></p>\n" +
//            "<p>&nbsp;</p>\n" +
//            "<p>This policy will be reviewed from time to time and any amendments will be incorporated into the updated policy and all subscribers informed by email.</p>"
//        
//        self.textView.text = str.convertHtml().string
    }
        
    @IBAction func backBtnTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    func termsApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.TERMS_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.textView.text = json["data"]["description"].stringValue.convertHtml().string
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
