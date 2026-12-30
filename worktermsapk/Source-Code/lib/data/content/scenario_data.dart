import 'package:workterms/data/models/work_scenario.dart';

/// Interactive, real-world workplace scenarios for practice.
const List<WorkScenario> kWorkScenarios = <WorkScenario>[
  WorkScenario(
    id: 'scenario-offer-mismatch',
    title: 'The Offer Letter Does Not Match',
    category: 'Contracts',
    situation:
        'Your offer letter says your annual CTC is Rs 6,00,000. When the appointment letter arrives, it says Rs 5,40,000 fixed plus variable pay of up to Rs 60,000. HR says, "It is the same thing."',
    question: 'What is the best next step?',
    choices: <String>[
      'Sign immediately and sort it out after joining.',
      'Reply in writing asking HR to explain the break-up and correct the mismatch before you sign.',
      'Ignore the appointment letter and rely only on the offer letter.',
    ],
    bestChoiceIndex: 1,
    explanation:
        'CTC includes variable and employer contributions, so a package can look the same on paper while your fixed monthly pay is lower. Ask for the full salary structure and a corrected letter before accepting. A written clarification protects you if the two documents conflict.',
    relatedTerms: <String>['offer-letter', 'appointment-letter', 'ctc', 'variable-pay'],
    takeaway: 'Never sign a document that contradicts terms you rely on.',
  ),
  WorkScenario(
    id: 'scenario-notice-buyout',
    title: 'New Job, Old Notice Period',
    category: 'Exit',
    situation:
        'You have a 60-day notice period. Your new employer wants you to join in 30 days and offers to pay a buyout. Your current manager has not yet agreed to release you early.',
    question: 'What should you do first?',
    choices: <String>[
      'Resign immediately and tell the new employer you will join in 30 days.',
      'Ask your current employer in writing whether an early release or buyout is acceptable, and only then confirm your joining date.',
      'Stop going to work after 30 days and hope the buyout gets sorted out.',
    ],
    bestChoiceIndex: 1,
    explanation:
        'A notice buyout needs the employers agreement unless your contract gives you an unconditional right to pay and leave. Resigning before confirming the early release can leave you without a relieving letter and cost you notice pay. Get the amount, last working day and buyout approval in writing.',
    relatedTerms: <String>['notice-period', 'notice-period-buyout', 'notice-pay', 'relieving-letter'],
    takeaway: 'A buyout is a negotiation, not an automatic right.',
  ),
  WorkScenario(
    id: 'scenario-pf-missing',
    title: 'Where Is My PF?',
    category: 'Salary',
    situation:
        'You notice that your payslip shows an employee PF deduction every month, but your EPF passbook shows no deposits for the last four months. Payroll says there is a "technical issue".',
    question: 'What is the most effective response?',
    choices: <String>[
      'Stop saving payslips because the money is already deducted.',
      'Email HR and payroll with the payslip copies, ask for the deposit dates in writing, and check your EPF passbook again before escalating to the EPFO.',
      'Ask for the PF amount to be paid to you in cash instead.',
    ],
    bestChoiceIndex: 1,
    explanation:
        'The deduction on your payslip is only half the story; the employer must deposit both shares with the EPFO. A written query creates a record. If deposits still do not appear, you can raise a grievance with the Regional PF Commissioner.',
    relatedTerms: <String>['provident-fund', 'salary-slip', 'ctc'],
    takeaway: 'Check your EPF passbook, not just your payslip.',
  ),
  WorkScenario(
    id: 'scenario-sunday-work',
    title: 'The Sunday Launch',
    category: 'Rights',
    situation:
        'Your manager asks you to work this Sunday for a product launch. You are a factory worker with a fixed weekly off, and no one has mentioned overtime or a compensatory off.',
    question: 'What should you do before agreeing?',
    choices: <String>[
      'Agree politely and assume the company will pay you later.',
      'Ask in writing whether the day will be paid as overtime at the applicable rate or given as an approved compensatory off, and record the hours you work.',
      'Refuse to work and walk out without saying anything.',
    ],
    bestChoiceIndex: 1,
    explanation:
        'For covered factory workers, work beyond normal hours can attract overtime at twice the ordinary rate, and work on a weekly off is restricted. Even where company policy provides comp off instead, you should confirm the arrangement and approval in writing. Keep your own record of hours worked.',
    relatedTerms: <String>['weekly-off', 'overtime', 'compensatory-off', 'working-hours'],
    takeaway: 'Confirm how extra work will be compensated before you do it.',
  ),
  WorkScenario(
    id: 'scenario-harassment',
    title: 'Unwelcome Comments at Work',
    category: 'Safety',
    situation:
        'A senior colleague repeatedly makes sexual comments about your appearance and touches your shoulder despite your clear discomfort. You are worried about your probation and career.',
    question: 'Which step best fits the POSH framework?',
    choices: <String>[
      'Confront the colleague publicly in a team meeting.',
      'Write down the dates, words and any witnesses, and complain to the Internal Committee (IC) under the POSH policy.',
      'Wait until probation ends; the behaviour will probably stop.',
    ],
    bestChoiceIndex: 1,
    explanation:
        'The POSH Act, 2013 provides a confidential, time-bound inquiry through the Internal Committee in covered workplaces. A written complaint with dates, incidents and witnesses helps the committee. Retaliation against a complainant is prohibited. You may also seek support from HR, a trusted manager or a POSH external member.',
    relatedTerms: <String>['posh', 'anti-harassment-policy', 'grievance-redressal'],
    takeaway: 'Document the incidents and use the Internal Committee.',
  ),
  WorkScenario(
    id: 'scenario-vague-pip',
    title: 'A Vague PIP',
    category: 'Performance',
    situation:
        'You are placed on a 30-day Performance Improvement Plan. The document says only that you must "improve attitude and performance". No targets, examples or review dates are given.',
    question: 'What is the best response?',
    choices: <String>[
      'Sign it without comments and start applying elsewhere immediately.',
      'Ask for specific, measurable goals, the support you will receive, review dates and how success will be assessed, and confirm these in writing.',
      'Refuse to attend any PIP meetings until HR apologises.',
    ],
    bestChoiceIndex: 1,
    explanation:
        'A fair PIP should tell you what is wrong, what improvement looks like and when you will be reviewed. Asking for clear goals and support is professional and gives you a fair chance to succeed. Keep copies of your goals, progress and feedback. Signing with "received" is different from agreeing that the plan is fair.',
    relatedTerms: <String>['performance-improvement-plan', 'performance-appraisal', 'probation-extension'],
    takeaway: 'Turn vague expectations into measurable goals in writing.',
  ),
  WorkScenario(
    id: 'scenario-training-bond',
    title: 'The Training Bond Before Joining',
    category: 'Contracts',
    situation:
        'A company offers you a job on condition that you sign a Rs 2,00,000 bond for 18 months because it will provide a three-day induction. You have not seen the break-up of costs.',
    question: 'What should you do?',
    choices: <String>[
      'Sign the bond; all bonds are automatically valid.',
      'Ask for the bond and training-cost details in writing, check what the Rs 2,00,000 covers, and take advice before signing.',
      'Accept the job and later claim you never read the bond.',
    ],
    bestChoiceIndex: 1,
    explanation:
        'Service bonds linked to genuine employer-funded training can be enforceable if the amount and period are reasonable. A large sum for a short induction may be hard to justify. Request the exact costs, whether they reduce over time, and what triggers repayment, and seek legal advice if the amount is significant.',
    relatedTerms: <String>['service-bond', 'trainee-agreement', 'apprenticeship'],
    takeaway: 'A bond should match real costs, not act as a penalty.',
  ),
  WorkScenario(
    id: 'scenario-immediate-exit',
    title: 'Asked to Leave Immediately',
    category: 'Exit',
    situation:
        'You resign with 60 days notice. Your employer replies that you should stop coming to work tomorrow but "there is no need to pay the notice period because you resigned". Your contract allows the employer to pay salary in lieu of notice.',
    question: 'What is the best next step?',
    choices: <String>[
      'Accept it; once you resign you lose all notice rights.',
      'Ask HR in writing to confirm your last working day and whether the company is paying salary in lieu of the unserved notice as the contract provides.',
      'Continue attending office every day even after being told not to come.',
    ],
    bestChoiceIndex: 1,
    explanation:
        'If the employer releases you before your notice ends, the contract may require it to pay salary in lieu for the unserved period, depending on how the clause is worded. A written query clarifies whether the company is invoking pay in lieu, waiving notice or treating the period differently. Keep the reply and your resignation acceptance.',
    relatedTerms: <String>['notice-pay', 'notice-period', 'garden-leave', 'full-and-final-settlement'],
    takeaway: 'Get the last working day and pay-in-lieu position in writing.',
  ),
  WorkScenario(
    id: 'scenario-client-list',
    title: 'The Client List Request',
    category: 'Exit',
    situation:
        'You are leaving for a competitor. A friend at your new company asks you to bring the customer contact list and pricing sheet from your current employer to "get a head start".',
    question: 'What should you do?',
    choices: <String>[
      'Share it because you created most of the contacts yourself.',
      'Do not take or share the list or pricing data; it is confidential business information protected after exit.',
      'Share only the pricing sheet because contacts are not confidential.',
    ],
    bestChoiceIndex: 1,
    explanation:
        'Customer lists and pricing are classic confidential information. Your confidentiality clause usually survives resignation, and a non-solicitation clause may also restrict approaching clients. Copying files can lead to injunctions, damages and dismissal at the new job. Build your new client base lawfully after joining.',
    relatedTerms: <String>['confidentiality-clause', 'non-solicitation-clause', 'post-employment-restrictions'],
    takeaway: 'Confidential duties follow you out of the door.',
  ),
  WorkScenario(
    id: 'scenario-unsafe-machine',
    title: 'The Machine Without a Guard',
    category: 'Safety',
    situation:
        'Your supervisor asks you to operate a cutting machine with its safety guard removed to finish an urgent order. You have not been trained on that machine.',
    question: 'What is the safest and most appropriate action?',
    choices: <String>[
      'Operate it slowly and carefully without telling anyone.',
      'Do not operate it; report the missing guard and lack of training to the supervisor and safety officer, and record your concern in writing.',
      'Ask a co-worker to do it instead.',
    ],
    bestChoiceIndex: 1,
    explanation:
        'Employers must provide safe machinery, guarding and training. You should not operate equipment you are not trained for or that is unsafe. Reporting the hazard protects you and your co-workers, and retaliation for raising a genuine safety concern is not acceptable.',
    relatedTerms: <String>['safe-working-conditions', 'health-and-safety-policy', 'working-hours'],
    takeaway: 'No deadline is worth an unsafe machine.',
  ),
];

WorkScenario? scenarioById(String id) {
  for (final WorkScenario scenario in kWorkScenarios) {
    if (scenario.id == id) return scenario;
  }
  return null;
}
