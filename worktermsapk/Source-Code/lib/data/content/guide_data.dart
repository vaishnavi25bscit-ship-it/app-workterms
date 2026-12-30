import 'package:flutter/material.dart';

import 'package:workterms/data/models/glossary_term.dart';

/// Employee-rights learning topics, written in plain language with an Indian
/// workplace context.
const List<GuideTopic> kEmployeeRights = <GuideTopic>[
  GuideTopic(
    id: 'right-wages',
    title: 'Wages & Timely Payment',
    category: 'Wages',
    summary:
        'You should be paid at least the legal minimum wage for covered work, on time, with a clear payslip showing how your pay was calculated.',
    icon: Icons.payments_rounded,
    points: <String>[
      'Minimum wages are fixed by the government for scheduled employments and vary by state, skill and category.',
      'Wages must be paid by the agreed date. Unauthorised or excessive deductions are not allowed.',
      'Equal work should receive equal remuneration, regardless of gender.',
      'Ask for an itemised payslip showing basic pay, allowances, overtime and deductions such as PF, ESI or TDS.',
    ],
    example:
      'Ravi works in a covered shop. His state-notified minimum wage is Rs 13,000 a month. His employer cannot pay him less than that, and must pay by the seventh of the following month.',
  ),
  GuideTopic(
    id: 'right-hours',
    title: 'Working Hours & Rest',
    category: 'Working Time',
    summary:
        'The law limits how long you can be required to work and protects your right to breaks, weekly rest and extra pay for overtime in covered workplaces.',
    icon: Icons.schedule_rounded,
    points: <String>[
      'Adult factory workers generally cannot be required to work more than 48 hours a week or 9 hours a day under the Factories Act, 1948.',
      'If you work five and a half hours or more, you should normally get a rest interval of at least half an hour.',
      'Factory overtime is generally paid at twice the ordinary wage rate, and total overtime is capped.',
      'You are entitled to a weekly holiday, generally after six days of work in factories and covered establishments.',
    ],
    example:
      'A factory worker earning Rs 100 an hour works 8 hours a day, six days a week. If she works 4 extra hours, she should generally receive Rs 800 as overtime pay.',
  ),
  GuideTopic(
    id: 'right-leave',
    title: 'Leave & Time Off',
    category: 'Leave',
    summary:
        'Leave lets you rest, recover from illness and care for family without losing your job. Some leave rights come from law; others come from your company policy.',
    icon: Icons.beach_access_rounded,
    points: <String>[
      'Factory workers generally earn one day of leave with wages for every 20 days worked, and covered shops and establishments have similar annual leave rules.',
      'Women in covered establishments are entitled to 26 weeks of paid maternity leave for the first two children, and 12 weeks in specified later cases.',
      'Sick leave, casual leave and paternity leave often depend on company policy, so check your leave policy and contract.',
      'Your employer must not punish you for taking legally protected leave such as maternity leave.',
    ],
    example:
      'A woman employee who has completed the qualifying service in a covered office can take 26 weeks of paid maternity leave for her first child.',
  ),
  GuideTopic(
    id: 'right-safety',
    title: 'Workplace Safety & Dignity',
    category: 'Safety',
    summary:
        'You have the right to a safe workplace, free from harassment, and to speak up when something or someone makes work unsafe or disrespectful.',
    icon: Icons.health_and_safety_rounded,
    points: <String>[
      'Employers must provide safe machinery, protective equipment, fire safety, clean drinking water, toilets and safety training.',
      'Under the POSH Act, 2013, establishments with 10 or more workers must have an Internal Committee to address sexual harassment complaints.',
      'You should not be retaliated against for reporting a hazard, accident or harassment.',
      'You may refuse work that poses an imminent serious risk to your life or health and report it immediately.',
    ],
    example:
      'A worker who reports a leaking chemical drum and is threatened with a transfer for complaining can raise the matter with the safety officer and the grievance committee.',
  ),
  GuideTopic(
    id: 'right-protections',
    title: 'Employment Protections in India',
    category: 'Protections',
    summary:
        'Indian labour law gives you protections beyond wages and leave: written terms, social security, freedom to organise and bans on child and bonded labour.',
    icon: Icons.gavel_rounded,
    points: <String>[
      'You are entitled to key employment terms in writing, such as role, wages, hours, leave and notice.',
      'Covered employees get social security such as Provident Fund, ESI, gratuity and maternity benefits.',
      'Employers cannot employ children below 14 in most work, or adolescents in hazardous jobs, and cannot keep you in bonded labour.',
      'Workers have the right to form or join trade unions and raise industrial disputes through lawful processes.',
      'If your rights are violated, you can use the internal grievance process, Labour Commissioner, labour courts or other authorities.',
    ],
    example:
      'An employee denied her PF contributions for six months can check her EPF passbook, ask HR in writing and complain to the Regional PF Commissioner if needed.',
  ),
];

/// Employer-side duties explained for team leads, managers and business owners.
const List<GuideTopic> kEmployerResponsibilities = <GuideTopic>[
  GuideTopic(
    id: 'duty-fair-treatment',
    title: 'Fair Treatment & Respect',
    category: 'Fair Treatment',
    summary:
        'Every employer must treat employees fairly, pay equally for equal work, prevent harassment and provide a dignified workplace.',
    icon: Icons.handshake_rounded,
    points: <String>[
      'Do not discriminate in hiring, pay, promotion or exit on grounds such as sex, caste, religion or disability.',
      'Pay men and women equally for the same or similar work.',
      'Prevent and address harassment, including sexual harassment through a compliant Internal Committee and POSH policy.',
      'Give employees a safe way to raise grievances and protect them from retaliation.',
    ],
    example:
      'A start-up with 25 employees must constitute an Internal Committee under the POSH Act and display the committee members and complaint process for all staff.',
    isRight: false,
  ),
  GuideTopic(
    id: 'duty-salary',
    title: 'Salary Payment & Deductions',
    category: 'Salary Payment',
    summary:
        'Employers must pay at least minimum wages on time, keep proper records and make only lawful deductions.',
    icon: Icons.receipt_long_rounded,
    points: <String>[
      'Pay wages by the agreed date and at no less than the notified minimum wage for covered employments.',
      'Deduct only what the contract or law permits, such as PF, ESI, TDS, professional tax or authorised advances.',
      'Issue payslips showing earnings and deductions, and pay full and final dues within the required time.',
      'Deposit statutory contributions such as PF, ESI and TDS with the authorities on time.',
    ],
    example:
      'A factory cannot deduct a workers wages for a broken machine unless the loss was caused by the workers negligence, was properly assessed and the deduction stays within legal limits. In general, unauthorised fines or deductions violate wage law.',
    isRight: false,
  ),
  GuideTopic(
    id: 'duty-safety',
    title: 'Workplace Safety',
    category: 'Safety',
    summary:
        'Employers must identify hazards, provide safe equipment and training, and respond properly when accidents happen.',
    icon: Icons.engineering_rounded,
    points: <String>[
      'Maintain safe buildings, machinery, ventilation, lighting, fire exits and drinking water.',
      'Provide free protective equipment, safety training and supervision, especially for hazardous work.',
      'Record and report accidents, maintain safety registers and arrange first aid and emergency response.',
      'Consult workers on safety and act on reported hazards without retaliation.',
    ],
    example:
      'A construction contractor must provide helmets, harnesses and safety training before workers climb scaffolding, and must stop work in unsafe conditions.',
    isRight: false,
  ),
  GuideTopic(
    id: 'duty-benefits',
    title: 'Employee Benefits',
    category: 'Benefits',
    summary:
        'Covered employers must provide statutory benefits such as PF, ESI, gratuity and maternity leave, plus whatever benefits the contract or policy promises.',
    icon: Icons.volunteer_activism_rounded,
    points: <String>[
      'Enrol eligible employees in EPF and ESI, contribute the employers share and deposit it on time.',
      'Pay gratuity to eligible employees after five years of continuous service, and on specified exceptions.',
      'Provide paid maternity leave and, where required, creche facilities; honour contractual leave and insurance benefits.',
      'Issue benefit details to employees and resolve enrolment or claim issues promptly.',
    ],
    example:
      'An establishment with 60 employees must provide a creche facility for children under six, either at the workplace or within a prescribed distance.',
    isRight: false,
  ),
  GuideTopic(
    id: 'duty-legal',
    title: 'Legal Obligations & Records',
    category: 'Compliance',
    summary:
        'Employers must put key terms in writing, maintain statutory registers, follow standing orders where applicable and obey labour inspections.',
    icon: Icons.fact_check_rounded,
    points: <String>[
      'Issue appointment letters and written particulars of wages, hours, leave and notice, and maintain wage and attendance records.',
      'Certify and display standing orders in industrial establishments where the law requires it.',
      'Do not employ child labour or bonded labour, and comply with working-hour, overtime and weekly-rest rules.',
      'Cooperate with labour inspectors and respond to grievances and notices within the stated time.',
    ],
    example:
      'A factory must keep its attendance, overtime and wage registers up to date and produce them for inspection by the Labour Commissioner.',
    isRight: false,
  ),
];

/// Every learning guide, rights first and responsibilities second.
List<GuideTopic> get kAllGuides => <GuideTopic>[
      ...kEmployeeRights,
      ...kEmployerResponsibilities,
    ];

GuideTopic? guideById(String id) {
  for (final GuideTopic topic in kAllGuides) {
    if (topic.id == id) return topic;
  }
  return null;
}
