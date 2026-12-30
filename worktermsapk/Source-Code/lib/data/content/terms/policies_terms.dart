import 'package:workterms/data/models/glossary_term.dart';

/// Everyday workplace policies, conduct rules and performance processes.
const List<GlossaryTerm> kPolicyTerms = <GlossaryTerm>[
  GlossaryTerm(
    id: 'code-of-conduct',
    term: 'Code of Conduct',
    categoryId: 'policies',
    simpleExplanation: 'The basic rules about how employees are expected to behave at work.',
    definition:
        'A code of conduct is a policy that sets out expected standards of behaviour, integrity, respect and professionalism. It usually covers conflicts of interest, gifts, harassment, use of company assets, confidentiality and reporting misconduct. Breach can lead to disciplinary action.',
    example:
        'A code of conduct prohibits accepting expensive gifts from vendors and requires employees to disclose any close relative they recommend for hire.',
    importance:
        'It applies throughout your employment and ignorance is not a defence. Read it during joining and ask about anything unclear.',
    keyPoints: <String>[
      'It usually applies on and off duty in some respects.',
      'Breaches can lead to warnings or termination.',
      'Ask for the latest version and acknowledge it in writing.',
    ],
    relatedTerms: <String>['conflict-of-interest', 'gifts-and-hospitality-policy', 'disciplinary-action'],
    tags: <String>['conduct', 'ethics', 'behaviour'],
  ),
  GlossaryTerm(
    id: 'attendance-policy',
    term: 'Attendance Policy',
    categoryId: 'policies',
    simpleExplanation: 'Rules on reporting to work on time, recording attendance and absenteeism.',
    definition:
        'An attendance policy explains working hours, methods of recording attendance such as biometrics or an app, late-arrival and early-exit rules, leave application procedures and consequences of unauthorised absence. It may also address flexible hours and remote work.',
    example:
        'An office marks attendance through a mobile app and treats three unapproved late arrivals in a month as a half-day absence.',
    importance:
        'Attendance records affect pay, leave and performance reviews. Follow the process for regularising missed punches or absences.',
    keyPoints: <String>[
      'Always record attendance and regularise errors promptly.',
      'Apply for leave in advance except in emergencies.',
      'Unapproved absence can lead to salary deduction or discipline.',
    ],
    relatedTerms: <String>['leave-policy', 'work-from-home-policy', 'disciplinary-action'],
    tags: <String>['attendance', 'punctuality', 'absence'],
  ),
  GlossaryTerm(
    id: 'leave-policy',
    term: 'Leave Policy',
    categoryId: 'policies',
    simpleExplanation: 'The rules for taking time off, accrual, carry-forward and approvals.',
    definition:
        'A leave policy sets out the types of leave available, such as earned leave, sick leave, casual leave and maternity leave, how they accrue, carry-forward limits, approval processes, documentation requirements and encashment rules. Statutory leave continues to apply even if the policy is silent.',
    example:
        'A company provides 18 days of earned leave, 8 days of sick leave and 6 days of casual leave per year, with earned leave carry-forward capped at 30 days.',
    importance:
        'Know your leave balance and approval rules before planning a holiday or handling an illness.',
    keyPoints: <String>[
      'Policy benefits cannot undercut statutory minimums.',
      'Leave without approval may be treated as unauthorised absence.',
      'Ask about carry-forward and encashment limits.',
    ],
    relatedTerms: <String>['earned-leave', 'sick-leave', 'attendance-policy'],
    tags: <String>['leave', 'time off', 'policy'],
  ),
  GlossaryTerm(
    id: 'work-from-home-policy',
    term: 'Work From Home Policy',
    categoryId: 'policies',
    simpleExplanation: 'Rules for doing your job away from the office.',
    definition:
        'A work-from-home policy sets out eligibility, approval, working hours, availability expectations, equipment and internet support, data-security requirements, attendance tracking and performance measures for remote work. It may be temporary, hybrid or fully remote.',
    example:
        'An employee works from home two days a week with manager approval, remains available during 9:30 am to 6:30 pm and uses the company VPN.',
    importance:
        'Remote work does not remove workplace rules. Understand your availability, security and expense obligations before working remotely.',
    keyPoints: <String>[
      'Get approval and confirm the arrangement in writing.',
      'Follow data-security and confidentiality rules at home.',
      'Check who pays for internet, electricity and equipment.',
    ],
    relatedTerms: <String>['hybrid-work-policy', 'attendance-policy', 'it-acceptable-use-policy'],
    tags: <String>['wfh', 'remote', 'policy'],
  ),
  GlossaryTerm(
    id: 'hybrid-work-policy',
    term: 'Hybrid Work Policy',
    categoryId: 'policies',
    simpleExplanation: 'A policy that combines days in the office with days working remotely.',
    definition:
        'A hybrid work policy defines how employees split their time between the workplace and home, including mandatory office days, team anchor days, desk-booking systems, travel reimbursement and performance expectations. It may give managers discretion to approve changes.',
    example:
        'A team must work from the office every Tuesday and Wednesday and may choose the remaining days, subject to manager approval.',
    importance:
        'It affects where you live, your commute and your daily routine. Check whether attendance on anchor days is mandatory before relocating.',
    keyPoints: <String>[
      'Mandatory office days are usually set by team or role.',
      'Rules on relocation and tax may depend on your work location.',
      'Reimbursement for travel to office may differ from remote work support.',
    ],
    relatedTerms: <String>['work-from-home-policy', 'attendance-policy', 'travel-and-expense-policy'],
    tags: <String>['hybrid', 'remote', 'office'],
  ),
  GlossaryTerm(
    id: 'dress-code',
    term: 'Dress Code',
    categoryId: 'policies',
    simpleExplanation: 'Guidance on what to wear at work, events or client meetings.',
    definition:
        'A dress code policy describes expected clothing for the workplace, such as business formal, smart casual, uniforms or safety gear. It may vary by department, day or client-facing role and should be applied reasonably and without discrimination.',
    example:
        'The office allows smart casual clothing Monday to Thursday and business formals for client meetings on Friday. Factory staff must wear provided safety shoes.',
    importance:
        'Dress codes can affect comfort and religion or disability accommodations. Ask HR if a rule conflicts with a genuine need.',
    keyPoints: <String>[
      'Safety equipment requirements must be followed.',
      'Requests for reasonable accommodation can be discussed with HR.',
      'Policies should not discriminate on protected grounds.',
    ],
    relatedTerms: <String>['code-of-conduct', 'health-and-safety-policy', 'anti-discrimination'],
    tags: <String>['dress code', 'attire', 'uniform'],
  ),
  GlossaryTerm(
    id: 'it-acceptable-use-policy',
    term: 'IT Acceptable Use Policy',
    categoryId: 'policies',
    simpleExplanation: 'Rules for using company computers, internet, email and data.',
    definition:
        'An acceptable use policy sets out permitted and prohibited uses of company IT resources, including laptops, email, internet, software, cloud accounts and mobile devices. It often states that company systems may be monitored and that employees must protect passwords, avoid unauthorised software and report security incidents.',
    example:
        'An employee may use the office internet for light personal browsing during breaks but cannot install unlicensed software or share passwords with colleagues.',
    importance:
        'Personal use can blur with company obligations. Do not assume company devices or accounts are private, and follow security rules.',
    keyPoints: <String>[
      'Company devices and accounts are usually monitored and owned by the employer.',
      'Do not install unlicensed software or share credentials.',
      'Report lost devices and phishing attempts immediately.',
    ],
    relatedTerms: <String>['data-privacy-policy', 'social-media-policy', 'confidentiality-clause'],
    tags: <String>['it', 'internet', 'security'],
  ),
  GlossaryTerm(
    id: 'data-privacy-policy',
    term: 'Data Privacy Policy',
    categoryId: 'policies',
    simpleExplanation: 'How an organisation collects, uses, stores and protects personal data.',
    definition:
        'A data privacy policy explains what personal and sensitive data an organisation collects, why it is collected, who it is shared with, how long it is kept and how individuals can exercise their rights. For digital personal data in India, the Digital Personal Data Protection Act, 2023 requires lawful processing, notice, consent and security safeguards.',
    example:
        'A company collects employee bank details for payroll, restricts access to the finance team and does not share them with marketers.',
    importance:
        'Your personal data is valuable. Ask why it is needed, who can see it and how long it will be retained.',
    keyPoints: <String>[
      'Personal data should be collected for a clear lawful purpose.',
      'Sensitive data such as health and biometrics needs stronger protection.',
      'You can ask for access or correction under applicable law and policy.',
    ],
    relatedTerms: <String>['employee-privacy', 'it-acceptable-use-policy', 'background-verification'],
    tags: <String>['data', 'privacy', 'dpdp'],
  ),
  GlossaryTerm(
    id: 'social-media-policy',
    term: 'Social Media Policy',
    categoryId: 'policies',
    simpleExplanation: 'Rules on what employees can post about the company and colleagues online.',
    definition:
        'A social media policy sets expectations for employees use of social platforms, including not disclosing confidential information, not speaking on behalf of the company without authority, respecting colleagues and customers and avoiding harassment online. It should not unlawfully restrict lawful speech or whistleblowing.',
    example:
        'An employee may say they work at a company on a professional profile but may not post screenshots of unreleased products or customer data.',
    importance:
        'Online posts can affect your job and reputation. Check privacy settings and never share confidential or personal data publicly.',
    keyPoints: <String>[
      'Identify yourself as an employee, not a company spokesperson, unless authorised.',
      'Confidentiality duties continue on social media and after exit.',
      'Report impersonation or online harassment to HR and the platform.',
    ],
    relatedTerms: <String>['confidentiality-clause', 'it-acceptable-use-policy', 'code-of-conduct'],
    tags: <String>['social media', 'online', 'policy'],
  ),
  GlossaryTerm(
    id: 'anti-harassment-policy',
    term: 'Anti-Harassment Policy',
    categoryId: 'policies',
    simpleExplanation: 'Rules and procedures to prevent and address harassment at work.',
    definition:
        'An anti-harassment policy prohibits harassment, including sexual harassment and bullying, explains how to complain, lists contact persons and committees, sets timelines for inquiry and protects complainants and witnesses from retaliation. For sexual harassment, it should align with the POSH Act, 2013.',
    example:
        'An employee subjected to repeated unwelcome comments can complain to the Internal Committee, which investigates and recommends action.',
    importance:
        'A respectful workplace is a right, not a luxury. Know the reporting channel and preserve evidence of incidents.',
    keyPoints: <String>[
      'Complaints should be handled confidentially and time-bound.',
      'Retaliation against complainants is itself misconduct.',
      'Bystanders can support by documenting or reporting concerns.',
    ],
    relatedTerms: <String>['posh', 'code-of-conduct', 'grievance-redressal'],
    tags: <String>['harassment', 'respect', 'policy'],
  ),
  GlossaryTerm(
    id: 'whistleblower-policy',
    term: 'Whistleblower Policy',
    categoryId: 'policies',
    simpleExplanation: 'A protected way to report fraud, illegality or serious misconduct.',
    definition:
        'A whistleblower policy encourages employees and others to report concerns about fraud, bribery, unsafe practices, discrimination or other serious wrongdoing without fear of retaliation. It usually provides multiple reporting channels, confidentiality and investigation procedures, and may be overseen by an ethics committee or audit committee.',
    example:
        'An accountant notices inflated invoices and reports them through the ethics hotline. The company investigates without revealing the accountants identity.',
    importance:
        'Silence can let small problems become serious harm. Use the official channel and keep records of your report.',
    keyPoints: <String>[
      'Reports should be made in good faith through the stated channel.',
      'Retaliation against a genuine whistleblower is prohibited.',
      'Confidentiality is protected as far as legally possible.',
    ],
    relatedTerms: <String>['grievance-redressal', 'code-of-conduct', 'anti-harassment-policy'],
    tags: <String>['whistleblower', 'ethics', 'reporting'],
  ),
  GlossaryTerm(
    id: 'conflict-of-interest',
    term: 'Conflict of Interest',
    categoryId: 'policies',
    simpleExplanation: 'When personal interests could interfere with your duty to the employer.',
    definition:
        'A conflict of interest arises when an employees personal, financial or family interests could influence, or appear to influence, their work decisions. Policies usually require employees to disclose outside employment, board roles, investments with suppliers or relationships with candidates and vendors, and to recuse themselves from related decisions.',
    example:
        'A hiring manager whose close friend applies for a role should disclose the relationship and step out of the interview and selection process.',
    importance:
        'Even the appearance of a conflict can damage trust. Disclose early and follow the recusal process.',
    keyPoints: <String>[
      'Disclose actual, potential and perceived conflicts in writing.',
      'Step back from decisions where you have a personal interest.',
      'Outside employment may need prior approval.',
    ],
    relatedTerms: <String>['code-of-conduct', 'gifts-and-hospitality-policy', 'dual-employment-policy'],
    tags: <String>['conflict', 'integrity', 'disclosure'],
  ),
  GlossaryTerm(
    id: 'gifts-and-hospitality-policy',
    term: 'Gifts & Hospitality Policy',
    categoryId: 'policies',
    simpleExplanation: 'Limits on accepting or offering gifts, meals and entertainment.',
    definition:
        'A gifts and hospitality policy sets value limits and approval requirements for accepting or offering gifts, meals, travel and entertainment in a business context. It aims to prevent bribery and undue influence and often requires disclosure of anything beyond a nominal value.',
    example:
        'An employee may accept a Rs 500 diary from a vendor but must decline a weekend resort trip and declare a festival hamper worth Rs 2,000.',
    importance:
        'A free gift can create an obligation or look like a bribe. When in doubt, disclose it or politely decline.',
    keyPoints: <String>[
      'Cash and cash equivalents should generally never be accepted.',
      'Know the value limit and approval process in your policy.',
      'Declare gifts and hospitality promptly in the register.',
    ],
    relatedTerms: <String>['conflict-of-interest', 'code-of-conduct', 'travel-and-expense-policy'],
    tags: <String>['gifts', 'hospitality', 'bribery'],
  ),
  GlossaryTerm(
    id: 'travel-and-expense-policy',
    term: 'Travel & Expense Policy',
    categoryId: 'policies',
    simpleExplanation: 'Rules for booking work travel and claiming reimbursement.',
    definition:
        'A travel and expense policy specifies how business travel should be booked, eligible classes of travel, hotel and meal limits, approval requirements, advance payments and the documentation needed to claim reimbursement. It also sets timelines for submitting claims.',
    example:
        'An employee travelling to another city books economy train travel through the company portal and submits hotel and meal bills within 15 days of returning.',
    importance:
        'Following the policy ensures you are repaid. Out-of-policy spending may be rejected or recovered from you.',
    keyPoints: <String>[
      'Get pre-approval for travel and unusual expenses.',
      'Submit original bills within the stated deadline.',
      'Personal extensions are usually at your own cost.',
    ],
    relatedTerms: <String>['reimbursement', 'hybrid-work-policy', 'gifts-and-hospitality-policy'],
    tags: <String>['travel', 'expense', 'reimbursement'],
  ),
  GlossaryTerm(
    id: 'substance-abuse-policy',
    term: 'Substance Abuse Policy',
    categoryId: 'policies',
    simpleExplanation: 'Rules about alcohol and drugs at work and support for employees.',
    definition:
        'A substance abuse policy prohibits being under the influence of alcohol or illegal drugs at work or while on company business, sets rules for testing where lawful, and may provide confidential support, counselling or rehabilitation options. It can also cover prescription medication that impairs safety.',
    example:
        'An employee who is prescribed a sedative that causes drowsiness must inform the manager if operating machinery or driving for work could be unsafe.',
    importance:
        'Safety comes first, especially in operational roles. Seeking help early is better than hiding a problem until an accident occurs.',
    keyPoints: <String>[
      'Reporting to work impaired can lead to discipline.',
      'Ask about confidential employee assistance programmes.',
      'Disclose impairing medication if your role is safety-sensitive.',
    ],
    relatedTerms: <String>['health-and-safety-policy', 'disciplinary-action', 'code-of-conduct'],
    tags: <String>['substance', 'alcohol', 'drugs', 'safety'],
  ),
  GlossaryTerm(
    id: 'health-and-safety-policy',
    term: 'Health & Safety Policy',
    categoryId: 'policies',
    simpleExplanation: 'The employers written commitment and rules for keeping workers safe.',
    definition:
        'A health and safety policy explains how an organisation identifies hazards, controls risks, provides protective equipment and training, responds to accidents and involves workers in safety. It supports statutory duties under the Factories Act, 1948 and the Occupational Safety, Health and Working Conditions Code, 2020, among others.',
    example:
        'A warehouse policy requires daily forklift checks, marked pedestrian routes, fire drills every quarter and immediate reporting of near-misses.',
    importance:
        'Safety rules exist to prevent injury. Report hazards and near-misses even when no one was hurt.',
    keyPoints: <String>[
      'Employers must provide a safe system of work and training.',
      'Workers must follow safety instructions and use protective gear.',
      'Accidents and dangerous occurrences should be recorded and reported.',
    ],
    relatedTerms: <String>['safe-working-conditions', 'substance-abuse-policy', 'disciplinary-action'],
    tags: <String>['health', 'safety', 'policy'],
  ),
  GlossaryTerm(
    id: 'performance-improvement-plan',
    term: 'Performance Improvement Plan (PIP)',
    categoryId: 'policies',
    simpleExplanation: 'A structured plan to help an employee meet specific performance goals within a set time.',
    definition:
        'A PIP is a documented process used when an employees performance is below expectations. It sets out specific gaps, measurable goals, support such as training or mentoring, review dates and the consequences of not meeting the goals. A fair PIP should be clear, achievable and time-bound.',
    example:
        'A support agent receives a 60-day PIP with targets for call quality and resolution time, weekly coaching and a final review on day 60.',
    importance:
        'Take a PIP seriously, but also confirm that the targets and support are fair. Keep records of coaching and your progress.',
    keyPoints: <String>[
      'Ask for specific, measurable goals and review dates.',
      'Document the support and feedback you receive.',
      'Failure of a PIP can lead to further action, including termination.',
    ],
    relatedTerms: <String>['performance-appraisal', 'warning-letter', 'probation-extension'],
    tags: <String>['pip', 'performance', 'improvement'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'performance-appraisal',
    term: 'Performance Appraisal',
    categoryId: 'policies',
    simpleExplanation: 'The periodic review of your work against goals and expectations.',
    definition:
        'A performance appraisal is a formal review, often annual or half-yearly, of an employees achievements, behaviour and development needs against set goals. It can influence increments, bonuses, promotions and development plans and may involve self-assessment and multi-rater feedback.',
    example:
        'At the annual appraisal, an employee reviews six goals with her manager, receives a rating of Meets Expectations and a 7% increment.',
    importance:
        'Appraisals shape pay and career growth. Track your achievements through the year and ask for clear goals and feedback.',
    keyPoints: <String>[
      'Agree goals at the start of the cycle.',
      'Keep evidence of your results and positive feedback.',
      'Ask for specific reasons if a rating or increment is unclear.',
    ],
    relatedTerms: <String>['increment', 'performance-improvement-plan', 'job-description'],
    tags: <String>['appraisal', 'review', 'performance'],
  ),
  GlossaryTerm(
    id: 'disciplinary-action',
    term: 'Disciplinary Action',
    categoryId: 'policies',
    simpleExplanation: 'Steps an employer takes when an employee breaches rules or underperforms seriously.',
    definition:
        'Disciplinary action is a formal response to alleged misconduct or persistent rule-breaking, ranging from counselling and warning letters to suspension, withholding of increment or termination. Fair procedure usually requires notice of allegations, a chance to respond, an inquiry where appropriate and proportionate punishment.',
    example:
        'After an inquiry finds an employee repeatedly shared confidential pricing with an outsider, the employer issues a final warning and mandatory training.',
    importance:
        'If you face disciplinary action, read the allegation carefully, respond in writing and follow the appeal process. Keep copies of all notices.',
    keyPoints: <String>[
      'You should be told the allegations and given a chance to reply.',
      'Serious misconduct may require a domestic enquiry.',
      'Punishment should be proportionate and consistent.',
    ],
    relatedTerms: <String>['warning-letter', 'show-cause-notice', 'summary-dismissal'],
    tags: <String>['discipline', 'misconduct', 'procedure'],
  ),
  GlossaryTerm(
    id: 'warning-letter',
    term: 'Warning Letter',
    categoryId: 'policies',
    simpleExplanation: 'A written notice that your conduct or performance is unacceptable.',
    definition:
        'A warning letter records a concern about an employees behaviour, attendance or performance and warns of consequences if it continues. It may be a first or final warning and is often placed on the employees personnel file for a stated period.',
    example:
        'An employee who repeatedly arrives late receives a written warning stating that further lateness may lead to deduction of pay or disciplinary action.',
    importance:
        'Never ignore a warning letter. Respond calmly, correct the issue and ask for clarification if the expectations are unclear.',
    keyPoints: <String>[
      'Read the letter and note the response deadline.',
      'You can usually submit a written explanation for the record.',
      'Ask how long the warning remains active.',
    ],
    relatedTerms: <String>['disciplinary-action', 'show-cause-notice', 'performance-improvement-plan'],
    tags: <String>['warning', 'discipline', 'letter'],
  ),
  GlossaryTerm(
    id: 'show-cause-notice',
    term: 'Show Cause Notice',
    categoryId: 'policies',
    simpleExplanation: 'A formal letter asking you to explain an alleged lapse or misconduct.',
    definition:
        'A show cause notice is a written communication that sets out an alleged act or omission and asks the employee to explain why action should not be taken. It is usually the first formal step in a disciplinary process and should give enough details and a reasonable time to reply.',
    example:
        'An employee is issued a show cause notice for an unauthorised absence of ten days, asking for a written explanation within seven days.',
    importance:
        'A reply can shape what happens next. Read the allegations, gather facts and respond within the deadline, preferably with documents.',
    keyPoints: <String>[
      'Do not ignore the deadline; ask for more time in writing if needed.',
      'Reply point by point and attach supporting evidence.',
      'Keep proof that you submitted the reply.',
    ],
    relatedTerms: <String>['disciplinary-action', 'warning-letter', 'grievance-redressal'],
    tags: <String>['show cause', 'notice', 'discipline'],
  ),
  GlossaryTerm(
    id: 'dual-employment-policy',
    term: 'Dual Employment (Moonlighting) Policy',
    categoryId: 'policies',
    simpleExplanation: 'Rules on taking a second job or freelance work alongside your main job.',
    definition:
        'A dual employment or moonlighting policy states whether employees may take outside work, and if so, what approval, disclosure and limits apply. It often prohibits working for competitors, using company time or resources, or doing work that creates a conflict or harms performance.',
    example:
        'An employee must get written approval before taking weekend freelance design projects and cannot work for a company client or competitor.',
    importance:
        'Undisclosed outside work can breach your contract and lead to termination. Check your contract and policy before accepting a side project.',
    keyPoints: <String>[
      'Some contracts prohibit all outside employment; others allow approved work.',
      'Never use employer time, devices or confidential information for side work.',
      'Disclose and get approval before starting.',
    ],
    relatedTerms: <String>['conflict-of-interest', 'code-of-conduct', 'intellectual-property-clause'],
    tags: <String>['moonlighting', 'dual employment', 'freelance'],
  ),
  GlossaryTerm(
    id: 'leave-without-pay',
    term: 'Leave Without Pay (LWP)',
    categoryId: 'policies',
    simpleExplanation: 'Time off approved when you have no paid leave left; salary is deducted for those days.',
    definition:
        'Leave Without Pay is an approved absence from work for which the employee receives no salary. Employers usually grant it when paid leave balances are exhausted or for long personal reasons, subject to manager and HR approval. LWP days can reduce monthly salary proportionately and may affect continuous-service calculations.',
    example:
        'An employee has used all earned leave for a family trip and takes three additional days as LWP; the payslip deducts salary for those three days.',
    importance:
        'Check how LWP affects salary, benefits, PF contributions and attendance incentives before applying.',
    keyPoints: <String>[
      'LWP requires approval like other leave.',
      'Salary is generally deducted for the leave days.',
      'Long LWP may affect service continuity and benefits.',
    ],
    relatedTerms: <String>['leave-policy', 'earned-leave', 'salary-slip'],
    tags: <String>['lwp', 'unpaid leave', 'leave policy'],
  ),
];
