import 'package:workterms/data/models/glossary_term.dart';

/// Employee rights and protections with an Indian workplace context.
const List<GlossaryTerm> kRightsTerms = <GlossaryTerm>[
  GlossaryTerm(
    id: 'minimum-wages',
    term: 'Minimum Wages',
    categoryId: 'rights',
    simpleExplanation: 'The lowest wage an employer is legally allowed to pay for certain work.',
    definition:
        'Minimum wages are statutory wage floors fixed by the appropriate government for scheduled employments under the Minimum Wages Act, 1948, and related labour codes. They vary by state, scheduled employment and category of worker and include components such as basic wage and cost-of-living allowance. Employers must pay at least the notified rate.',
    example:
        'A shop assistant in a state where the notified minimum wage for that category is Rs 12,000 per month must be paid not less than that amount before authorised deductions.',
    importance:
        'It is the legal floor for your pay. If your wage is below the notified minimum, you can raise it with your employer or the labour authority.',
    keyPoints: <String>[
      'Minimum wage rates differ by state, job and skill category.',
      'Authorised deductions cannot bring pay below the legal floor in prohibited cases.',
      'Keep your wage slips as evidence of what you were paid.',
    ],
    relatedTerms: <String>['gross-salary', 'equal-remuneration', 'working-hours'],
    tags: <String>['minimum wage', 'wages', 'law'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'equal-remuneration',
    term: 'Equal Remuneration',
    categoryId: 'rights',
    simpleExplanation: 'Paying men and women equally for the same or similar work.',
    definition:
        'The principle that employees performing work of the same or a similar nature should receive equal remuneration regardless of gender. The Equal Remuneration Act, 1976 prohibited discrimination in recruitment and pay on the ground of sex, and the Code on Wages, 2019 continues the equal-remuneration principle.',
    example:
        'Two junior analysts doing the same job with similar experience should not be paid different base salaries simply because one is a woman and the other is a man.',
    importance:
        'Pay gaps often hide in basic salary, bonuses and allowances. You can ask how pay bands are set and raise concerns with HR or a labour authority.',
    keyPoints: <String>[
      'Equal pay applies to same or similar work, not every job in a company.',
      'Differences based on skill, experience and responsibility may be lawful.',
      'Pay transparency conversations can help identify unfair gaps.',
    ],
    relatedTerms: <String>['minimum-wages', 'anti-discrimination', 'gross-salary'],
    tags: <String>['equal pay', 'gender', 'discrimination'],
  ),
  GlossaryTerm(
    id: 'working-hours',
    term: 'Working Hours',
    categoryId: 'rights',
    simpleExplanation: 'The daily and weekly limits on how long you can be required to work.',
    definition:
        'Working hours are the time an employee is required to be at work, fixed by the contract and by labour law. Under the Factories Act, 1948, adult factory workers generally cannot be required to work more than 48 hours in a week or 9 hours in a day, with rules on rest intervals. Other establishments are governed by state Shops and Establishments laws and the labour codes.',
    example:
        'A factory worker subject to the Factories Act works 8 hours a day for six days, totalling 48 hours a week, with a weekly day off.',
    importance:
        'Long hours affect health, safety and family time. Know your normal hours and whether your establishment has a different legal limit.',
    keyPoints: <String>[
      'The standard factory week is generally 48 hours.',
      'Spread-over and rest-interval rules also apply.',
      'State Shops and Establishments laws cover many offices and shops.',
    ],
    relatedTerms: <String>['overtime', 'rest-break', 'weekly-off'],
    tags: <String>['hours', 'working time', 'law'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'overtime',
    term: 'Overtime',
    categoryId: 'rights',
    simpleExplanation: 'Work beyond your normal working hours, usually paid at a higher rate.',
    definition:
        'Overtime is work performed beyond the standard daily or weekly hours. Under the Factories Act, workers who work more than 9 hours in a day or 48 hours in a week are generally entitled to wages at twice the ordinary rate. Other employees may have overtime governed by their contract, state law or company policy.',
    example:
        'A factory worker whose ordinary wage is Rs 100 per hour works 5 extra hours in a week. The overtime wages are generally 5 x Rs 200 = Rs 1,000.',
    importance:
        'Overtime must be recorded and paid as required. Keep your own log if you are asked to work beyond normal hours regularly.',
    keyPoints: <String>[
      'Factory overtime is generally paid at double the ordinary rate.',
      'Overtime limits exist to protect health and safety.',
      'Managers and some supervisory roles may be treated differently, but this depends on the law and role.',
    ],
    relatedTerms: <String>['working-hours', 'rest-break', 'compensatory-off'],
    tags: <String>['overtime', 'extra hours', 'wages'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'weekly-off',
    term: 'Weekly Off',
    categoryId: 'rights',
    simpleExplanation: 'A paid day of rest in every week.',
    definition:
        'A weekly day of rest is a statutory right for many employees. Factory workers are generally entitled to a holiday for the whole day after six days of work, and Shops and Establishments laws provide similar weekly rest for covered establishments. The day may be fixed by the employer or by mutual arrangement.',
    example:
        'A factory employee works Monday to Saturday and receives Sunday as a paid weekly holiday.',
    importance:
        'Rest is a legal protection, not a favour. Repeatedly being asked to work on your weekly off without proper compensation should be raised.',
    keyPoints: <String>[
      'The weekly off is usually a paid holiday.',
      'The employer can fix the day of rest in many establishments.',
      'Work on a weekly off can attract extra wages or a compensatory off.',
    ],
    relatedTerms: <String>['working-hours', 'overtime', 'public-holiday'],
    tags: <String>['weekly off', 'rest', 'holiday'],
  ),
  GlossaryTerm(
    id: 'rest-break',
    term: 'Rest Break',
    categoryId: 'rights',
    simpleExplanation: 'A short interval during the working day to eat, drink and recover.',
    definition:
        'A rest interval is a break in the working day that is not counted as working time. Under the Factories Act, a worker who works for five and a half hours or more must usually get an interval of at least half an hour before completing five and a half hours of work. Similar rules exist in Shops and Establishments laws.',
    example:
        'A factory worker works from 9:00 am to 5:30 pm with a 30-minute lunch break from 1:00 pm to 1:30 pm that is excluded from working hours.',
    importance:
        'Breaks protect your health and concentration. If your workplace denies even short breaks, it may be breaching safety and hours rules.',
    keyPoints: <String>[
      'Rest intervals are usually unpaid and not counted as work time.',
      'The interval must normally be given before five and a half hours of work.',
      'Spreading work without a break can breach law and safety rules.',
    ],
    relatedTerms: <String>['working-hours', 'overtime', 'safe-working-conditions'],
    tags: <String>['break', 'rest', 'interval'],
  ),
  GlossaryTerm(
    id: 'earned-leave',
    term: 'Earned Leave (Annual Leave)',
    categoryId: 'rights',
    simpleExplanation: 'Paid leave you build up through the year for holidays or personal time.',
    definition:
        'Earned leave, also called annual leave or privilege leave, is paid time off that accrues based on days worked. The Factories Act provides for one day of leave with wages for every 20 days worked for adult workers, while Shops and Establishments laws and company policies set similar entitlements for other employees.',
    example:
        'A factory worker who works 240 days in a year may become eligible for around 12 days of earned leave with wages.',
    importance:
        'Paid leave is part of your total rewards. Track accrual, carry-forward limits and whether unused leave is encashed on exit.',
    keyPoints: <String>[
      'Accrual often depends on days actually worked.',
      'Company policy may be more generous than the legal minimum.',
      'Check carry-forward, encashment and approval rules.',
    ],
    relatedTerms: <String>['sick-leave', 'leave-encashment', 'leave-policy'],
    tags: <String>['annual leave', 'earned leave', 'paid leave'],
  ),
  GlossaryTerm(
    id: 'sick-leave',
    term: 'Sick Leave',
    categoryId: 'rights',
    simpleExplanation: 'Paid or unpaid time off when you are ill.',
    definition:
        'Sick leave allows an employee to remain absent from work because of illness or injury. Entitlement and pay depend on the contract, company policy and the applicable state Shops and Establishments law. Employers commonly require a medical certificate for absences beyond a specified number of days.',
    example:
        'An employee takes two days of sick leave for fever. For a three-day absence, HR asks for a doctors certificate under the company policy.',
    importance:
        'Know how much sick leave you have and when a certificate is needed so you do not lose pay unnecessarily.',
    keyPoints: <String>[
      'Sick leave rules vary by employer and state.',
      'A medical certificate may be required after a set number of days.',
      'Inform your manager as early as possible.',
    ],
    relatedTerms: <String>['earned-leave', 'maternity-leave', 'leave-policy'],
    tags: <String>['sick leave', 'illness', 'medical'],
  ),
  GlossaryTerm(
    id: 'maternity-leave',
    term: 'Maternity Leave',
    categoryId: 'rights',
    simpleExplanation: 'Paid leave for a woman around the birth or adoption of a child.',
    definition:
        'Under the Maternity Benefit Act, 1961, as amended in 2017, a woman employee in a covered establishment is entitled to 26 weeks of paid maternity leave for the first two children and 12 weeks for subsequent children, among other benefits. There are separate provisions for adoption, commissioning mothers, miscarriage and medical termination of pregnancy, and establishments with 50 or more employees must provide a creche facility.',
    example:
        'A woman who has worked for a covered establishment for the required period and is expecting her first child can take 26 weeks of paid maternity leave, with the option to work from home afterwards if her role allows.',
    importance:
        'Maternity leave protects income and health. Ask HR about eligibility, leave start date, pay and return-to-work options before your due date.',
    keyPoints: <String>[
      '26 weeks for the first two children in covered establishments.',
      '12 weeks for the third child and for adoption in specified cases.',
      'Creche facility is required in establishments with 50 or more employees.',
    ],
    relatedTerms: <String>['paternity-leave', 'sick-leave', 'equal-remuneration'],
    tags: <String>['maternity', 'parental leave', 'women'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'paternity-leave',
    term: 'Paternity Leave',
    categoryId: 'rights',
    simpleExplanation: 'Leave for a father around the birth or adoption of a child.',
    definition:
        'Paternity leave is time off for a male employee following the birth or adoption of a child. In India, there is no single central law that sets a uniform paternity leave entitlement for all private-sector employees; it depends on company policy, contract or specific rules. Government employees have separate entitlements under service rules.',
    example:
        'A private company offers five days of paid paternity leave to new fathers, as stated in its leave policy.',
    importance:
        'Check your company policy before the baby arrives. Ask whether the leave is paid, how it can be taken and whether adoption is covered.',
    keyPoints: <String>[
      'No uniform central statutory paternity leave for all private employees.',
      'Company policy or contract is the main source of entitlement.',
      'Ask about flexibility, pay and leave timing.',
    ],
    relatedTerms: <String>['maternity-leave', 'leave-policy', 'earned-leave'],
    tags: <String>['paternity', 'parental leave', 'policy'],
  ),
  GlossaryTerm(
    id: 'public-holiday',
    term: 'Public Holiday (National & Festival Holiday)',
    categoryId: 'rights',
    simpleExplanation: 'A declared holiday on a national, religious or festival occasion.',
    definition:
        'A public holiday is a day declared as a holiday by the central or state government or notified by the employer under its holiday list. Employees covered by the Factories Act and state Shops and Establishments laws are generally entitled to a specified number of paid holidays and national holidays each year.',
    example:
        'An office publishes a holiday list with Republic Day, Independence Day, Gandhi Jayanti and festival holidays, and employees receive paid leave on those dates.',
    importance:
        'Check the holiday list at the start of the year and whether you must work on a holiday, in which case extra pay or a compensatory off may apply.',
    keyPoints: <String>[
      'National holidays are commonly paid holidays.',
      'Festival holidays are usually chosen from a notified list.',
      'Work on a declared holiday may attract extra wages or comp off.',
    ],
    relatedTerms: <String>['weekly-off', 'earned-leave', 'leave-policy'],
    tags: <String>['public holiday', 'festival', 'national holiday'],
  ),
  GlossaryTerm(
    id: 'safe-working-conditions',
    term: 'Safe Working Conditions',
    categoryId: 'rights',
    simpleExplanation: 'Your right to work in a place that does not put your health at risk.',
    definition:
        'Employers have a duty to provide a safe and healthy workplace, including safe equipment, proper ventilation, fire safety, drinking water, sanitation and training on hazards. The Factories Act, 1948, the Occupational Safety, Health and Working Conditions Code, 2020 and state laws set duties on employers to prevent accidents and occupational disease.',
    example:
        'A warehouse must provide safety gear, mark walkways, maintain fire extinguishers and train workers before asking them to operate forklifts.',
    importance:
        'You can refuse unsafe work and report hazards. Safety failures can cause injury or death, so record and report them promptly.',
    keyPoints: <String>[
      'Employers must provide safety equipment and training.',
      'Workers should report hazards and accidents without fear of retaliation.',
      'Factories and construction sites have additional safety duties.',
    ],
    relatedTerms: <String>['health-and-safety-policy', 'working-hours', 'grievance-redressal'],
    tags: <String>['safety', 'health', 'workplace'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'posh',
    term: 'POSH (Prevention of Sexual Harassment)',
    categoryId: 'rights',
    simpleExplanation: 'The law and internal process that protect employees from sexual harassment at work.',
    definition:
        'The Sexual Harassment of Women at Workplace (Prevention, Prohibition and Redressal) Act, 2013 requires employers with ten or more workers to constitute an Internal Committee, adopt a policy, conduct awareness programmes and report complaints. It defines sexual harassment, provides a time-bound inquiry and protects complainants from retaliation.',
    example:
        'An employee who faces unwelcome physical contact or sexually coloured remarks can file a written complaint with the Internal Committee within the limitation period, and the committee must inquire into it.',
    importance:
        'Every employee deserves a safe, dignified workplace. Know your Internal Committee members and the complaint process before you need them.',
    keyPoints: <String>[
      'Employers with 10 or more workers must have an Internal Committee.',
      'A complaint should ordinarily be made within three months of the incident.',
      'Retaliation against a complainant is prohibited.',
    ],
    relatedTerms: <String>['anti-harassment-policy', 'anti-discrimination', 'grievance-redressal'],
    tags: <String>['posh', 'harassment', 'safety', 'women'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'anti-discrimination',
    term: 'Anti-Discrimination at Work',
    categoryId: 'rights',
    simpleExplanation: 'Protection from unfair treatment based on personal characteristics.',
    definition:
        'The principle that employees should not be discriminated against in recruitment, pay, promotion or working conditions on grounds such as sex, caste, religion, disability, age or other protected characteristics. Indian law includes specific protections in the Constitution, equal remuneration law, disability rights law and workplace harassment law, though there is no single comprehensive anti-discrimination statute for all private employment.',
    example:
        'A qualified candidate is rejected solely because of a disability that does not affect the essential functions of the job, despite reasonable accommodation being possible.',
    importance:
        'Fair treatment is fundamental to dignity at work. Document incidents and use the grievance process or legal forums where available.',
    keyPoints: <String>[
      'Different laws protect different characteristics and sectors.',
      'Reasonable accommodation may be required for employees with disabilities.',
      'Unfair treatment may also be a policy breach even where a specific law does not apply.',
    ],
    relatedTerms: <String>['equal-remuneration', 'posh', 'grievance-redressal'],
    tags: <String>['discrimination', 'equality', 'dignity'],
  ),
  GlossaryTerm(
    id: 'freedom-of-association',
    term: 'Freedom of Association',
    categoryId: 'rights',
    simpleExplanation: 'Your right to form or join a trade union and act collectively.',
    definition:
        'Freedom of association is the right of workers to form and join organisations of their choice to protect their interests. It is recognised under the Constitution of India and the Trade Unions Act, 1926, which allows registered trade unions and gives them certain protections. Employers must not victimise employees for lawful union activity.',
    example:
        'Workers at a factory form a trade union, register it and nominate representatives to discuss safety and wage issues with management.',
    importance:
        'Collective voice can strengthen bargaining power. Retaliation for lawful union membership is not acceptable.',
    keyPoints: <String>[
      'Trade unions can be registered under the Trade Unions Act, 1926.',
      'Employees have the right to communicate grievances collectively.',
      'Interference with lawful union activity can lead to disputes and legal action.',
    ],
    relatedTerms: <String>['collective-bargaining', 'grievance-redressal', 'working-hours'],
    tags: <String>['union', 'association', 'collective'],
  ),
  GlossaryTerm(
    id: 'collective-bargaining',
    term: 'Collective Bargaining',
    categoryId: 'rights',
    simpleExplanation: 'Negotiation between workers representatives and the employer over pay and conditions.',
    definition:
        'Collective bargaining is the process in which a trade union or workers representatives negotiate with the employer on wages, hours, benefits, safety and other terms of employment, usually resulting in a settlement or collective agreement that applies to the covered workers.',
    example:
        'A union and a factory management negotiate a 10% wage revision and improved canteen facilities, recorded in a settlement signed by both sides.',
    importance:
        'It can improve conditions for a whole group of workers. Understand who represents you and what a settlement covers.',
    keyPoints: <String>[
      'Collective agreements can set binding terms for covered employees.',
      'Good-faith negotiation and accurate information matter.',
      'Settlements are usually written and signed by both parties.',
    ],
    relatedTerms: <String>['freedom-of-association', 'grievance-redressal', 'minimum-wages'],
    tags: <String>['bargaining', 'union', 'settlement'],
  ),
  GlossaryTerm(
    id: 'grievance-redressal',
    term: 'Grievance Redressal',
    categoryId: 'rights',
    simpleExplanation: 'The formal way to raise a complaint about work and get it resolved.',
    definition:
        'A grievance redressal mechanism is a structured process, usually set out in company policy or law, for employees to raise complaints about pay, treatment, safety, harassment or policy breaches and receive a response. Industrial disputes law and the new labour codes also provide conciliation and adjudication mechanisms for collective and individual disputes.',
    example:
        'An employee whose salary was short by Rs 2,000 raises a written grievance with HR, gets a ticket number and receives a correction in the next payroll.',
    importance:
        'A written grievance creates a record and starts a clock. Use the process instead of letting a problem quietly continue.',
    keyPoints: <String>[
      'Put the grievance in writing and keep a copy.',
      'Note the timelines in the policy for response and appeal.',
      'Escalate to labour authorities if internal options fail.',
    ],
    relatedTerms: <String>['posh', 'disciplinary-action', 'whistleblower-policy'],
    tags: <String>['grievance', 'complaint', 'resolution'],
  ),
  GlossaryTerm(
    id: 'child-labour-prohibition',
    term: 'Prohibition of Child Labour',
    categoryId: 'rights',
    simpleExplanation: 'The ban on employing children below the legal age in most work.',
    definition:
        'Indian law prohibits the employment of children below 14 years in all occupations and processes, except where they help in family enterprises or attend technical training in a manner permitted by law. Adolescents aged 14 to 18 are protected from hazardous work under the Child Labour (Prohibition and Regulation) Act, 1986, as amended, and the Code on Social Security, 2020.',
    example:
        'A 12-year-old cannot be employed in a garage, hotel or factory. A 16-year-old cannot be employed in hazardous work such as handling chemicals.',
    importance:
        'Child labour denies children education and harms their health. Anyone who sees it can report it to the labour department or police.',
    keyPoints: <String>[
      'Employment of children under 14 is generally prohibited.',
      'Adolescents aged 14 to 18 cannot do hazardous work.',
      'Family help and permitted training are narrow exceptions.',
    ],
    relatedTerms: <String>['bonded-labour-prohibition', 'minimum-wages', 'safe-working-conditions'],
    tags: <String>['child labour', 'children', 'prohibition'],
  ),
  GlossaryTerm(
    id: 'bonded-labour-prohibition',
    term: 'Prohibition of Bonded Labour',
    categoryId: 'rights',
    simpleExplanation: 'The ban on forcing workers to stay in a job to repay a debt or advance.',
    definition:
        'The Bonded Labour System (Abolition) Act, 1976 prohibits bonded labour and extinguishes bonded debts. Forcing a person to work against their will to repay an advance, keeping identity documents or restricting freedom of movement can amount to bonded labour or forced labour, which is a serious offence.',
    example:
        'A brick-kiln owner keeps a workers identity papers and says the worker cannot leave until a cash advance is repaid with no clear account. This can amount to bonded labour.',
    importance:
        'You are free to leave an exploitative job and recover unpaid wages. Never surrender original identity documents to an employer.',
    keyPoints: <String>[
      'Employers should not retain original identity or education documents.',
      'Debt bondage and forced labour are offences.',
      'Workers can complain to the district administration and police.',
    ],
    relatedTerms: <String>['child-labour-prohibition', 'minimum-wages', 'service-bond'],
    tags: <String>['bonded labour', 'forced labour', 'freedom'],
  ),
  GlossaryTerm(
    id: 'right-to-written-terms',
    term: 'Right to Written Terms of Employment',
    categoryId: 'rights',
    simpleExplanation: 'Your right to know your key employment terms in writing.',
    definition:
        'Employees are entitled to clear written particulars of their employment, including role, wages, working hours, leave, notice and payment dates. The Code on Wages, 2019 requires employers to issue appointment letters and provide information on wages, while state Shops and Establishments laws and the Industrial Employment (Standing Orders) Act, 1946 require written terms and certified standing orders in covered establishments.',
    example:
        'A new joiner receives an appointment letter stating salary, working hours, weekly off and notice period before starting work.',
    importance:
        'Written terms are evidence of what was agreed. If you receive only a verbal offer, ask for the key terms in writing before joining.',
    keyPoints: <String>[
      'Appointment letters and wage information should be in writing.',
      'Standing orders must be certified and displayed in covered industrial establishments.',
      'Keep signed copies of all employment documents.',
    ],
    relatedTerms: <String>['appointment-letter', 'employment-contract', 'salary-slip'],
    tags: <String>['written terms', 'appointment', 'transparency'],
  ),
  GlossaryTerm(
    id: 'leave-encashment',
    term: 'Leave Encashment',
    categoryId: 'rights',
    simpleExplanation: 'Getting paid for unused earned leave instead of taking time off.',
    definition:
        'Leave encashment is the payment an employee receives for accumulated leave that is not taken, either during service under a company scheme or at exit. Whether unused leave is encashed, carried forward or lapsed depends on the employer policy and applicable law. Encashment on retirement is treated separately for tax purposes.',
    example:
        'On resignation, Megha has 18 days of unused earned leave. Her employer encashes 10 days under its policy and the remaining balance lapses.',
    importance:
        'Unused leave can be worth money, but policies differ. Check the carry-forward, maximum accumulation and encashment rules.',
    keyPoints: <String>[
      'Encashment at exit depends on the leave policy.',
      'Some employers cap how many days can be carried forward or encashed.',
      'Ask HR for a leave balance statement before your last working day.',
    ],
    relatedTerms: <String>['earned-leave', 'full-and-final-settlement', 'leave-policy'],
    tags: <String>['leave encashment', 'unused leave', 'exit'],
  ),
  GlossaryTerm(
    id: 'compensatory-off',
    term: 'Compensatory Off (Comp Off)',
    categoryId: 'rights',
    simpleExplanation: 'A paid day off you earn by working on a holiday or weekly off.',
    definition:
        'Compensatory off is leave granted in place of extra pay when an employee works on a declared holiday, weekly off or beyond normal hours, where the employer policy or applicable law provides for it. It usually has an expiry period and requires approval and proof of having worked on the holiday.',
    example:
        'An employee works on a Sunday for a product launch and, under company policy, earns one comp off to use within 60 days.',
    importance:
        'If you work on your day off, confirm in writing whether you will receive comp off or extra wages before doing it.',
    keyPoints: <String>[
      'Comp off is policy or law dependent; it is not automatic in every role.',
      'Most policies set an expiry date for using comp off.',
      'Approval before or immediately after the extra work avoids disputes.',
    ],
    relatedTerms: <String>['overtime', 'weekly-off', 'public-holiday'],
    tags: <String>['comp off', 'time off', 'holiday work'],
  ),
  GlossaryTerm(
    id: 'employee-privacy',
    term: 'Employee Privacy',
    categoryId: 'rights',
    simpleExplanation: 'Your reasonable expectation of privacy in personal data and communications at work.',
    definition:
        'Employee privacy concerns the collection, use and disclosure of personal information such as health records, biometrics, family details and communications. Indian law recognises privacy as a fundamental right, and the Digital Personal Data Protection Act, 2023 imposes duties on organisations handling digital personal data. Workplace monitoring must be lawful, necessary and proportionate, and company devices and systems are usually covered by an IT policy.',
    example:
        'An employer collects biometric attendance data for payroll but should limit access, retain it securely and not share it with outsiders without a lawful basis.',
    importance:
        'Know what personal data your employer collects and why. Avoid mixing personal accounts with company devices where the IT policy allows monitoring.',
    keyPoints: <String>[
      'Company systems may be monitored under a clear IT policy.',
      'Health and biometric data need strong confidentiality safeguards.',
      'Ask how your data is stored, used and deleted.',
    ],
    relatedTerms: <String>['data-privacy-policy', 'it-acceptable-use-policy', 'posh'],
    tags: <String>['privacy', 'data', 'monitoring'],
  ),
  GlossaryTerm(
    id: 'creche-facility',
    term: 'Creche Facility',
    categoryId: 'rights',
    simpleExplanation: 'A workplace childcare space required for eligible establishments so parents can work with peace of mind.',
    definition:
        'Creche facility means a safe on-site or near-site childcare centre that establishments with a minimum number of employees must provide under the Maternity Benefit Act and related rules. Employers may provide it directly or through a third party and should allow mothers reasonable breaks to visit the creche during the day.',
    example:
        'An IT company with more than 50 employees runs a creche in its campus and gives nursing mothers two short breaks to visit their child.',
    importance:
        'Working parents should ask HR about creche availability, timings, fees, age limits and visiting breaks before joining.',
    keyPoints: <String>[
      'Eligible establishments must provide a creche facility.',
      'Mothers are entitled to visits to the creche during work hours.',
      'Ask about capacity, charges and age eligibility.',
    ],
    relatedTerms: <String>['maternity-leave', 'safe-working-conditions', 'working-hours'],
    tags: <String>['creche', 'childcare', 'maternity benefit'],
  ),
  GlossaryTerm(
    id: 'menstrual-leave',
    term: 'Menstrual Leave',
    categoryId: 'rights',
    simpleExplanation: 'Optional leave some employers give for menstrual discomfort, though not a universal statutory right.',
    definition:
        'Menstrual leave is a leave policy offered by some organisations allowing employees to take paid or unpaid time off for menstrual pain or related health needs. It may be part of the company leave policy or a separate entitlement. In India it is generally a company benefit rather than a uniform central statutory requirement.',
    example:
        'An employee at a company with a menstrual leave policy takes one paid day off each month using the separate leave category in the HR portal.',
    importance:
        'Read your company leave policy to know whether this leave exists, how many days are allowed and whether medical proof is needed.',
    keyPoints: <String>[
      'Policy varies widely by company.',
      'It is separate from sick leave only where the employer provides it.',
      'Check whether it is paid or unpaid and any documentation rules.',
    ],
    relatedTerms: <String>['sick-leave', 'earned-leave', 'leave-policy'],
    tags: <String>['menstrual leave', 'leave', 'wellbeing'],
  ),
];
