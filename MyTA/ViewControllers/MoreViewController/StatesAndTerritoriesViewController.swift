//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

struct StatesAndTerritorStruct {
    var image : String = ""
    var title : String = ""
    var subtitle : String = ""
    var desc1 : String = ""
    var desc2 : String = ""
    var desc3 : String = ""
}

class StatesAndTerritoriesCell : UITableViewCell {
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var subTitleLbl: UILabel!
}
 
class StatesAndTerritoriesViewController: UIViewController {
    @IBOutlet weak var tblView: UITableView!
    var listArr : [StatesAndTerritorStruct] = []
 
    override func viewDidLoad() {
        super.viewDidLoad()
        
        listArr.append(StatesAndTerritorStruct.init(image: "image1", title: "Australian Capital Territory – Canberra", subtitle: "ACT Teacher Quality Institute - TQI", desc1: """
The 20-hour package that a teacher nominates for registration renewal each year must include:
•    a minimum of 5 hours of TQI (Teacher Quality Institute) Accredited - ACT. professional learning programs, and
•    a minimum of 5 hours of Teacher Identified professional learning.
The remaining 10 hours can be a combination from either category which gives teachers the flexibility to respond to the changing learning needs of their students, meet their own professional goals and support school and system priorities.
""".trim(), desc2: """
        02 6207 5005
        ACT Teacher Quality Institute
        PO Box 263
        Jamison Centre ACT 2614
            
        tqi.act.edu.au
        """.trim(), desc3: """
        The ACT Teacher Quality Institute (TQI) is an independent statutory authority established by the ACT Teacher Quality Institute Act (2010) (the Act) to build the professional standing of ACT teachers and to enhance the community’s confidence in the teaching profession through professional regulation and practical initiatives to raise teacher quality.
        
        NOTE:
        •    First aid courses, workplace health and safety, other administrative training and school management and planning days, such as moderation days, cannot be counted towards the required 20 hours PL.
        """.trim()))
        
        listArr.append(StatesAndTerritorStruct.init(image: "image2", title: "New South Wales", subtitle: "NSW Education Standards Authority (NESA)", desc1: """
                Teachers need to complete 100 hours of PD (Professional Development) during their maintenance period (5 years full time teachers | 7 years part time teachers).
            
            For Proficient Teachers:
            i.    at least 50 hours must be NESA Accredited PD across four (4) priority areas. See below
            ii.    the remaining 50 hours can be NESA Accredited or Elective PD. All must refer to the APST (Australian Professional Standards for Teachers or better known as “Teaching Standards”).
            iii.    Teachers need to demonstrate how their practice continues to meet the Australian Professional Standards for Teachers (the Standards) and complete professional development to maintain their accreditation. Maintenance of accreditation is a requirement for all teachers accredited at Proficient, Highly Accomplished or Lead Teacher.
            
            From 2021 the following changes with 4 priority areas
            1.    Delivery & assessment of NSW Curriculum/Early Years Learning Framework (2.3.2)
            2.    Student/child mental health (4.4.2)
            3.    Students with disabilities (1.6.2)
            4.    Aboriginal education & supporting indigenous students. (1.4.2; 2.3.2)
            """.trim(), desc2: """
            02 9367 8111
            1300 088 111
                  
            Educationstandards.nsw.edu.au
            """.trim(), desc3: """
            Under the Teacher Accreditation Act 2004 teachers are accredited at Proficient Teacher Level and maintain that accreditation with the NSW Education Standards Authority (NESA).
            
            The Education Standards Authority Act
            2013 (NESA Act) sets out NESA’s principal objectives.
            """.trim()))
        
        listArr.append(StatesAndTerritorStruct.init(image: "image3", title: "Northern Territory", subtitle: "Teacher Registration Board (TRB) of the Northern Territory", desc1: """
“Professional Development
100 hours minimum of a broad range of professional development activities across the Australian Professional Standards for Teachers (APST), within the preceding five-year period”
""".trim(), desc2: """
            Toll free: 1800 110 302
            (08) 8944 9388

            GPO Box 1675
            Darwin NT 0801

            https://www.trb.nt.gov.au

            trb@nt.gov.au
            """.trim(), desc3: """
               Teacher Registration (Northern Territory) Act (the Act) and the Teacher Registration (Northern Territory) Regulations (Regulations). The Act underwent review in 2019, and the new Act commenced on 1 January 2020.
 """.trim()))
        
        listArr.append(StatesAndTerritorStruct.init(image: "image4", title: "Queensland", subtitle: "Queensland College of Teachers (QCT)", desc1: """
“Professional Development
100 hours minimum of a broad range of professional development activities across the Australian Professional Standards for Teachers (APST), within the preceding five-year period”
""".trim(), desc2: """
  (07) 3377 4777
  
  1300 720 944

  enquiries@qct.edu.au
  """.trim(), desc3: """
  The Queensland College of Teachers is established under an act of the Queensland Parliament, the Education (Queensland College of Teachers) Act 2005
  
  It is also subject to subordinate legislation, the Education (Queensland College of Teachers) Regulation 2016.
  """.trim()))
          
        listArr.append(StatesAndTerritorStruct.init(image: "image5", title: "South Australia", subtitle: "Teachers Registration Board of South Australia (TRB)", desc1: """
Professional Learning Requirements. All registered teachers must undertake 60 hours of professional learning during each 3-year term of registration. Each teacher’s professional learning activities must be linked to at least one of the Australian Professional Standards for Teachers (APST).
""".trim(), desc2: """
  08 8253 9730
  
  info@trb.sa.edu.au
  
  www.trb.sa.edu.au
  """.trim(), desc3: """
  Definition of Professional Learning
  The Teachers Registration Board defines professional learning as any planned or unplanned learning opportunities, processes, or experiences in which a teacher engages, both within their work time and their own time, that:
  •    continually builds their capacity as a professional
  •    furthers their professional growth
  •    assists them in supporting the learning of children and students, now or in the future.
  """.trim()))
        
        listArr.append(StatesAndTerritorStruct.init(image: "image6", title: "Tasmania", subtitle: "Teachers Registration Board of Tasmania (TRB)\n" + "NOTE: no minimum or maximum hours of professional learning stipulated", desc1: """
Purpose This policy details the Teachers Registration Board of Tasmania (Board)’s renewal requirements for teachers holding Full Registration and/or Specialist Vocational Education and Training Registration. Policy Statement The purpose of a five-yearly renewal is to ensure that teachers holding current Full Registration and/or Specialist Vocational Education and Training Registration maintain a high standard of professional practice and conduct. Renewal applications allow the Board to confirm if teachers have been active in the profession and/or meeting their professional development requirements, if they continue to be of good character and fit to teach, and if they are complying with any conditions on their registration.

Ongoing competence demonstrated through undertaking professional development If a teacher has engaged in professional development in the last five years, they have met the Board’s professional development requirements. It is advised that teachers keep a record of the professional learning opportunities undertaken over the past cycle of registration, both to support a performance development plan (PDP) and for personal professional records. Renewing teachers should list one or more professional development activities undertaken in their TRB Online account. A range of examples of professional development activities are listed in Appendix 1.
""".trim(), desc2: """
  03 6165 5977
  
  trb.admin@trb.tas.gov.au
  
  GPO Box 539, Hobart, 7001
  """.trim(), desc3: """
The Teachers Registration Act 2000 was amended on 1 July 2013

Appendix 1:
Appendix 1 Professional development includes activities and practices which contribute to a teacher’s professional competence and enhance the quality teaching and learning, such as: • Job embedded opportunities, e.g. Professional Learning Communities or Collaborative Teams (PLC, PLT, CT) onsite – staff and/or team opportunities for collaborative learning. The focus of these opportunities is part of an inquiry cycle of self-improvement grounded in student work samples and monitor evidence of student progress in classrooms. Teachers determine an element of practices to improve, learn, action, and reflect to grow their knowledge and skill with impact measured in student evidence or reflective journaling. • Workshops, seminars, conferences, short courses offered by consultants/ providers. • Contribution to education system initiatives, pilots, trials, and projects. • School-based and /or employer provided professional development in response to identified priorities, including professional development days, guest speakers. • Syllabus, curriculum, and assessment development provided by the Australian Curriculum, Assessment and Reporting Authority (ACARA), education associations and professional associations. • Training for participation in national and state test marking, ACARA, and school-based assessment procedures. • Preparation for and development resulting from formal presentations to colleagues on topics related to improving student learning outcomes. • Leading school-based curriculum and or policy development. • Preparation for and development through providing collegial professional support for preservice or beginning teachers or peers as part of a supervising / mentoring role. • Practitioner enquiry/action research projects, case studies. • Reading of educational publications, journals, discussion papers including critical analysis and impact on professional experience. • Formal study leading to a qualification in education, or a field related to teaching area • Participation in work shadowing, collegial visits, learning communities and other collaborative learning activities. • Participation in online learning activities including web conferences, webinars, self-paced learning programs, networks, forums, and discussion groups.
""".trim()))
        
        listArr.append(StatesAndTerritorStruct.init(image: "image7", title: "Victoria", subtitle: "Victorian Institute of Teaching", desc1: """
By 30 September every year, Victorian Teachers renew their registration by completing an online application for renewal in their “My VIT” account.
To successfully renew their registration, Victorian teachers will need to make the following declarations:
•    about their continuing suitability to be a teacher
•    that they have practised for at least 20 days as a teacher / educational leader (or undertaken equivalent practice)
•    that they have completed at least 20 hours of professional development activity that references the Australian Professional Standards for Teachers.
""".trim(), desc2: """
 """.trim(), desc3:  """
Education and Training Reform Act 2006.
""".trim()))
        
        listArr.append(StatesAndTerritorStruct.init(image: "image8", title: "Western Australia", subtitle: "Teachers Registration Board of Western Australia\n" + "(TRBWA)", desc1: """
4.1 Renewal of registration – requirement for professional learning activities Continuous professional learning is integral to raising teaching standards and is an accepted professional obligation in all professions. Teacher professional learning is an ongoing process supported by planned learning activities and programs designed to enhance professional knowledge, practice and engagement. In respect of teacher registration, it is a requirement that to be eligible to renew registration, a teacher must complete a minimum amount of professional learning during the period of their 2014/04420 Owned by TRBWA Issued 26/10/2020 Uncontrolled when printed Page 2 of 4 current registration. The requirement to undertake a minimum amount of professional learning applies to all registered teachers. There is no pro-rata. The TRBWA generally expects that professional learning activities claimed for renewal of registration purposes are those formal and informal learning experiences aimed to improve the teacher’s knowledge, practice and competencies as set out in the Professional Standards for Teachers in Western Australia (the WA Professional Standards). The TRBWA acknowledges that registered teachers, depending on their career stage and level of experience, may be working at the Highly Accomplished or Lead Teacher career stages as described within the Australian Institute for Teaching and School leadership (AITSL) Australian Professional Standards for Teachers or, as in the case of school leaders, the Australian Professional Standard for Principals, and the Leadership Profiles. The TRBWA requires that all registered teachers, for renewal of their registration, have undertaken learning activities whether formal or informal which are directly related to the relevant Professional Standards (as described in the previous two paragraphs).

The selection of activities undertaken is at the discretion of the individual teacher subject to the requirement that each claimed activity is directly related to the Professional Standards and that relationship has been articulated in the evidence collected and retained by the teacher. The selection of activities will vary according to the teacher’s particular situation, teaching context and current career focus. The hours of professional learning activities do not need to be evenly spread across the registration period. However, at the time of application, the applicant is required to declare that they have undertaken the prescribed number of hours

4.2 What is meant by formal activities? Formal activities may include: • activities offered by professional development providers such as workshops, seminars, online learning • school-based and employer-provided professional development including professional development days, action research projects, mentoring a junior colleague or critical friend • enrolment in a course of study related to teaching and leading to formal qualifications, including postgraduate study • giving conference or workshop presentations or writing for publication. Formal activities must be related to one or more of the elements in the standards at the level (or career stage) to which the applicant is working. Formal activities will generally be evidenced by a certificate of participation, a provider’s signature or some other independent verification.

4.3 What is meant by informal activities? Informal activities may include: • professional reading • professional or collegiate meetings dedicated to teacher professional learning or requiring reflection on professional practice • participation in the development of policy or practice within the educational venue or a wider context • time spent providing advice and feedback with a student who is on a teaching practicum placement • participation on education related Boards, committees, or panels.

4.8 Professional Learning Requirements for renewal the minimum number of hours of professional learning activities that will be required for the renewal of teacher registration are as follows: Registration Category Minimum number of hours of professional learning activities required to be completed


Full Registration 100 hours

Limited or Provisional Registration granted for 3 years 60 hours Limited or Provisional Registration granted for less than 3 years.

Calculated on a pro rata basis for the period since the registration was last granted or renewed, to the date of application at the rate of 20 hours for each year
""".trim(), desc2: """
 info@trb.wa.gov.au
 
 (08) 9223 9100
 
 www.trb.wa.gov.au
 
 TRB
 PO Box 3009
 East Perth
 WA 6892
 
 “TRBWA”: “The selection of activities undertaken is at the discretion of the individual teacher subject to the requirement that each claimed activity is directly related to the Professional Standards…(APST)”
 """.trim(), desc3:  """
The Teacher Registration Act 20 (Act) establishes the Teacher Registration Board of Western Australia.

Subsidiary legislation is:
•    the Teacher Registration (General) Regulations 2012
•    the Teacher Registration (Accreditation of Initial Teacher Education Programmes) Regulations 2012.
""".trim()))  
        
        tblView.tableFooterView = UIView()
        tblView.reloadData()
    }
    
    @IBAction func backBtnTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
}

extension StatesAndTerritoriesViewController : UITableViewDataSource , UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.listArr.count
    }  
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "StatesAndTerritoriesCell") as! StatesAndTerritoriesCell
        cell.imgView.image = UIImage.init(named: self.listArr[indexPath.row].image)
        cell.titleLbl.text = self.listArr[indexPath.row].title
        cell.subTitleLbl.text =  self.listArr[indexPath.row].subtitle
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let viewController = UIStoryboard.statesAndTerritoriesDetailViewController()
        viewController.stateAndTerritorObj = self.listArr[indexPath.row]
        self.navigationController?.pushViewController(viewController, animated: true)
    }  
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
