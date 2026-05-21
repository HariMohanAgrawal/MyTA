//
//  PrivacyPolicyViewController.swift
//  SelfE
//
//  Created by admin on 31/07/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit
  import PDFKit

class PreviewViewController: UIViewController, closeProfessionalDevelopmentInfoPopUpTransparent {
    func closePopUpView() {
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        let pdfView = PDFView(frame: CGRect.init(x: 0, y: 140, width: self.view.frame.size.width, height: self.view.frame.size.height - 280))
        pdfView.backgroundColor = .white
        pdfView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        self.view.addSubview(pdfView)
        
        pdfView.autoScales = true
        
        // Load Sample.pdf file from app bundle.
        let fileURL = Bundle.main.url(forResource: "p1", withExtension: "pdf")
        pdfView.document = PDFDocument(url: fileURL!)  
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        
        self.tabBarController?.tabBar.isHidden = true
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(true)
   
        self.tabBarController?.tabBar.isHidden = false
    }
    
    @IBAction func crossBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func infoBtnTap(_ sender: Any) {
        let vc = UIStoryboard.aPSTInfoViewController()
        vc.modalPresentationStyle = .overFullScreen
        self.present(vc, animated: false)  
    }
}
