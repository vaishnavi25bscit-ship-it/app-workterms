import 'package:workterms/data/models/glossary_term.dart';

/// Employment contract and offer-stage vocabulary.
const List<GlossaryTerm> kContractTerms = <GlossaryTerm>[
  GlossaryTerm(
    id: 'offer-letter',
    term: 'Offer Letter',
    categoryId: 'contracts',
    simpleExplanation: 'A formal invitation from an employer offering you a job.',
    definition:
        'A written document that offers employment on stated terms such as role, salary, joining date, probation and notice period. It becomes binding when you accept it, and it usually points to a fuller employment contract.',
    example:
        'Meera receives an offer letter for a Junior Analyst role at Rs 6,00,000 CTC, with a three-month probation and a 60-day notice period. She must accept it by Friday.',
    importance:
        'Never accept an offer letter in a hurry. Check the salary, role, location, probation and notice terms because these shape your first year at work.',
    keyPoints: <String>[
      'It is an offer, not always the complete contract.',
      'Acceptance in writing creates a binding relationship.',
      'Compare it with the detailed appointment letter before joining.',
    ],
    relatedTerms: <String>['appointment-letter', 'employment-contract', 'probation-period'],
    tags: <String>['offer', 'joining', 'hiring'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'employment-contract',
    term: 'Employment Contract',
    categoryId: 'contracts',
    simpleExplanation: 'The full written agreement that sets out your job and its rules.',
    definition:
        'A legally enforceable agreement between an employer and an employee that records the role, duties, pay, working hours, leave, confidentiality, notice and dispute terms. It can be a formal contract, an appointment letter plus policies, or a collective agreement.',
    example:
        'Rahul signs a two-year employment contract that lists his design work, Rs 8,00,000 annual salary, 24 days of leave and a three-month notice period.',
    importance:
        'This is the main document that defines what you have agreed to do and what your employer has agreed to give you. Keep a signed copy.',
    keyPoints: <String>[
      'Read it together with the offer letter and company policies.',
      'Unclear or unfair clauses can sometimes be negotiated before signing.',
      'Verbal promises are hard to prove; ask for important terms in writing.',
    ],
    relatedTerms: <String>['offer-letter', 'appointment-letter', 'fixed-term-contract'],
    tags: <String>['contract', 'agreement', 'terms'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'appointment-letter',
    term: 'Appointment Letter',
    categoryId: 'contracts',
    simpleExplanation: 'The letter that confirms your appointment and its conditions.',
    definition:
        'A formal letter issued by an employer confirming that you have been appointed to a post. It usually restates the key terms from the offer and adds details such as reporting, duties, salary structure, probation and notice.',
    example:
        'Priya joins as a Sales Executive and receives an appointment letter confirming her Rs 4,50,000 annual salary, reporting manager and a six-month probation.',
    importance:
        'It is the evidence of your appointment and the terms you accepted. Store the signed acceptance copy safely.',
    keyPoints: <String>[
      'It normally supersedes or confirms the offer letter.',
      'Check that the salary and role match what was promised.',
      'Note the documents you must submit and the joining date.',
    ],
    relatedTerms: <String>['offer-letter', 'employment-contract', 'joining-date'],
    tags: <String>['appointment', 'joining', 'letter'],
  ),
  GlossaryTerm(
    id: 'probation-period',
    term: 'Probation Period',
    categoryId: 'contracts',
    simpleExplanation: 'A trial period at the start of a job when performance is reviewed.',
    definition:
        'An initial period, commonly three to six months, during which a new employee is assessed for suitability. Notice periods and some benefits may differ during probation, and confirmation usually depends on satisfactory performance.',
    example:
        'Ankit joins on 1 April with a six-month probation. His manager reviews his work in September and confirms him in October.',
    importance:
        'Ask about notice, pay, leave and confirmation criteria during probation so there are no surprises if the role does not work out.',
    keyPoints: <String>[
      'Probation terms should be in your appointment letter.',
      'Notice periods are often shorter during probation.',
      'A company cannot extend probation indefinitely without a clear contractual basis.',
    ],
    relatedTerms: <String>['probation-extension', 'confirmation-letter', 'notice-period'],
    tags: <String>['probation', 'trial', 'new joiner'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'confirmation-letter',
    term: 'Confirmation Letter',
    categoryId: 'contracts',
    simpleExplanation: 'A letter confirming that you have passed probation and are a permanent employee.',
    definition:
        'After a satisfactory probation review, an employer issues a confirmation letter converting probationary employment into confirmed employment. It may also record the confirmed salary, benefits and revised notice period.',
    example:
        'Neha receives a confirmation letter after six months, moving her notice period from 15 days to 60 days from 1 October.',
    importance:
        'Confirmation secures your permanent status and often unlocks benefits. Follow up in writing if your review is delayed.',
    keyPoints: <String>[
      'Check the effective date and revised notice period.',
      'Keep the letter with your appointment documents.',
      'If confirmation is delayed, ask HR for the reason in writing.',
    ],
    relatedTerms: <String>['probation-period', 'probation-extension', 'permanent-employment'],
    tags: <String>['confirmation', 'probation', 'permanent'],
  ),
  GlossaryTerm(
    id: 'probation-extension',
    term: 'Probation Extension',
    categoryId: 'contracts',
    simpleExplanation: 'Extending the trial period beyond the original end date.',
    definition:
        'A decision by the employer to continue probation for a further period, usually because performance or training needs more time. Whether and how often probation can be extended depends on the contract, company policy and applicable law.',
    example:
        'Sana has a six-month probation that is extended by three months after a review records that she needs more time to meet two targets.',
    importance:
        'An extension affects your confirmation, benefits and job security. Ask for specific goals and a review date in writing.',
    keyPoints: <String>[
      'The contract or policy should allow extension.',
      'Ask what must improve and by when.',
      'Keep a record of the review discussion and targets.',
    ],
    relatedTerms: <String>['probation-period', 'confirmation-letter', 'performance-improvement-plan'],
    tags: <String>['probation', 'extension', 'review'],
  ),
  GlossaryTerm(
    id: 'fixed-term-contract',
    term: 'Fixed-Term Contract',
    categoryId: 'contracts',
    simpleExplanation: 'A job that lasts for a fixed period or until a specific project ends.',
    definition:
        'An employment agreement that ends on a specified date or when a defined task is completed. It is common for projects, seasonal work and replacements. Renewal may depend on business needs and the contract terms.',
    example:
        'A data-entry executive is hired for a six-month fixed-term contract ending on 31 March, with a completion bonus if the project runs full term.',
    importance:
        'Know your end date, renewal conditions and whether benefits differ from permanent staff. Plan your next step before the contract ends.',
    keyPoints: <String>[
      'The end date or completion event should be clearly stated.',
      'Check whether renewal is automatic or subject to review.',
      'Ask how notice and final settlement work on expiry.',
    ],
    relatedTerms: <String>['employment-contract', 'contract-renewal', 'permanent-employment'],
    tags: <String>['fixed-term', 'contract', 'project'],
  ),
  GlossaryTerm(
    id: 'permanent-employment',
    term: 'Permanent Employment',
    categoryId: 'contracts',
    simpleExplanation: 'A continuing job with no fixed end date.',
    definition:
        'Employment that continues until either the employee resigns or the employer ends it according to the contract and applicable law. Permanent employees commonly receive full benefits, longer notice periods and access to internal progression.',
    example:
        'After confirmation, Farhan becomes a permanent employee and becomes eligible for the companys gratuity scheme and group health insurance.',
    importance:
        'Permanent status usually brings stronger benefits and job security, but it does not make the job impossible to terminate lawfully.',
    keyPoints: <String>[
      'Permanent employees still have notice and termination clauses.',
      'Benefits can differ from contract or trainee staff.',
      'Check the effective date of permanent status.',
    ],
    relatedTerms: <String>['confirmation-letter', 'fixed-term-contract', 'termination'],
    tags: <String>['permanent', 'employment', 'benefits'],
  ),
  GlossaryTerm(
    id: 'contract-renewal',
    term: 'Contract Renewal',
    categoryId: 'contracts',
    simpleExplanation: 'Extending or restarting a fixed-term contract for a new period.',
    definition:
        'The process by which an employer and employee agree to continue a fixed-term engagement beyond its original end date. Renewal may be automatic under the contract, subject to performance, or offered on revised terms.',
    example:
        'A six-month contract is renewed for another year with a revised salary after a positive performance review.',
    importance:
        'Raise renewal early, ideally a month before expiry, so you are not left without work or clarity.',
    keyPoints: <String>[
      'Put renewal discussions and any revised terms in writing.',
      'Check whether the break between contracts affects continuity of service.',
      'Ask how renewal affects probation and benefits.',
    ],
    relatedTerms: <String>['fixed-term-contract', 'probation-period', 'permanent-employment'],
    tags: <String>['renewal', 'contract', 'fixed-term'],
  ),
  GlossaryTerm(
    id: 'internship',
    term: 'Internship',
    categoryId: 'contracts',
    simpleExplanation: 'A short learning-focused placement with an organisation.',
    definition:
        'A time-bound opportunity, usually for students or fresh graduates, to gain practical experience under supervision. Interns may receive a stipend or be unpaid, and their engagement can be governed by an internship agreement rather than full employment terms.',
    example:
        'A final-year student completes a three-month content internship with a Rs 10,000 monthly stipend and receives a certificate.',
    importance:
        'An internship should give you real learning and clear expectations. Confirm the stipend, duration, working days and certificate upfront.',
    keyPoints: <String>[
      'Ask for a written internship agreement.',
      'Clarify whether the internship guarantees a job offer.',
      'Understand ownership of work you create during the internship.',
    ],
    relatedTerms: <String>['apprenticeship', 'trainee-agreement', 'offer-letter'],
    tags: <String>['internship', 'student', 'training'],
  ),
  GlossaryTerm(
    id: 'apprenticeship',
    term: 'Apprenticeship',
    categoryId: 'contracts',
    simpleExplanation: 'A structured training-cum-work arrangement, often regulated by law.',
    definition:
        'A formal training programme in which a person learns a trade or occupation while working under an employer, usually for a fixed term. In India, apprenticeships are governed by the Apprentices Act, 1961, which sets out the contract, stipend and training obligations.',
    example:
        'A technician joins a two-year apprenticeship with a manufacturing company, receiving a monthly stipend and on-the-job training in CNC machines.',
    importance:
        'Apprenticeships combine income and skills. Make sure your apprenticeship contract and stipend are registered and clear.',
    keyPoints: <String>[
      'A written apprenticeship contract is normally required.',
      'Stipend rates and training hours are regulated.',
      'Check how the programme ends and whether it leads to a job.',
    ],
    relatedTerms: <String>['internship', 'trainee-agreement', 'fixed-term-contract'],
    tags: <String>['apprentice', 'training', 'stipend'],
  ),
  GlossaryTerm(
    id: 'trainee-agreement',
    term: 'Trainee Agreement',
    categoryId: 'contracts',
    simpleExplanation: 'A contract for a training role, often with a stipend and a fixed duration.',
    definition:
        'An agreement setting out the terms of a trainee position, including training period, stipend or salary, duties, assessment and post-training obligations. Trainee terms can differ from those of confirmed employees.',
    example:
        'A management trainee signs a one-year agreement with a Rs 25,000 monthly stipend, a six-month rotation and a final placement review.',
    importance:
        'Read whether the trainee period counts as employment and whether you must serve a bond or accept a particular posting after training.',
    keyPoints: <String>[
      'Check if the stipend is fixed or performance-linked.',
      'Clarify conversion to full-time employment.',
      'Look for any service bond or recovery clause.',
    ],
    relatedTerms: <String>['internship', 'apprenticeship', 'service-bond'],
    tags: <String>['trainee', 'stipend', 'training'],
  ),
  GlossaryTerm(
    id: 'joining-date',
    term: 'Joining Date',
    categoryId: 'contracts',
    simpleExplanation: 'The date on which your employment officially begins.',
    definition:
        'The agreed first day of employment recorded in the offer or appointment letter. It anchors your service record, salary start date, probation period, leave accrual and eligibility for benefits.',
    example:
        'Your joining date is 10 July. Even if the induction is on 12 July, your salary and service count from 10 July.',
    importance:
        'It determines when your salary, probation and benefits start. If the date changes, get the revised date confirmed in writing.',
    keyPoints: <String>[
      'Salary and service usually start from the joining date.',
      'Keep your joining report or first-day acknowledgement.',
      'A delayed joining can change probation and benefit dates.',
    ],
    relatedTerms: <String>['appointment-letter', 'probation-period', 'offer-letter'],
    tags: <String>['joining', 'start date', 'onboarding'],
  ),
  GlossaryTerm(
    id: 'job-description',
    term: 'Job Description',
    categoryId: 'contracts',
    simpleExplanation: 'A summary of your role, duties, reporting lines and responsibilities.',
    definition:
        'A document describing the purpose of a role, its key responsibilities, reporting relationships, qualifications and performance expectations. It may be attached to the contract or issued as a separate policy document.',
    example:
        'A job description for a Customer Support Associate lists handling 40 calls a day, escalating complaints and reporting to the team leader.',
    importance:
        'A clear job description protects you from being judged on duties you were never told about, and helps you discuss workload.',
    keyPoints: <String>[
      'Ask for an updated version when your role changes.',
      'It should match the role discussed in your interview.',
      'Broad clauses such as any other duties should be read carefully.',
    ],
    relatedTerms: <String>['designation', 'reporting-manager', 'performance-appraisal'],
    tags: <String>['role', 'duties', 'responsibilities'],
  ),
  GlossaryTerm(
    id: 'designation',
    term: 'Designation',
    categoryId: 'contracts',
    simpleExplanation: 'Your official job title in the organisation.',
    definition:
        'The title attached to your position, such as Software Engineer or Assistant Manager. It indicates your role and often your level, though the actual duties and pay are found in the job description and salary terms.',
    example:
        'A candidate is hired with the designation Senior Associate, which the company later changes to Team Lead after a promotion.',
    importance:
        'Your designation affects how others see your role and can influence future jobs. Make sure any change is recorded in writing.',
    keyPoints: <String>[
      'A grand title does not replace written pay and duties.',
      'Promotions and title changes should be documented.',
      'Use your official designation on employment records.',
    ],
    relatedTerms: <String>['job-description', 'appointment-letter', 'reporting-manager'],
    tags: <String>['title', 'role', 'position'],
  ),
  GlossaryTerm(
    id: 'reporting-manager',
    term: 'Reporting Manager',
    categoryId: 'contracts',
    simpleExplanation: 'The person you report to for your work and day-to-day direction.',
    definition:
        'The manager or supervisor to whom an employee reports, usually named in the appointment letter. The reporting manager assigns work, reviews performance and often approves leave and expenses.',
    example:
        'Ananya reports to the Marketing Manager. When she changes teams, HR issues a letter confirming her new reporting manager.',
    importance:
        'Knowing your reporting line prevents confusion about who approves your work, leave and expenses.',
    keyPoints: <String>[
      'The reporting manager is usually stated in your appointment letter.',
      'Matrix reporting can mean two managers; ask how priorities are set.',
      'A change in manager should be communicated in writing.',
    ],
    relatedTerms: <String>['job-description', 'designation', 'performance-appraisal'],
    tags: <String>['manager', 'reporting', 'team'],
  ),
  GlossaryTerm(
    id: 'notice-period',
    term: 'Notice Period',
    categoryId: 'contracts',
    simpleExplanation: 'The advance warning you or your employer must give before ending employment.',
    definition:
        'The period stated in the contract or policy during which an employee who resigns, or an employer that terminates employment, must continue the employment relationship or pay salary in lieu. It is commonly 30, 60 or 90 days and may differ during probation.',
    example:
        'Kavya has a 60-day notice period. She resigns on 5 January, so her last working day is 5 March unless the company agrees to buy out part of the notice.',
    importance:
        'Notice period affects your next joining date and final settlement. Confirm the exact count, including whether notice runs from the date of acceptance.',
    keyPoints: <String>[
      'Give notice in writing and keep proof of submission.',
      'Notice during probation is often shorter.',
      'Unused notice can usually be recovered as notice pay.',
    ],
    relatedTerms: <String>['resignation', 'notice-pay', 'garden-leave'],
    tags: <String>['notice', 'resignation', 'exit'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'non-compete-clause',
    term: 'Non-Compete Clause',
    categoryId: 'contracts',
    simpleExplanation: 'A clause that tries to stop you from working for competitors for a period.',
    definition:
        'A contractual restriction that prevents an employee from joining a competing business or starting a similar business during employment and, in some contracts, for a stated period afterwards. In India, post-employment non-compete restraints are generally difficult to enforce under Section 27 of the Indian Contract Act, while restrictions during employment are more readily enforced.',
    example:
        'A sales manager has a clause saying she cannot join a direct competitor for 12 months after leaving. A court may decline to enforce that post-exit restriction, but the clause can still create practical disputes.',
    importance:
        'It can affect your next job even if it may not be enforceable. Read the scope, duration and geography, and seek advice before signing or moving to a competitor.',
    keyPoints: <String>[
      'Check whether the restriction applies during or after employment.',
      'Broad restrictions may be challenged, but litigation is costly.',
      'Ask your new employer about indemnity if you have a non-compete.',
    ],
    relatedTerms: <String>['non-solicitation-clause', 'confidentiality-clause', 'post-employment-restrictions'],
    tags: <String>['non-compete', 'competitor', 'restriction'],
  ),
  GlossaryTerm(
    id: 'non-solicitation-clause',
    term: 'Non-Solicitation Clause',
    categoryId: 'contracts',
    simpleExplanation: 'A promise not to poach the companys clients or employees after you leave.',
    definition:
        'A clause that restricts a former employee from soliciting the employers customers, clients or employees for a defined period after leaving. It is narrower than a non-compete because it targets active solicitation rather than all competition.',
    example:
        'A recruitment consultant agrees not to contact her former employers clients for six months after resignation.',
    importance:
        'It can limit who you may approach for business after leaving. Check who is covered, for how long and what counts as solicitation.',
    keyPoints: <String>[
      'It usually applies for a limited period and defined group.',
      'General advertising is different from targeted solicitation.',
      'Keep a copy of the clause before you leave.',
    ],
    relatedTerms: <String>['non-compete-clause', 'confidentiality-clause', 'post-employment-restrictions'],
    tags: <String>['solicitation', 'clients', 'exit'],
  ),
  GlossaryTerm(
    id: 'confidentiality-clause',
    term: 'Confidentiality Clause',
    categoryId: 'contracts',
    simpleExplanation: 'A rule that you must keep sensitive company information private.',
    definition:
        'A contractual term requiring employees to protect confidential information such as trade secrets, customer data, pricing, source code and business plans, both during and after employment. It often survives the end of the contract.',
    example:
        'An engineer cannot share the companys unreleased product design with a friend or on social media, even after resigning.',
    importance:
        'A breach can lead to disciplinary action, damages or legal proceedings. Know what is confidential and return company materials on exit.',
    keyPoints: <String>[
      'Confidentiality usually continues after you leave.',
      'Do not take company files or customer lists to a new job.',
      'Whistleblowing to authorities is different from leaking to the public.',
    ],
    relatedTerms: <String>['intellectual-property-clause', 'data-privacy-policy', 'non-solicitation-clause'],
    tags: <String>['confidential', 'secrecy', 'data'],
  ),
  GlossaryTerm(
    id: 'intellectual-property-clause',
    term: 'Intellectual Property Clause',
    categoryId: 'contracts',
    simpleExplanation: 'A clause saying who owns the ideas and work you create for the company.',
    definition:
        'A contract provision that assigns ownership of inventions, designs, code, content and other work created in the course of employment to the employer. It may also cover work created using company resources or during working hours.',
    example:
        'A designer creates a new app icon during office hours. Under the IP clause, the company owns the copyright in that icon.',
    importance:
        'If you create things, check whether the clause covers only work for the company or also personal projects. Avoid using company resources for side projects.',
    keyPoints: <String>[
      'Assignment clauses often extend to work made with company equipment.',
      'Personal projects should be clearly separated from work.',
      'Check whether moral rights or portfolio-use permissions are addressed.',
    ],
    relatedTerms: <String>['confidentiality-clause', 'employment-contract', 'non-solicitation-clause'],
    tags: <String>['intellectual property', 'copyright', 'invention'],
  ),
  GlossaryTerm(
    id: 'service-bond',
    term: 'Service Bond',
    categoryId: 'contracts',
    simpleExplanation: 'An agreement to stay for a set period, often after the company pays for training.',
    definition:
        'A bond or service agreement in which an employee promises to work for a minimum period, usually in exchange for employer-funded training, relocation or study. If the employee leaves early, the bond may require repayment of specified costs. Such bonds must be reasonable and supported by genuine expenses.',
    example:
        'A company pays Rs 50,000 for a six-month certification and asks the employee to stay for two years or repay the training cost if she leaves early.',
    importance:
        'A bond limits your freedom to switch jobs. Check the exact amount, the period and whether the cost is linked to real expenditure.',
    keyPoints: <String>[
      'Bonds for genuine training expenses are more defensible than arbitrary penalties.',
      'Ask for a written break-up of recoverable costs.',
      'Keep proof of any training the company actually provided.',
    ],
    relatedTerms: <String>['trainee-agreement', 'apprenticeship', 'notice-pay'],
    tags: <String>['bond', 'training', 'minimum service'],
  ),
  GlossaryTerm(
    id: 'background-verification',
    term: 'Background Verification',
    categoryId: 'contracts',
    simpleExplanation: 'Checks an employer runs on your education, work history and records.',
    definition:
        'A pre-employment or post-joining check of documents and claims such as identity, education, previous employment, address and criminal records. Employers usually obtain consent before the check and may withdraw an offer if material information is false.',
    example:
        'Before joining, a company verifies your degree certificate, payslips and relieving letter from your previous employer.',
    importance:
        'Small errors in dates or titles can look like misrepresentation. Keep documents accurate and respond promptly to verification queries.',
    keyPoints: <String>[
      'Never fabricate qualifications or experience.',
      'Keep originals and copies of relevant documents ready.',
      'Ask how long verification takes and what happens if it is delayed.',
    ],
    relatedTerms: <String>['offer-letter', 'appointment-letter', 'experience-certificate'],
    tags: <String>['background check', 'verification', 'documents'],
  ),
  GlossaryTerm(
    id: 'offer-acceptance',
    term: 'Offer Acceptance',
    categoryId: 'contracts',
    simpleExplanation: 'Your formal yes to a job offer on the terms the employer stated.',
    definition:
        'Offer acceptance is an employee’s clear agreement to the offer letter, usually in writing or through the company’s onboarding portal before the deadline. Once accepted, the stated terms such as role, joining date, salary, probation and notice period become the basis of the employment relationship, subject to any conditions like background verification.',
    example:
        'Nikhil signs the offer letter and uploads it to the hiring portal before the deadline, accepting a Rs 7,00,000 CTC with a three-month probation.',
    importance:
        'Accept only after reading every term and condition. Keep a copy of the accepted offer and note any conditions you must satisfy.',
    keyPoints: <String>[
      'Acceptance should be in writing before the deadline.',
      'Check conditions such as background verification.',
      'Keep a copy of the accepted offer.',
    ],
    relatedTerms: <String>['offer-letter', 'appointment-letter', 'employment-contract'],
    tags: <String>['acceptance', 'offer', 'joining'],
  ),
];
