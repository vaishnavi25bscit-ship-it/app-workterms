import 'package:workterms/data/models/glossary_term.dart';

/// Exit, separation and final-settlement vocabulary.
const List<GlossaryTerm> kTerminationTerms = <GlossaryTerm>[
  GlossaryTerm(
    id: 'termination',
    term: 'Termination of Employment',
    categoryId: 'termination',
    simpleExplanation: 'The ending of your employment by the employer or by operation of the contract.',
    definition:
        'Termination is the end of an employment relationship. It may be initiated by the employer, occur on expiry of a fixed-term contract, or result from resignation or retirement. The contract, company policy and applicable labour law determine notice, reason, procedure and final dues. In India, employees are generally engaged on a contractual basis, but statutory protections apply to workers covered by industrial and labour laws.',
    example:
        'A company ends a permanent employees employment with 60 days notice as required by the contract and pays salary for the notice period plus accrued leave.',
    importance:
        'Termination affects income, benefits and your record. Ask for the reason and all dues in writing and do not sign documents you do not understand.',
    keyPoints: <String>[
      'Check the notice and termination clause in your contract.',
      'Ask for a written termination letter and full settlement break-up.',
      'Some categories of workers have statutory protection against unfair retrenchment.',
    ],
    relatedTerms: <String>['resignation', 'dismissal', 'full-and-final-settlement'],
    tags: <String>['termination', 'exit', 'job loss'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'resignation',
    term: 'Resignation',
    categoryId: 'termination',
    simpleExplanation: 'Your voluntary decision to leave your job.',
    definition:
        'Resignation is the termination of employment by the employee. It usually takes effect after the notice period stated in the contract or on an earlier date accepted by the employer. Resignation should be in writing, and the employer may waive or buy out part of the notice period.',
    example:
        'An employee submits a resignation letter on 1 June with a 30-day notice period. The employer accepts it, and the last working day is 30 June.',
    importance:
        'How you resign affects your final pay, relieving letter and references. Give proper written notice and complete handover.',
    keyPoints: <String>[
      'Submit a signed resignation letter and keep acknowledgement.',
      'Serve the full notice period unless the employer agrees otherwise.',
      'Complete handover and obtain a relieving letter.',
    ],
    relatedTerms: <String>['notice-period', 'relieving-letter', 'full-and-final-settlement'],
    tags: <String>['resign', 'quit', 'notice'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'dismissal',
    term: 'Dismissal',
    categoryId: 'termination',
    simpleExplanation: 'The employer ending your employment, often for misconduct or poor performance.',
    definition:
        'Dismissal is termination initiated by the employer. It may be for misconduct, persistent poor performance, redundancy or other reasons. For workers covered by industrial law, dismissal for misconduct usually requires a fair inquiry; for other employees, the contract and policy govern notice and procedure, subject to general legal protections.',
    example:
        'Following a disciplinary inquiry that finds an employee falsified expense claims, the employer dismisses the employee without notice as permitted for proven grave misconduct.',
    importance:
        'A dismissal can affect future employment. Ask for the reason in writing, respond through any appeal process and keep all records.',
    keyPoints: <String>[
      'Check whether your role is covered by industrial or Shops and Establishments law.',
      'A fair process usually includes notice of allegations and a chance to respond.',
      'Dismissal without required notice or procedure may be challenged.',
    ],
    relatedTerms: <String>['termination', 'summary-dismissal', 'wrongful-termination'],
    tags: <String>['dismissal', 'fired', 'misconduct'],
  ),
  GlossaryTerm(
    id: 'discharge',
    term: 'Discharge',
    categoryId: 'termination',
    simpleExplanation: 'An employer ending employment for reasons other than misconduct, such as performance or restructuring.',
    definition:
        'Discharge generally refers to termination by the employer for reasons other than punishment for misconduct, such as unsatisfactory performance, redundancy or business restructuring. Depending on the contract and law, discharge may require notice or pay in lieu and may be treated differently from dismissal for misconduct.',
    example:
        'A company restructures a department and discharges a role with 60 days notice and severance as per policy.',
    importance:
        'The label matters for your rights and records. Ask for the written reason and check whether notice and dues comply with your contract.',
    keyPoints: <String>[
      'Discharge should be distinguished from punitive dismissal.',
      'Notice or pay in lieu and severance may apply.',
      'Request a neutral experience or service certificate.',
    ],
    relatedTerms: <String>['dismissal', 'termination', 'severance-pay'],
    tags: <String>['discharge', 'termination', 'restructure'],
  ),
  GlossaryTerm(
    id: 'retrenchment',
    term: 'Retrenchment',
    categoryId: 'termination',
    simpleExplanation: 'Termination of a worker because of surplus staff or cost-cutting, with statutory conditions.',
    definition:
        'Under the Industrial Disputes Act, 1947, retrenchment means termination of a workmans service for any reason other than punishment, voluntary retirement, superannuation or continued ill-health. For covered workmen, employers must generally give one months notice or pay in lieu, retrenchment compensation of 15 days average pay for each completed year of continuous service, and follow last-in-first-out and notification rules where applicable. The Industrial Relations Code, 2020 carries similar protections.',
    example:
        'A factory with surplus workers retrenches a workman with three years of service after giving notice and paying retrenchment compensation of 45 days average pay.',
    importance:
        'Retrenchment has specific legal conditions. Check whether you are a workman under industrial law and whether the compensation and procedure were followed.',
    keyPoints: <String>[
      'Covered workmen generally get notice plus 15 days pay per completed year.',
      'Last-in-first-out applies unless the employer records a special reason.',
      'Retrenchment compensation is distinct from gratuity and leave encashment.',
    ],
    relatedTerms: <String>['layoff', 'redundancy', 'severance-pay'],
    tags: <String>['retrenchment', 'surplus', 'compensation'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'layoff',
    term: 'Layoff',
    categoryId: 'termination',
    simpleExplanation: 'A temporary period when workers are not given work, usually because of a temporary business problem.',
    definition:
        'Layoff under the Industrial Disputes Act, 1947 means the failure, refusal or inability of an employer to give employment to a workman whose name is on the rolls, due to shortage of coal, power, raw materials, accumulation of stock, breakdown of machinery or natural calamity. It is temporary and covered workers may be entitled to layoff compensation for the days they are laid off.',
    example:
        'A factory cannot get raw material for a week and lays off production workers, paying layoff compensation for the days they are not given work.',
    importance:
        'Layoff is not the same as termination. If you are on the rolls but not given work, ask in writing whether it is a layoff and how compensation will be paid.',
    keyPoints: <String>[
      'Layoff is temporary and the employment relationship continues.',
      'Covered workmen may be entitled to layoff compensation.',
      'Permanent closure is retrenchment or closure, not layoff.',
    ],
    relatedTerms: <String>['retrenchment', 'redundancy', 'termination'],
    tags: <String>['layoff', 'temporary', 'no work'],
  ),
  GlossaryTerm(
    id: 'redundancy',
    term: 'Redundancy',
    categoryId: 'termination',
    simpleExplanation: 'A job no longer being needed, often due to automation, restructuring or a downturn.',
    definition:
        'Redundancy describes a situation where an employer no longer needs a role or a number of roles to be done, often because of technology, restructuring, outsourcing or reduced demand. In India, the consequences depend on whether the employee is a workman under industrial law, with retrenchment and closure provisions applying, or a managerial employee governed mainly by contract and policy.',
    example:
        'A company automates a data-entry process and eliminates five positions. Affected employees receive notice, severance and outplacement support under company policy.',
    importance:
        'A redundancy process should be transparent and follow the contract and law. Check selection criteria and all payments before signing a settlement.',
    keyPoints: <String>[
      'Redundancy is about the role, not necessarily your performance.',
      'Ask how roles were selected and whether alternative roles were considered.',
      'Get the financial settlement and reference terms in writing.',
    ],
    relatedTerms: <String>['retrenchment', 'severance-pay', 'layoff'],
    tags: <String>['redundancy', 'restructuring', 'role eliminated'],
  ),
  GlossaryTerm(
    id: 'constructive-dismissal',
    term: 'Constructive Dismissal',
    categoryId: 'termination',
    simpleExplanation: 'Being forced to resign because the employer made working conditions intolerable.',
    definition:
        'Constructive dismissal occurs where an employer substantially breaches the employment contract, such as by cutting pay unlawfully, changing the role fundamentally or creating intolerable conditions, and the employee resigns in response. The resignation may then be treated in law as a termination by the employer. Indian courts recognise this concept in appropriate cases, but the employee must usually show a serious breach and that resignation was not truly voluntary.',
    example:
        'An employee is demoted without cause, paid a much lower salary and told to leave. She resigns and claims the company effectively terminated her employment.',
    importance:
        'If you feel forced out, do not resign in anger without advice. Document the breach and consider legal or union guidance first.',
    keyPoints: <String>[
      'A genuine constructive dismissal requires a serious breach by the employer.',
      'Resigning first can weaken your case, so document everything.',
      'Consult a lawyer or union before deciding to resign and claim.',
    ],
    relatedTerms: <String>['resignation', 'termination', 'wrongful-termination'],
    tags: <String>['constructive dismissal', 'forced resignation', 'breach'],
  ),
  GlossaryTerm(
    id: 'wrongful-termination',
    term: 'Wrongful Termination',
    categoryId: 'termination',
    simpleExplanation: 'A dismissal that breaks the contract, a statute or a fair procedure.',
    definition:
        'Wrongful termination is the ending of employment in breach of the employment contract, statutory protections or a fair procedure. Examples include dismissing without the required notice or pay, terminating for a discriminatory reason or retrenching a covered workman without following industrial law. Remedies may include notice pay, compensation, reinstatement or damages depending on the forum and facts.',
    example:
        'A company dismisses an employee immediately for poor performance without giving the contractual 30 days notice or any inquiry, despite a contract requiring notice.',
    importance:
        'If you think your termination was unlawful, act quickly. Preserve evidence and get legal advice about time limits and forums.',
    keyPoints: <String>[
      'Keep your contract, policies, appraisals and termination letters.',
      'Write down dates and what was said about the termination.',
      'Remedies differ for workmen and managerial employees.',
    ],
    relatedTerms: <String>['dismissal', 'constructive-dismissal', 'notice-pay'],
    tags: <String>['wrongful termination', 'unfair', 'legal'],
  ),
  GlossaryTerm(
    id: 'summary-dismissal',
    term: 'Summary Dismissal',
    categoryId: 'termination',
    simpleExplanation: 'Dismissal without notice for very serious misconduct.',
    definition:
        'Summary dismissal is termination without notice or pay in lieu, usually for grave misconduct such as violence, theft, fraud, serious safety breaches or wilful insubordination. The contract or standing orders must permit it, and a fair inquiry is normally expected for covered workmen so the employee can respond to the allegations.',
    example:
        'An employee is caught stealing company equipment on camera. After an inquiry, the employer dismisses the employee without notice for proven grave misconduct.',
    importance:
        'It is the most serious form of exit and can affect future jobs. Seek advice immediately and use any appeal or legal remedies.',
    keyPoints: <String>[
      'Grave misconduct should be clearly defined in your contract or standing orders.',
      'A fair inquiry is usually required before summary dismissal.',
      'Ask for a written order stating the reasons.',
    ],
    relatedTerms: <String>['dismissal', 'disciplinary-action', 'wrongful-termination'],
    tags: <String>['summary dismissal', 'gross misconduct', 'no notice'],
  ),
  GlossaryTerm(
    id: 'garden-leave',
    term: 'Garden Leave',
    categoryId: 'termination',
    simpleExplanation: 'Being asked to stay away from work during your notice period while still employed and paid.',
    definition:
        'Garden leave is a period during notice when the employer directs the employee not to attend work or contact clients and colleagues. The employee remains employed, continues to receive salary and benefits and remains bound by confidentiality and other duties. It is more common in senior roles where access to sensitive information needs to be restricted.',
    example:
        'After a senior sales director resigns, the company places her on garden leave for the full three-month notice period and pays her salary.',
    importance:
        'You remain an employee but cannot represent the company. Clarify your pay, benefits and outside-work restrictions during garden leave.',
    keyPoints: <String>[
      'Salary and contractual benefits generally continue.',
      'You must not start a competing job during garden leave if the contract prohibits it.',
      'Get the instruction in writing with clear dates.',
    ],
    relatedTerms: <String>['notice-period', 'non-compete-clause', 'post-employment-restrictions'],
    tags: <String>['garden leave', 'notice', 'restrictive'],
  ),
  GlossaryTerm(
    id: 'severance-pay',
    term: 'Severance Pay',
    categoryId: 'termination',
    simpleExplanation: 'Money paid to compensate for losing a job, beyond salary already earned.',
    definition:
        'Severance pay is a termination benefit offered under an employers policy, an agreement or, for covered workmen, retrenchment compensation under industrial law. It is often calculated using years of service and last drawn salary and may be conditional on signing a settlement and returning company property.',
    example:
        'Under a company restructuring policy, an employee with four years of service receives two months of salary as severance in addition to notice pay and accrued leave.',
    importance:
        'Severance is money you may be entitled to in addition to notice and salary. Ask for the calculation in writing and check tax implications.',
    keyPoints: <String>[
      'Severance may be contractual, policy-based or statutory.',
      'Check what you give up if asked to sign a full and final settlement.',
      'Ask for a detailed break-up and tax treatment.',
    ],
    relatedTerms: <String>['retrenchment', 'full-and-final-settlement', 'termination'],
    tags: <String>['severance', 'compensation', 'exit'],
  ),
  GlossaryTerm(
    id: 'full-and-final-settlement',
    term: 'Full and Final Settlement (F&F)',
    categoryId: 'termination',
    simpleExplanation: 'The final calculation and payment of everything owed when you leave a job.',
    definition:
        'Full and final settlement is the closing of all financial accounts between employer and employee on exit. It may include final salary, leave encashment, bonus or incentive dues, gratuity, notice pay, expense reimbursements and deductions for loans, advances or notice shortfall. Employers often pay it within the timeline stated in policy or law.',
    example:
        'On leaving, an employee receives final salary for 12 days, encashment of 8 leave days, pending reimbursement and gratuity, minus a salary advance.',
    importance:
        'Check every line of the F&F statement before signing. It is your last chance to raise missing dues such as leave encashment or bonus.',
    keyPoints: <String>[
      'Request a written break-up of earnings and deductions.',
      'Gratuity, leave encashment and notice recovery should be shown separately.',
      'Keep proof of payment and signed settlement.',
    ],
    relatedTerms: <String>['relieving-letter', 'gratuity', 'leave-encashment', 'notice-pay'],
    tags: <String>['f&f', 'final settlement', 'dues'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'exit-interview',
    term: 'Exit Interview',
    categoryId: 'termination',
    simpleExplanation: 'A conversation about your experience when you are leaving.',
    definition:
        'An exit interview is a discussion or questionnaire conducted near the end of employment to understand why an employee is leaving, what worked well and what could improve. It may be handled by HR or an external party and is usually intended to be constructive, though employees should avoid making allegations they cannot support.',
    example:
        'During her exit interview, an employee says her role lacked growth opportunities and suggests clearer career paths for junior staff.',
    importance:
        'It is a chance to leave constructive feedback and learn about your final settlement and paperwork. Be professional and factual.',
    keyPoints: <String>[
      'You can usually decline or keep feedback brief and constructive.',
      'Ask about pending dues and documents during or after the interview.',
      'Avoid burning bridges; your feedback may be shared with managers.',
    ],
    relatedTerms: <String>['resignation', 'full-and-final-settlement', 'performance-appraisal'],
    tags: <String>['exit interview', 'feedback', 'leaving'],
  ),
  GlossaryTerm(
    id: 'relieving-letter',
    term: 'Relieving Letter',
    categoryId: 'termination',
    simpleExplanation: 'A letter confirming the date you are released from your job.',
    definition:
        'A relieving letter is issued by an employer on the employees last working day or after exit, confirming that the employee has been relieved of duties and has no further service obligation. It is commonly requested by the next employer as proof that the notice period and exit formalities were completed.',
    example:
        'After completing handover and serving her notice, Roomi receives a relieving letter dated 31 August, which she submits to her new employer.',
    importance:
        'Without it, a new employer may delay joining or hold back your offer. Follow up promptly if it is not issued on time.',
    keyPoints: <String>[
      'It should state your designation and last working day.',
      'Complete handover and clearance to avoid delays.',
      'Request it in writing if the employer delays.',
    ],
    relatedTerms: <String>['experience-certificate', 'resignation', 'full-and-final-settlement'],
    tags: <String>['relieving letter', 'exit document', 'last day'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'experience-certificate',
    term: 'Experience Certificate',
    categoryId: 'termination',
    simpleExplanation: 'A letter from your employer confirming your role and period of work.',
    definition:
        'An experience certificate is a document issued by an employer that states the employees designation, period of employment and sometimes a brief description of duties or performance. It is used to prove experience to future employers, universities and other institutions.',
    example:
        'A software tester receives a certificate stating she worked as a QA Engineer from 1 May 2022 to 30 June 2025.',
    importance:
        'It is proof of your work history. Check that dates and designation are accurate before you use it.',
    keyPoints: <String>[
      'Ask for it at exit, even if your next employer does not ask yet.',
      'Dates should match your appointment and relieving letters.',
      'Employers usually provide a factual certificate, not a detailed reference.',
    ],
    relatedTerms: <String>['relieving-letter', 'service-certificate', 'background-verification'],
    tags: <String>['experience', 'certificate', 'exit document'],
  ),
  GlossaryTerm(
    id: 'service-certificate',
    term: 'Service Certificate',
    categoryId: 'termination',
    simpleExplanation: 'A formal record of your employment period and conduct, usually issued at exit.',
    definition:
        'A service certificate is issued by an employer at the end of employment confirming the period of service and, in some cases, conduct and performance. It is similar to an experience certificate and may be required for future employment, government service or pension-related purposes.',
    example:
        'At retirement, a school issues a service certificate confirming 28 years of continuous service as a teacher.',
    importance:
        'Keep it safe with your appointment and relieving letters. Request corrections immediately if dates or designations are wrong.',
    keyPoints: <String>[
      'It confirms the duration of your service.',
      'Some employers issue a combined experience and service certificate.',
      'Check that personal details and dates are accurate.',
    ],
    relatedTerms: <String>['experience-certificate', 'relieving-letter', 'superannuation'],
    tags: <String>['service certificate', 'exit document', 'record'],
  ),
  GlossaryTerm(
    id: 'notice-pay',
    term: 'Notice Pay (Pay in Lieu of Notice)',
    categoryId: 'termination',
    simpleExplanation: 'Salary paid instead of serving or being given the required notice.',
    definition:
        'Notice pay is the amount paid in lieu of the notice period when either the employee or employer does not serve the full notice. If the employee resigns without serving notice, the employer may recover notice pay from dues; if the employer terminates without notice, it may pay notice pay to the employee, unless the contract permits termination without notice for misconduct.',
    example:
        'An employee with a 30-day notice period resigns immediately and pays one month of basic salary as notice pay, or the employer adjusts it against final dues.',
    importance:
        'Notice pay can reduce your final settlement significantly. Confirm whether it is calculated on gross or basic salary and whether buyout is approved.',
    keyPoints: <String>[
      'Notice pay is usually based on the salary defined in the contract.',
      'Employers should get approval and a written calculation before adjusting dues.',
      'Recovery cannot usually exceed actual loss in some circumstances, but contract terms matter.',
    ],
    relatedTerms: <String>['notice-period', 'notice-period-buyout', 'full-and-final-settlement'],
    tags: <String>['notice pay', 'pay in lieu', 'recovery'],
  ),
  GlossaryTerm(
    id: 'notice-period-buyout',
    term: 'Notice Period Buyout',
    categoryId: 'termination',
    simpleExplanation: 'Paying your employer to be released early from your notice period.',
    definition:
        'A notice period buyout is an arrangement where the employee pays the employer, or the new employer pays on the employees behalf, an amount equal to the unserved notice period so the employee can leave earlier. It requires the employers agreement and should be documented in writing with the amount and last working day.',
    example:
        'An employee has a 60-day notice period, serves 30 days and pays salary for the remaining 30 days as a buyout to join a new company sooner.',
    importance:
        'A buyout is not a right unless the contract or policy allows it. Get approval and the exact amount in writing before resigning from the old job.',
    keyPoints: <String>[
      'The employer must agree to the buyout.',
      'Confirm whether the amount is based on basic or gross salary.',
      'Some employers do not permit buyouts for confidential or senior roles.',
    ],
    relatedTerms: <String>['notice-period', 'notice-pay', 'relieving-letter'],
    tags: <String>['buyout', 'notice', 'early release'],
  ),
  GlossaryTerm(
    id: 'post-employment-restrictions',
    term: 'Post-Employment Restrictions',
    categoryId: 'termination',
    simpleExplanation: 'Rules that continue to apply after you leave, such as confidentiality and non-solicitation.',
    definition:
        'Post-employment restrictions are contractual obligations that survive the end of employment. Common examples are confidentiality, non-solicitation of clients or employees, return of property and, in some contracts, non-compete. Their enforceability depends on the clause, its reasonableness and applicable law; in India, post-exit non-compete restraints are generally viewed strictly under Section 27 of the Indian Contract Act, 1872.',
    example:
        'After leaving, a manager cannot take the companys customer list or ask former teammates to join her new firm within the six-month non-solicitation period.',
    importance:
        'Leaving a job does not end every duty. Read your exit letter and contract before copying files or recruiting former colleagues.',
    keyPoints: <String>[
      'Confidentiality and return-of-property duties generally survive exit.',
      'Non-solicitation clauses are narrower than non-compete clauses.',
      'Get legal advice before joining a direct competitor if you have a restrictive clause.',
    ],
    relatedTerms: <String>['confidentiality-clause', 'non-solicitation-clause', 'non-compete-clause', 'garden-leave'],
    tags: <String>['post-employment', 'restrictions', 'exit'],
  ),
  GlossaryTerm(
    id: 'absconding',
    term: 'Absconding from Work',
    categoryId: 'termination',
    simpleExplanation: 'Staying away from work without informing your employer for an extended period.',
    definition:
        'Absconding means remaining absent from duty without authorisation or communication for a period that suggests the employee has abandoned the job, as defined in company policy or standing orders. Employers may treat it as misconduct, issue notices to the employees last known address and eventually terminate after following procedure. The employee may lose dues if the policy permits, but recovery must be lawful.',
    example:
        'An employee stops attending work for 15 days without leave or information. The company sends notices and, after no response, terminates under its abandonment policy.',
    importance:
        'If you must stay away, inform your manager and HR in writing. Leaving silently can turn a manageable absence into misconduct.',
    keyPoints: <String>[
      'Communicate the reason for absence as early as possible.',
      'Employers should make reasonable attempts to contact the employee before terminating.',
      'Ask for the termination and settlement in writing if it happens.',
    ],
    relatedTerms: <String>['termination', 'dismissal', 'disciplinary-action'],
    tags: <String>['absconding', 'absence', 'abandonment'],
  ),
  GlossaryTerm(
    id: 'superannuation',
    term: 'Superannuation (Retirement)',
    categoryId: 'termination',
    simpleExplanation: 'Leaving employment on reaching the retirement age set by the employer.',
    definition:
        'Superannuation is the end of employment when an employee reaches the retirement age specified in the contract or policy. Retirement may bring a pension or provident fund benefits, gratuity and other retirement benefits. Employees on fixed-term contracts may not have a retirement age.',
    example:
        'An employee reaches the companys retirement age of 60 and retires on the last day of the month, receiving gratuity, PF and leave encashment.',
    importance:
        'Plan retirement benefits and paperwork in advance. Ask HR for projections of gratuity, provident fund and any pension benefits.',
    keyPoints: <String>[
      'Retirement age is set by the employer or applicable service rules.',
      'Gratuity and PF are usually paid on superannuation.',
      'Check whether post-retirement medical cover or re-employment is available.',
    ],
    relatedTerms: <String>['gratuity', 'provident-fund', 'full-and-final-settlement'],
    tags: <String>['retirement', 'superannuation', 'exit'],
  ),
];
