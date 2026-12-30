import 'package:workterms/data/models/quiz_question.dart';

/// Twenty-question final knowledge check covering all five glossary categories.
const List<QuizQuestion> kQuizQuestions = <QuizQuestion>[
  QuizQuestion(
    id: 'q1',
    question: 'What does CTC (Cost to Company) usually include?',
    options: <String>[
      'Only your monthly take-home salary',
      'Your fixed salary, allowances and employer costs such as PF and gratuity provision',
      'Only the basic salary shown on your payslip',
      'Tax refunds received from the government',
    ],
    correctIndex: 1,
    explanation:
        'CTC is the total annual cost an employer incurs for an employee. It includes fixed pay, allowances and employer contributions, so take-home pay is lower than CTC.',
    category: 'Salary & Benefits',
    termId: 'ctc',
  ),
  QuizQuestion(
    id: 'q2',
    question: 'Which document is a formal invitation offering you a job on stated terms?',
    options: <String>['Relieving letter', 'Offer letter', 'Salary slip', 'Experience certificate'],
    correctIndex: 1,
    explanation:
        'An offer letter offers employment on terms such as role, salary, joining date and probation. Accepting it in writing creates a binding relationship.',
    category: 'Employment Contracts',
    termId: 'offer-letter',
  ),
  QuizQuestion(
    id: 'q3',
    question: 'What is a probation period?',
    options: <String>[
      'The time between resignation and final settlement',
      'A trial period at the start of a job when performance is reviewed',
      'The notice period after confirmation',
      'A mandatory unpaid internship',
    ],
    correctIndex: 1,
    explanation:
        'Probation is an initial trial period, commonly three to six months, during which a new employee is assessed. Notice periods and benefits may differ during probation.',
    category: 'Employment Contracts',
    termId: 'probation-period',
  ),
  QuizQuestion(
    id: 'q4',
    question: 'Under the Factories Act, 1948, what is the general weekly limit on working hours for an adult worker?',
    options: <String>['40 hours', '48 hours', '60 hours', '72 hours'],
    correctIndex: 1,
    explanation:
        'Adult factory workers generally cannot be required to work more than 48 hours in a week or 9 hours in a day, with rules on rest intervals and weekly holidays.',
    category: 'Employee Rights',
    termId: 'working-hours',
  ),
  QuizQuestion(
    id: 'q5',
    question: 'A factory worker works 5 overtime hours at an ordinary wage of Rs 100 per hour. What is the general overtime pay?',
    options: <String>['Rs 500', 'Rs 750', 'Rs 1,000', 'Rs 1,500'],
    correctIndex: 2,
    explanation:
        'Factory overtime is generally paid at twice the ordinary wage rate: 5 hours x Rs 200 = Rs 1,000.',
    category: 'Employee Rights',
    termId: 'overtime',
  ),
  QuizQuestion(
    id: 'q6',
    question: 'Which leave entitlement applies to a woman employee in a covered establishment for her first two children?',
    options: <String>['12 weeks of paid maternity leave', '26 weeks of paid maternity leave', '6 months of unpaid leave only', 'No statutory leave'],
    correctIndex: 1,
    explanation:
        'The Maternity Benefit Act provides 26 weeks of paid maternity leave for the first two children and 12 weeks in specified later cases.',
    category: 'Employee Rights',
    termId: 'maternity-leave',
  ),
  QuizQuestion(
    id: 'q7',
    question: 'How many days of annual leave with wages does a factory worker generally earn for every 20 days worked?',
    options: <String>['Half a day', 'One day', 'Two days', 'Three days'],
    correctIndex: 1,
    explanation:
        'The Factories Act provides one day of leave with wages for every 20 days worked for adult workers.',
    category: 'Employee Rights',
    termId: 'earned-leave',
  ),
  QuizQuestion(
    id: 'q8',
    question: 'What is the main role of an Internal Committee under the POSH Act, 2013?',
    options: <String>[
      'To fix employee salaries',
      'To inquire into complaints of sexual harassment at the workplace',
      'To approve annual leave requests',
      'To conduct background verification of new hires',
    ],
    correctIndex: 1,
    explanation:
        'Covered employers with 10 or more workers must constitute an Internal Committee to receive and inquire into sexual harassment complaints and recommend action.',
    category: 'Employee Rights',
    termId: 'posh',
  ),
  QuizQuestion(
    id: 'q9',
    question: 'An employer wants to retain your original degree certificate until you complete two years of service. What does Indian law say?',
    options: <String>[
      'Employers may keep original certificates as security',
      'Employers should not retain original identity or education documents; bonded labour is prohibited',
      'It is allowed if the employee signs a bond',
      'It is allowed only for freshers',
    ],
    correctIndex: 1,
    explanation:
        'Retaining original documents to prevent an employee from leaving can amount to bonded labour, which is prohibited. Provide attested copies and keep your originals.',
    category: 'Employee Rights',
    termId: 'bonded-labour-prohibition',
  ),
  QuizQuestion(
    id: 'q10',
    question: 'Which of these is generally true about a post-employment non-compete clause in India?',
    options: <String>[
      'It is always fully enforceable for any duration',
      'Courts generally view post-exit non-compete restraints strictly under Section 27 of the Indian Contract Act',
      'It is automatically void in every situation, including during employment',
      'It applies only to factory workers',
    ],
    correctIndex: 1,
    explanation:
        'Post-employment non-compete restraints are generally difficult to enforce in India, though restrictions during employment are more readily enforceable. The clause can still create practical disputes.',
    category: 'Employment Contracts',
    termId: 'non-compete-clause',
  ),
  QuizQuestion(
    id: 'q11',
    question: 'What is the general PF contribution rate for employee and employer under EPF?',
    options: <String>['5% each', '8% each', '12% each', '20% each'],
    correctIndex: 2,
    explanation:
        'Under EPF, the employee and employer normally contribute 12% of basic pay plus dearness allowance each, with part of the employer share going to the pension scheme.',
    category: 'Salary & Benefits',
    termId: 'provident-fund',
  ),
  QuizQuestion(
    id: 'q12',
    question: 'How is gratuity generally calculated for a covered employee?',
    options: <String>[
      'One month salary for every year of service',
      '15 days of basic plus DA for each completed year of service',
      '12% of basic salary each month',
      'A flat Rs 50,000 on resignation',
    ],
    correctIndex: 1,
    explanation:
        'Gratuity is generally 15 days of basic plus DA for each completed year of service, typically using the formula 15/26 x last drawn salary x years of service, subject to the statutory ceiling.',
    category: 'Salary & Benefits',
    termId: 'gratuity',
  ),
  QuizQuestion(
    id: 'q13',
    question: 'Your payslip shows PF deducted but the EPF passbook shows no deposit for four months. What is the best first step?',
    options: <String>[
      'Ignore it because the payslip is enough',
      'Ask HR and payroll in writing for the deposit details, keep payslips, and escalate to the EPFO if unresolved',
      'Ask for the PF amount in cash',
      'Stop attending work',
    ],
    correctIndex: 1,
    explanation:
        'The employer must deposit both PF shares with the EPFO. A written query with payslip proof creates a record; if deposits still do not appear, you can complain to the Regional PF Commissioner.',
    category: 'Salary & Benefits',
    termId: 'provident-fund',
  ),
  QuizQuestion(
    id: 'q14',
    question: 'What is HRA?',
    options: <String>[
      'A tax on rental income',
      'A salary allowance to help with rent, which may also qualify for tax exemption within limits',
      'A mandatory employer contribution to pension',
      'A deduction for travel to work',
    ],
    correctIndex: 1,
    explanation:
        'House Rent Allowance is a salary component paid to meet rental costs. Its tax exemption is calculated separately under income-tax rules, subject to conditions.',
    category: 'Salary & Benefits',
    termId: 'hra',
  ),
  QuizQuestion(
    id: 'q15',
    question: 'What is a Full and Final (F&F) settlement?',
    options: <String>[
      'The first salary paid after joining',
      'The closing calculation and payment of all dues when employment ends',
      'The annual performance appraisal',
      'The amount deducted as TDS each month',
    ],
    correctIndex: 1,
    explanation:
        'F&F settlement closes all financial accounts on exit, including final salary, leave encashment, gratuity, pending reimbursements and lawful recoveries.',
    category: 'Termination & Exit',
    termId: 'full-and-final-settlement',
  ),
  QuizQuestion(
    id: 'q16',
    question: 'What is the key difference between resignation and retrenchment?',
    options: <String>[
      'Resignation is by the employee; retrenchment is termination by the employer for surplus staff with statutory conditions',
      'They are the same thing',
      'Resignation requires government approval',
      'Retrenchment is always a temporary layoff',
    ],
    correctIndex: 0,
    explanation:
        'Resignation is voluntary exit by the employee. Retrenchment is termination of a covered workman for surplus or cost reasons, with notice, compensation and other conditions under industrial law.',
    category: 'Termination & Exit',
    termId: 'retrenchment',
  ),
  QuizQuestion(
    id: 'q17',
    question: 'Your employer places you on garden leave during your notice period. What does this mean?',
    options: <String>[
      'You are dismissed without pay',
      'You stay employed and paid but are told not to attend work or contact clients',
      'You must work from home every day',
      'You have resigned without notice',
    ],
    correctIndex: 1,
    explanation:
        'Garden leave keeps you employed and paid during notice while restricting you from attending work or contacting clients. Your confidentiality and other duties continue.',
    category: 'Termination & Exit',
    termId: 'garden-leave',
  ),
  QuizQuestion(
    id: 'q18',
    question: 'A manager asks you to sign a Performance Improvement Plan with no targets or review dates. What should you do?',
    options: <String>[
      'Sign it and ignore it',
      'Ask for specific, measurable goals, support, review dates and how success will be assessed, confirmed in writing',
      'Refuse to attend any meeting',
      'Resign immediately',
    ],
    correctIndex: 1,
    explanation:
        'A fair PIP should set out the performance gaps, measurable goals, support, review dates and consequences. Clear written goals help you improve and protect you from arbitrary action.',
    category: 'Workplace Policies',
    termId: 'performance-improvement-plan',
  ),
  QuizQuestion(
    id: 'q19',
    question: 'What is the usual first formal step when an employer alleges serious misconduct by an employee?',
    options: <String>['Immediate termination without any communication', 'A show cause notice or written allegation asking for the employee\'s explanation', 'A salary increment', 'An exit interview'],
    correctIndex: 1,
    explanation:
        'A show cause notice sets out the alleged misconduct and asks the employee to explain. It gives the employee a chance to respond and is usually followed by an inquiry if needed.',
    category: 'Workplace Policies',
    termId: 'show-cause-notice',
  ),
  QuizQuestion(
    id: 'q20',
    question: 'You are leaving for a competitor. Which action is consistent with your confidentiality and non-solicitation duties?',
    options: <String>[
      'Email the customer list and pricing sheet to your personal account',
      'Take only the customer contacts you personally created',
      'Leave confidential files behind and do not solicit former clients or colleagues during the restricted period',
      'Share pricing with your new team so they can match it',
    ],
    correctIndex: 2,
    explanation:
        'Customer lists and pricing are confidential information, and confidentiality duties usually continue after exit. Non-solicitation clauses may further restrict approaching former clients or colleagues for a period.',
    category: 'Workplace Policies',
    termId: 'confidentiality-clause',
  ),
];
