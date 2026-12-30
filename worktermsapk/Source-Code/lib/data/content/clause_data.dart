import 'package:flutter/material.dart';

import 'package:workterms/data/models/agreement_clause.dart';

/// Agreement-clause lessons that turn contract language into plain meaning.
const List<AgreementClause> kAgreementClauses = <AgreementClause>[
  AgreementClause(
    id: 'clause-role-duties',
    title: 'Role, Duties & Reporting',
    termId: 'job-description',
    simpleMeaning:
        'This clause says what your job is, what you are expected to do and who you report to. It may also allow the employer to change your duties within reason.',
    example:
        'A clause says: "You will work as a Customer Support Associate reporting to the Team Lead and perform such other duties as may be assigned."',
    keyPoints: <String>[
      'Your designation and main duties should match what was discussed in the interview.',
      'Check whether the employer can transfer you to another city or department.',
      'Broad "any other duties" wording is common, but it should not turn into a completely different job.',
    ],
    watchOut:
        'Look for unlimited transfer or duty-change powers. Ask how changes are communicated and whether your salary changes with them.',
    icon: Icons.badge_rounded,
  ),
  AgreementClause(
    id: 'clause-salary-benefits',
    title: 'Salary & Benefits',
    termId: 'salary-structure',
    simpleMeaning:
        'This clause explains how much you are paid, when, and what is fixed or conditional. The detailed break-up is usually in an annexure.',
    example:
        'CTC is Rs 9,00,000: Rs 6,30,000 fixed and Rs 2,70,000 variable, paid quarterly only if company and individual targets are met.',
    keyPoints: <String>[
      'Separate fixed pay from variable pay, bonuses and employer PF contributions.',
      'Check the pay date, revision cycle and whether the offer can be changed before joining.',
      'Ask how overtime, shift allowance and reimbursements are calculated if relevant to your role.',
    ],
    watchOut:
        'A large CTC can hide a small monthly take-home. Ask for an in-hand estimate and a sample payslip.',
    icon: Icons.account_balance_wallet_rounded,
  ),
  AgreementClause(
    id: 'clause-probation',
    title: 'Probation & Confirmation',
    termId: 'probation-period',
    simpleMeaning:
        'Probation is a trial period. The clause states how long it lasts, how performance is reviewed and what notice applies if either side ends the job during probation.',
    example:
        'Probation is six months. During probation, either party may end employment with 15 days notice; confirmation depends on a performance review.',
    keyPoints: <String>[
      'Note the probation length, extension power and notice period during probation.',
      'Check whether benefits such as leave and insurance apply during probation.',
      'Ask for written confirmation and a review date when probation ends.',
    ],
    watchOut:
        'Repeated extensions without clear reasons or a cap can leave you in limbo. Ask what specific improvement is needed.',
    icon: Icons.hourglass_top_rounded,
  ),
  AgreementClause(
    id: 'clause-hours-leave',
    title: 'Working Hours, Leave & Holidays',
    termId: 'working-hours',
    simpleMeaning:
        'This part sets your normal working days and hours, weekly off, leave entitlement, public holidays and how leave must be approved.',
    example:
        'You will work 40 hours a week, Monday to Friday, with 18 days of earned leave, 8 days of sick leave and the companys notified holiday list.',
    keyPoints: <String>[
      'Check shift timings, rotational shifts, weekly off and overtime approval rules.',
      'Compare leave entitlement with statutory minimums for your establishment.',
      'Note carry-forward limits and whether unused leave is encashed on exit.',
    ],
    watchOut:
        'A clause saying leave is "as per company policy from time to time" lets the employer change the policy. Ask for the current policy before joining.',
    icon: Icons.calendar_month_rounded,
  ),
  AgreementClause(
    id: 'clause-notice-termination',
    title: 'Notice Period & Termination',
    termId: 'notice-period',
    simpleMeaning:
        'This clause explains how much notice you must give to resign, how much notice the employer must give to end your job and when pay may replace notice.',
    example:
        'After confirmation, either party may terminate with 60 days written notice or 60 days salary in lieu. During probation, 15 days applies.',
    keyPoints: <String>[
      'Check separate notice periods for probation, confirmation and senior roles.',
      'Note whether the employer can ask you to leave immediately with pay in lieu.',
      'Understand how notice pay is calculated and whether buyout is allowed.',
    ],
    watchOut:
        'Termination "without cause" or "without notice" clauses for confirmed employees deserve a closer look. Check what your contract and applicable law allow.',
    icon: Icons.timer_rounded,
  ),
  AgreementClause(
    id: 'clause-confidentiality',
    title: 'Confidentiality & Company Data',
    termId: 'confidentiality-clause',
    simpleMeaning:
        'You must keep company secrets and sensitive information private, both while working and after you leave.',
    example:
        'An employee may not share customer lists, pricing models or source code with anyone outside the company or use them for personal projects.',
    keyPoints: <String>[
      'Confidentiality usually continues after employment ends.',
      'Return all company property, files and access credentials on exit.',
      'Reporting an illegality to a regulator is different from leaking information to the public.',
    ],
    watchOut:
        'Very broad definitions of confidential information can cover ordinary skills and knowledge. Check whether it restricts your ability to work in your field.',
    icon: Icons.lock_rounded,
  ),
  AgreementClause(
    id: 'clause-ip',
    title: 'Intellectual Property',
    termId: 'intellectual-property-clause',
    simpleMeaning:
        'This clause decides who owns the work, inventions and content you create during your employment.',
    example:
        'Any software, design or content you create in the course of employment using company equipment belongs to the company.',
    keyPoints: <String>[
      'Check whether ownership applies only to work for the company or also to personal projects.',
      'Avoid using company devices, accounts or time for side projects.',
      'Ask whether you may keep a portfolio copy of your work for future job applications.',
    ],
    watchOut:
        'Clauses that assign everything you create during the employment period, even on weekends, are broad. Raise it before signing if you create independently.',
    icon: Icons.lightbulb_rounded,
  ),
  AgreementClause(
    id: 'clause-non-compete',
    title: 'Non-Compete & Non-Solicitation',
    termId: 'non-compete-clause',
    simpleMeaning:
        'Non-compete tries to stop you joining a competitor; non-solicitation tries to stop you poaching clients or colleagues. Both may apply during and after your job.',
    example:
        'You agree not to join a listed competitor for 12 months after leaving and not to contact company clients for 6 months.',
    keyPoints: <String>[
      'Note the duration, geography and exactly who counts as a competitor or client.',
      'Restrictions during employment are generally enforceable; post-employment non-competes are narrowly viewed in India.',
      'Show the clause to your next employer and ask whether they will indemnify you.',
    ],
    watchOut:
        'Even a clause that may not be enforceable can trigger legal notices and delay your new job. Do not assume it is harmless.',
    icon: Icons.block_rounded,
  ),
  AgreementClause(
    id: 'clause-bond',
    title: 'Training Bond & Recovery',
    termId: 'service-bond',
    simpleMeaning:
        'A bond says you will stay for a minimum period or repay training or relocation costs if you leave early.',
    example:
        'The company pays Rs 75,000 for a certification and you agree to stay for 18 months or repay a proportionate amount.',
    keyPoints: <String>[
      'Ask for the exact cost break-up and whether it reduces over time.',
      'Check whether the amount is linked to real, documented expenses.',
      'Get a copy of the bond and any training agreement before signing.',
    ],
    watchOut:
        'Lump-sum penalties unrelated to actual training costs are more likely to be challenged, but disputes are stressful. Clarify before signing.',
    icon: Icons.school_rounded,
  ),
  AgreementClause(
    id: 'clause-grievance-dispute',
    title: 'Grievance, Discipline & Dispute Resolution',
    termId: 'grievance-redressal',
    simpleMeaning:
        'This clause explains how complaints are raised, how misconduct is handled and where disputes are resolved.',
    example:
        'You may raise a grievance with HR, appeal a disciplinary decision within seven days and refer unresolved disputes to arbitration or the labour court.',
    keyPoints: <String>[
      'Note the complaint channel, timelines and who hears an appeal.',
      'Check whether disputes go to arbitration, a labour court or civil courts.',
      'Keep written records of every complaint and response.',
    ],
    watchOut:
        'Clauses that force all disputes into confidential arbitration can limit your options. Understand the forum before agreeing.',
    icon: Icons.balance_rounded,
  ),
];

AgreementClause? clauseById(String id) {
  for (final AgreementClause clause in kAgreementClauses) {
    if (clause.id == id) return clause;
  }
  return null;
}
