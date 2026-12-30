import 'package:workterms/data/models/glossary_term.dart';

/// Salary, statutory benefits and pay-slip vocabulary.
const List<GlossaryTerm> kSalaryTerms = <GlossaryTerm>[
  GlossaryTerm(
    id: 'ctc',
    term: 'CTC (Cost to Company)',
    categoryId: 'salary',
    simpleExplanation: 'The total yearly amount a company spends on employing you.',
    definition:
        'Cost to Company is the total annual cost an employer incurs for an employee. It usually includes basic salary, allowances, employer contributions to PF and ESI, gratuity provision, insurance and variable pay. It is not the same as your monthly take-home salary.',
    example:
        'A Rs 12,00,000 CTC may include Rs 6,00,000 basic, Rs 3,00,000 allowances, Rs 1,44,000 employer PF, Rs 60,000 gratuity provision and Rs 1,00,000 variable bonus. Your monthly in-hand pay is lower than Rs 1,00,000.',
    importance:
        'Comparing CTC alone can mislead you. Always ask for the full salary break-up, fixed pay and variable components.',
    keyPoints: <String>[
      'CTC includes employer costs, not just your salary.',
      'Variable pay is usually paid only if conditions are met.',
      'Ask for a monthly in-hand estimate before accepting.',
    ],
    relatedTerms: <String>['gross-salary', 'net-salary', 'salary-structure'],
    tags: <String>['ctc', 'package', 'salary'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'basic-salary',
    term: 'Basic Salary',
    categoryId: 'salary',
    simpleExplanation: 'The core fixed part of your salary before allowances and deductions.',
    definition:
        'Basic salary is the fixed base component of an employees pay, excluding allowances, bonuses and benefits. It is usually a significant part of gross salary and is used to calculate PF, gratuity, leave encashment and some overtime or bonus payments.',
    example:
        'If your monthly gross salary is Rs 60,000 and basic is 50%, your basic salary is Rs 30,000 before PF deductions and allowances.',
    importance:
        'A very low basic can reduce retirement and gratuity benefits. Check how basic is set in your salary structure.',
    keyPoints: <String>[
      'PF and gratuity are commonly calculated on basic plus dearness allowance.',
      'A higher basic can mean higher PF contributions and lower immediate cash.',
      'The percentage of basic should be clear in your offer break-up.',
    ],
    relatedTerms: <String>['gross-salary', 'provident-fund', 'gratuity'],
    tags: <String>['basic', 'salary', 'fixed pay'],
  ),
  GlossaryTerm(
    id: 'gross-salary',
    term: 'Gross Salary',
    categoryId: 'salary',
    simpleExplanation: 'Your total salary before deductions like PF and tax.',
    definition:
        'Gross salary is the total of fixed salary and allowances payable to an employee before statutory deductions and other withholdings. It typically includes basic, HRA, special allowance, conveyance and other monthly components, and may be stated monthly or annually.',
    example:
        'A monthly gross salary of Rs 55,000 includes basic, HRA and allowances. After PF, professional tax and TDS, the bank credit may be around Rs 47,000.',
    importance:
        'Gross salary sits between CTC and take-home pay. Compare it with your payslip to make sure every component is paid.',
    keyPoints: <String>[
      'Gross salary is before deductions, not in-hand pay.',
      'Employer PF contributions are usually part of CTC but above gross salary.',
      'Check that monthly gross adds up to your annual fixed pay.',
    ],
    relatedTerms: <String>['ctc', 'net-salary', 'salary-slip'],
    tags: <String>['gross', 'salary', 'pay'],
  ),
  GlossaryTerm(
    id: 'net-salary',
    term: 'Net Salary (Take-Home Pay)',
    categoryId: 'salary',
    simpleExplanation: 'The amount actually credited to your bank after deductions.',
    definition:
        'Net salary, or take-home pay, is gross salary minus deductions such as employee PF contribution, professional tax, TDS, loan repayments and other authorised recoveries. It is the amount paid to the employee each pay period.',
    example:
        'Gross salary Rs 50,000 minus PF Rs 1,800, professional tax Rs 200 and TDS Rs 3,000 gives a net salary of Rs 45,000.',
    importance:
        'Budget from take-home pay, not CTC. If net pay falls unexpectedly, compare the payslip deductions and ask HR.',
    keyPoints: <String>[
      'Net salary can vary with TDS, leave without pay and variable pay.',
      'Reimbursements may appear separately from salary.',
      'Keep payslips to verify each deduction.',
    ],
    relatedTerms: <String>['gross-salary', 'ctc', 'tds'],
    tags: <String>['in-hand', 'take-home', 'net pay'],
  ),
  GlossaryTerm(
    id: 'salary-structure',
    term: 'Salary Structure',
    categoryId: 'salary',
    simpleExplanation: 'The break-up showing how your total pay is divided into parts.',
    definition:
        'A salary structure sets out the components of an employees remuneration, such as basic, HRA, special allowance, conveyance, variable pay, PF and other benefits. It determines how much is fixed, how much is conditional and how statutory benefits are calculated.',
    example:
        'A company offers Rs 8,00,000 fixed pay split as 40% basic, 20% HRA, 30% special allowance and 10% other allowances.',
    importance:
        'A clear structure lets you compare offers and understand your monthly cash, retirement savings and variable component.',
    keyPoints: <String>[
      'Ask for the break-up in writing before accepting an offer.',
      'Check the ratio of fixed pay to variable pay.',
      'Ensure statutory components such as PF are correctly shown.',
    ],
    relatedTerms: <String>['ctc', 'basic-salary', 'gross-salary'],
    tags: <String>['structure', 'break-up', 'components'],
  ),
  GlossaryTerm(
    id: 'hra',
    term: 'House Rent Allowance (HRA)',
    categoryId: 'salary',
    simpleExplanation: 'An allowance paid to help with the cost of renting a home.',
    definition:
        'House Rent Allowance is a salary component paid by an employer to meet rental expenses. It may be fully or partly taxable depending on the employees salary, city and actual rent paid, subject to income-tax rules. It is distinct from the HRA exemption available when calculating taxable income.',
    example:
        'Nikhil receives Rs 12,000 per month as HRA in his salary. If he pays Rs 15,000 rent, he may be able to claim an exemption on part of the HRA when filing his tax return.',
    importance:
        'HRA affects both your monthly cash and your tax planning. Keep rent receipts and a rent agreement if you plan to claim an exemption.',
    keyPoints: <String>[
      'HRA is a salary component; the tax exemption is calculated separately.',
      'Metro and non-metro limits can affect the exemption.',
      'Rent paid to a family member can qualify if properly documented.',
    ],
    relatedTerms: <String>['basic-salary', 'salary-structure', 'tds'],
    tags: <String>['hra', 'rent', 'allowance'],
  ),
  GlossaryTerm(
    id: 'special-allowance',
    term: 'Special Allowance',
    categoryId: 'salary',
    simpleExplanation: 'A flexible monthly allowance used to balance your salary structure.',
    definition:
        'Special allowance is a taxable salary component that is not linked to a specific expense. Employers use it to adjust the total fixed pay after setting basic, HRA and other allowances. It is usually paid monthly and is fully taxable.',
    example:
        'An offer letter shows basic Rs 25,000, HRA Rs 10,000, conveyance Rs 1,600 and special allowance Rs 15,400, making gross salary Rs 52,000.',
    importance:
        'It gives you cash but does not build retirement benefits like PF. Focus on total fixed pay and basic salary, not the label.',
    keyPoints: <String>[
      'Special allowance is generally fully taxable.',
      'It is usually the balancing figure in a salary structure.',
      'It should be paid every month if shown as part of fixed pay.',
    ],
    relatedTerms: <String>['salary-structure', 'gross-salary', 'basic-salary'],
    tags: <String>['allowance', 'salary', 'flexible'],
  ),
  GlossaryTerm(
    id: 'conveyance-allowance',
    term: 'Conveyance Allowance',
    categoryId: 'salary',
    simpleExplanation: 'Money paid to cover travel between home and work or for job-related travel.',
    definition:
        'A fixed allowance given to employees for commuting or local travel. It is usually a small monthly amount and may be partly exempt from tax under income-tax rules, subject to limits and conditions.',
    example:
        'Riya receives Rs 1,600 per month as conveyance allowance in addition to her basic salary and HRA.',
    importance:
        'It is a small but regular part of gross pay. Check whether it is included in fixed pay and how it is treated in your payslip.',
    keyPoints: <String>[
      'Conveyance allowance is for travel, not general salary.',
      'Tax treatment depends on the amount and current rules.',
      'Reimbursement of actual travel may be separate from this allowance.',
    ],
    relatedTerms: <String>['special-allowance', 'salary-structure', 'reimbursement'],
    tags: <String>['conveyance', 'travel', 'allowance'],
  ),
  GlossaryTerm(
    id: 'performance-bonus',
    term: 'Performance Bonus',
    categoryId: 'salary',
    simpleExplanation: 'Extra pay linked to how well you or the company perform.',
    definition:
        'A variable payment made in addition to fixed salary when individual, team or company performance targets are met. The bonus may be guaranteed, discretionary or subject to a written scheme, and its calculation and payout timing should be checked in the policy or offer letter.',
    example:
        'A company promises an annual bonus of up to 10% of basic salary if the employee and the company both achieve their targets.',
    importance:
        'Do not treat a bonus as guaranteed unless the terms say so. Understand the target, payout date and whether it is pro-rated for new joiners.',
    keyPoints: <String>[
      'Check if the bonus is guaranteed, discretionary or target-based.',
      'New joiners and those who resign may receive pro-rated or no bonus.',
      'Performance ratings should be explained and documented.',
    ],
    relatedTerms: <String>['variable-pay', 'performance-appraisal', 'joining-bonus'],
    tags: <String>['bonus', 'performance', 'variable'],
  ),
  GlossaryTerm(
    id: 'variable-pay',
    term: 'Variable Pay',
    categoryId: 'salary',
    simpleExplanation: 'The part of your package that changes with performance or results.',
    definition:
        'Variable pay is remuneration that is not fixed and is paid only when stated performance, production or company conditions are satisfied. It can be monthly, quarterly or annual and is often shown separately from fixed pay in the salary structure.',
    example:
        'A sales role offers Rs 6,00,000 fixed pay plus up to Rs 1,50,000 variable pay, earned only when quarterly sales targets are met.',
    importance:
        'Your actual earnings can be lower than your quoted CTC if targets are missed. Evaluate whether the targets are realistic and the scheme is written down.',
    keyPoints: <String>[
      'Ask what percentage of the package is variable.',
      'Request the incentive scheme or bonus plan in writing.',
      'Check whether variable pay attracts PF or other contributions.',
    ],
    relatedTerms: <String>['performance-bonus', 'ctc', 'salary-structure'],
    tags: <String>['variable', 'incentive', 'target'],
  ),
  GlossaryTerm(
    id: 'joining-bonus',
    term: 'Joining Bonus',
    categoryId: 'salary',
    simpleExplanation: 'A one-time payment offered to encourage you to accept a job.',
    definition:
        'A lump-sum amount paid to a new hire, often to compensate for a bonus forfeited at a previous employer. It may come with a clawback clause requiring repayment if the employee leaves within a specified period.',
    example:
        'A company offers a Rs 1,00,000 joining bonus, payable with the first salary, but recoverable if the employee resigns within 12 months.',
    importance:
        'Read the repayment condition carefully. A bonus you must return is not really yours until the clawback period ends.',
    keyPoints: <String>[
      'Check when the bonus is paid and whether it is pro-rated.',
      'Look for a clawback or recovery clause.',
      'Understand the tax treatment of the bonus.',
    ],
    relatedTerms: <String>['retention-bonus', 'performance-bonus', 'service-bond'],
    tags: <String>['joining bonus', 'signing', 'one-time'],
  ),
  GlossaryTerm(
    id: 'retention-bonus',
    term: 'Retention Bonus',
    categoryId: 'salary',
    simpleExplanation: 'Money offered to keep you with the company for a defined period.',
    definition:
        'A payment or incentive promised to an employee, often a high performer or someone in a critical role, on condition that they remain employed for a specified period. It may be paid upfront or in instalments and is usually subject to recovery if the employee leaves early.',
    example:
        'A senior developer receives a retention bonus of Rs 2,00,000, paid in two instalments after 6 and 12 months of continued service.',
    importance:
        'It rewards staying but can tie you to a role. Confirm the vesting dates, tax treatment and what happens on resignation or termination.',
    keyPoints: <String>[
      'Retention bonuses usually have vesting or service conditions.',
      'Leaving before the vesting date may trigger repayment.',
      'Get the terms in writing, including whether it is pro-rated.',
    ],
    relatedTerms: <String>['joining-bonus', 'performance-bonus', 'variable-pay'],
    tags: <String>['retention', 'bonus', 'vesting'],
  ),
  GlossaryTerm(
    id: 'provident-fund',
    term: 'Provident Fund (PF / EPF)',
    categoryId: 'salary',
    simpleExplanation: 'A retirement savings fund built from monthly contributions by you and your employer.',
    definition:
        'The Employees Provident Fund is a statutory retirement savings scheme for covered establishments. Each month, the employee contributes 12% of basic pay plus dearness allowance and the employer normally contributes 12%, with part of the employer share going to the Employees Pension Scheme. Contributions earn interest and can be withdrawn or transferred under EPFO rules.',
    example:
        'With basic salary of Rs 30,000, the employee contributes Rs 3,600 per month. The employer also contributes Rs 3,600, so Rs 7,200 goes into retirement benefits each month.',
    importance:
        'PF is long-term savings and a retirement safety net. Check your UAN and passbook regularly to confirm both shares are deposited.',
    keyPoints: <String>[
      'The employee share is deducted from gross salary.',
      'The employer share is an extra cost usually included in CTC.',
      'Link your PF account to UAN and transfer it when you change jobs.',
    ],
    relatedTerms: <String>['basic-salary', 'employee-state-insurance', 'gratuity'],
    tags: <String>['pf', 'epf', 'retirement'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'employee-state-insurance',
    term: 'Employee State Insurance (ESI)',
    categoryId: 'salary',
    simpleExplanation: 'A social-security scheme giving medical and cash benefits to eligible employees.',
    definition:
        'The Employees State Insurance scheme provides medical care, sickness benefit, maternity benefit, disablement benefit and dependants benefit to covered employees. Establishments with the required number of employees and employees earning up to the prescribed wage ceiling are generally covered; contributions are shared by employer and employee.',
    example:
        'An employee earning Rs 18,000 per month in a covered factory contributes 0.75% of wages to ESI while the employer contributes 3.25%, and the family gets ESI medical care.',
    importance:
        'ESI gives you health cover and income protection you may not receive otherwise. Check your ESI number and use empanelled hospitals.',
    keyPoints: <String>[
      'Coverage depends on the establishment and wage ceiling.',
      'Contributions are a percentage of wages.',
      'Keep your ESI card and know the nearest ESI dispensary.',
    ],
    relatedTerms: <String>['provident-fund', 'health-insurance', 'gratuity'],
    tags: <String>['esi', 'health', 'social security'],
  ),
  GlossaryTerm(
    id: 'gratuity',
    term: 'Gratuity',
    categoryId: 'salary',
    simpleExplanation: 'A lump-sum thank-you payment for long service, usually after five years.',
    definition:
        'Gratuity is a statutory payment under the Payment of Gratuity Act, 1972, made by an employer to an employee who has rendered continuous service of at least five years. It is generally calculated as 15 days basic plus dearness allowance for each completed year of service. It is payable on superannuation, resignation or termination after the qualifying period, with certain exceptions.',
    example:
        'An employee with basic plus DA of Rs 30,000 who completes 7 years of service may receive gratuity of about Rs 1,21,154 (15/26 x 30,000 x 7), subject to the statutory ceiling.',
    importance:
        'Gratuity is a valuable exit benefit. Track your continuous service and basic salary because both affect the amount.',
    keyPoints: <String>[
      'Five years of continuous service is generally required, with exceptions such as death or disablement.',
      'It is usually paid with your full and final settlement.',
      'The statutory ceiling limits tax-exempt gratuity.',
    ],
    relatedTerms: <String>['provident-fund', 'full-and-final-settlement', 'basic-salary'],
    tags: <String>['gratuity', 'retirement', 'exit'],
    featured: true,
  ),
  GlossaryTerm(
    id: 'health-insurance',
    term: 'Group Health Insurance',
    categoryId: 'salary',
    simpleExplanation: 'Company-provided medical cover for you and sometimes your family.',
    definition:
        'A group mediclaim or health insurance policy taken by an employer for its employees. It usually covers hospitalisation, day-care procedures and sometimes maternity, with a sum insured per employee or family. Coverage may end when you leave the company unless a conversion option applies.',
    example:
        'The company covers Rohan, his spouse and two children for hospitalisation costs up to Rs 5,00,000 per year.',
    importance:
        'Know your sum insured, network hospitals, waiting periods and what happens to cover after resignation or retirement.',
    keyPoints: <String>[
      'Ask for the policy details and employee ID card.',
      'Check whether parents or dependants can be added.',
      'Group cover usually ends on the last working day.',
    ],
    relatedTerms: <String>['employee-state-insurance', 'provident-fund', 'gratuity'],
    tags: <String>['insurance', 'mediclaim', 'health'],
  ),
  GlossaryTerm(
    id: 'salary-slip',
    term: 'Salary Slip (Payslip)',
    categoryId: 'salary',
    simpleExplanation: 'The monthly statement showing your earnings and deductions.',
    definition:
        'A salary slip is a document issued by an employer each pay period that lists gross earnings, allowances, reimbursements, deductions such as PF, professional tax and TDS, and the net amount paid. It is proof of income and employment.',
    example:
        'A payslip shows basic Rs 25,000, HRA Rs 10,000, special allowance Rs 10,000, PF deduction Rs 3,000, professional tax Rs 200 and net pay Rs 41,800.',
    importance:
        'Check your payslip every month. It helps you spot short payments, verify PF deposits and prove income for loans or visas.',
    keyPoints: <String>[
      'Compare gross and net pay with your offer letter.',
      'Verify deductions and reimbursements each month.',
      'Download and save payslips for future use.',
    ],
    relatedTerms: <String>['net-salary', 'gross-salary', 'tds'],
    tags: <String>['payslip', 'salary slip', 'deductions'],
  ),
  GlossaryTerm(
    id: 'tds',
    term: 'Tax Deducted at Source (TDS)',
    categoryId: 'salary',
    simpleExplanation: 'Income tax your employer deducts from salary and sends to the government.',
    definition:
        'Tax Deducted at Source on salary is the income tax an employer withholds each month based on the employees estimated annual taxable income and declared investments. The employer deposits it with the government against the employees PAN and issues Form 16 at the end of the financial year.',
    example:
        'An employees estimated annual tax is Rs 60,000. The employer deducts about Rs 5,000 per month as TDS and deposits it using the employees PAN.',
    importance:
        'TDS is your tax being paid in advance, not a fee. Submit investment proofs on time and check Form 26AS to confirm deposits.',
    keyPoints: <String>[
      'TDS depends on your declared tax regime and proofs.',
      'A mismatch in PAN can delay credit for your tax.',
      'Reconcile TDS with Form 16 and Form 26AS before filing.',
    ],
    relatedTerms: <String>['net-salary', 'salary-slip', 'professional-tax'],
    tags: <String>['tds', 'tax', 'pan'],
  ),
  GlossaryTerm(
    id: 'professional-tax',
    term: 'Professional Tax',
    categoryId: 'salary',
    simpleExplanation: 'A small state-level tax deducted from salary in some states.',
    definition:
        'Professional tax is a tax levied by certain state governments on income from employment or profession. Where applicable, the employer deducts it from salary and remits it to the state. Rates and slabs differ by state and are usually modest.',
    example:
        'An employee in Maharashtra may see Rs 200 deducted as professional tax each month, subject to the states slab rules.',
    importance:
        'It reduces take-home pay slightly and is not the same as income tax. Check your states rules if you are unsure about the deduction.',
    keyPoints: <String>[
      'Professional tax is state-specific.',
      'It is deducted by the employer where the law applies.',
      'It is separate from TDS on income.',
    ],
    relatedTerms: <String>['tds', 'salary-slip', 'net-salary'],
    tags: <String>['professional tax', 'state tax', 'deduction'],
  ),
  GlossaryTerm(
    id: 'reimbursement',
    term: 'Reimbursement',
    categoryId: 'salary',
    simpleExplanation: 'Repayment of money you spent for approved work expenses.',
    definition:
        'A payment that compensates an employee for expenses incurred for business purposes, such as travel, meals, internet or client entertainment. Reimbursements are usually paid against bills and within policy limits and are generally not part of fixed salary.',
    example:
        'Priya spends Rs 4,500 on a client dinner approved by her manager and submits the bill for reimbursement with her next salary.',
    importance:
        'Keep bills and follow the expense policy so legitimate work costs do not become your personal expense.',
    keyPoints: <String>[
      'Reimbursements require bills and manager approval.',
      'They are not a substitute for salary.',
      'Submit claims before the monthly cut-off date.',
    ],
    relatedTerms: <String>['travel-and-expense-policy', 'conveyance-allowance', 'salary-slip'],
    tags: <String>['reimbursement', 'expense', 'claims'],
  ),
  GlossaryTerm(
    id: 'esop',
    term: 'Employee Stock Options (ESOP)',
    categoryId: 'salary',
    simpleExplanation: 'A right to buy company shares at a fixed price after conditions are met.',
    definition:
        'An Employee Stock Option gives an eligible employee the right, but not the obligation, to buy a set number of company shares at a pre-determined exercise price after vesting. Value depends on the companys share price, vesting schedule and exit opportunities, and tax is generally due when options are exercised or shares are sold under applicable rules.',
    example:
        'An employee receives 1,000 options at Rs 50 each, vesting over four years. If the shares later trade at Rs 200, the options may have significant value.',
    importance:
        'ESOPs can be valuable but are not guaranteed cash. Understand vesting, exercise price, tax and what happens if you resign.',
    keyPoints: <String>[
      'Vesting means earning the right to exercise options over time.',
      'Unvested options are usually forfeited when you leave.',
      'Read the ESOP plan and tax implications carefully.',
    ],
    relatedTerms: <String>['retention-bonus', 'ctc', 'intellectual-property-clause'],
    tags: <String>['esop', 'equity', 'stock options'],
  ),
  GlossaryTerm(
    id: 'increment',
    term: 'Salary Increment (Appraisal)',
    categoryId: 'salary',
    simpleExplanation: 'An increase in your salary, usually after a performance review.',
    definition:
        'An increment is a rise in fixed salary, commonly decided during an annual or periodic appraisal. It may be a percentage of current salary, a flat amount or linked to performance rating, and it takes effect from a stated date. A revision letter usually records the new salary.',
    example:
        'After a good appraisal, Lata receives an 8% increment on her Rs 50,000 monthly salary, taking it to Rs 54,000 from 1 April.',
    importance:
        'Know whether an increment is on basic or gross and when it takes effect. Ask for the revision letter so your payslip matches.',
    keyPoints: <String>[
      'Check whether the hike applies to fixed pay or the whole CTC.',
      'Understand the effective date and any arrears.',
      'Performance ratings and increments are usually documented.',
    ],
    relatedTerms: <String>['performance-appraisal', 'arrears', 'salary-structure'],
    tags: <String>['increment', 'hike', 'appraisal'],
  ),
  GlossaryTerm(
    id: 'arrears',
    term: 'Salary Arrears',
    categoryId: 'salary',
    simpleExplanation: 'Salary that should have been paid earlier and is paid later.',
    definition:
        'Arrears are amounts due for a past period that are paid after the normal pay date. They often arise from a delayed increment, promotion, pay revision or correction of a payroll error. Arrears may be paid in a lump sum and can affect tax deducted in that month.',
    example:
        'A revision approved in June is effective from April. The employee receives three months of additional salary as arrears in the July payslip.',
    importance:
        'Arrears can change your tax deduction in the month of payment. Check the calculation and any revised TDS before spending the lump sum.',
    keyPoints: <String>[
      'Arrears represent pay for earlier months, not a bonus.',
      'Ask for a break-up of the arrears calculation.',
      'Higher tax may be deducted in the month arrears are paid.',
    ],
    relatedTerms: <String>['increment', 'salary-slip', 'tds'],
    tags: <String>['arrears', 'back pay', 'revision'],
  ),
  GlossaryTerm(
    id: 'salary-advance',
    term: 'Salary Advance',
    categoryId: 'salary',
    simpleExplanation: 'Part of your future salary paid to you early, usually with conditions.',
    definition:
        'A salary advance is money paid by an employer before the normal payday and recovered from one or more future payslips. It is not a bonus or extra pay. Companies usually limit advances to a portion of earned or monthly salary, require a written request and may recover the amount in instalments.',
    example:
        'Rohan needs Rs 10,000 for a medical expense in the middle of the month. His employer approves an advance and recovers Rs 2,500 from each of his next four payslips.',
    importance:
        'Confirm the recovery schedule and whether any fee applies. An advance reduces your upcoming take-home pay, so plan your budget accordingly.',
    keyPoints: <String>[
      'It is an early payment of salary, not additional income.',
      'Check how many instalments will be deducted.',
      'Ask whether interest or a processing fee applies.',
    ],
    relatedTerms: <String>['net-salary', 'salary-slip', 'salary-structure'],
    tags: <String>['advance', 'salary advance', 'loan', 'early pay'],
  ),
  GlossaryTerm(
    id: 'statutory-bonus',
    term: 'Statutory Bonus',
    categoryId: 'salary',
    simpleExplanation: 'A minimum bonus required by law for eligible employees, separate from performance bonus.',
    definition:
        'Statutory bonus is a payment required under the Payment of Bonus Act for eligible employees in covered establishments, based on salary limits and the allocable surplus of the employer. It is different from a discretionary performance or joining bonus and is usually paid annually within the time prescribed by law.',
    example:
        'A factory worker earning within the statutory wage ceiling receives an annual bonus calculated at the statutory rate, shown separately in the bonus letter.',
    importance:
        'Do not confuse statutory bonus with your performance bonus. Check your payslip and appointment terms to see which one applies to you.',
    keyPoints: <String>[
      'Eligibility depends on wage limits and the establishment.',
      'It is governed by labour law, not only company policy.',
      'It is different from a performance-linked bonus.',
    ],
    relatedTerms: <String>['performance-bonus', 'basic-salary', 'salary-slip'],
    tags: <String>['statutory bonus', 'bonus', 'payment of bonus act'],
  ),
  GlossaryTerm(
    id: 'vpf',
    term: 'Voluntary Provident Fund (VPF)',
    categoryId: 'salary',
    simpleExplanation: 'An optional extra contribution you can make to your provident fund beyond the mandatory 12%.',
    definition:
        'Voluntary Provident Fund allows an employee to contribute more than the statutory 12% of basic salary to their EPF account. The employer is not required to match the extra contribution, and interest is credited at the rate declared for the provident fund. Some employers cap the maximum voluntary contribution.',
    example:
        'Divya chooses to contribute 20% of her basic salary to VPF instead of 12%, increasing her retirement savings through monthly payroll deductions.',
    importance:
        'VPF can build long-term savings, but it reduces monthly take-home pay. Understand withdrawal rules and tax treatment before opting in.',
    keyPoints: <String>[
      'Extra contribution is optional and comes from your salary.',
      'The employer usually does not match the voluntary portion.',
      'It lowers your monthly take-home pay.',
    ],
    relatedTerms: <String>['provident-fund', 'basic-salary', 'net-salary'],
    tags: <String>['vpf', 'provident fund', 'retirement', 'savings'],
  ),
];
