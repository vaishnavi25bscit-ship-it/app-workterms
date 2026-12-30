import 'package:workterms/data/models/glossary_term.dart';

/// Leave, holiday and time-off terms grouped under the "leave" category.
const List<GlossaryTerm> kLeaveTerms = <GlossaryTerm>[
  GlossaryTerm(
    id: 'casual-leave',
    term: 'Casual Leave (CL)',
    categoryId: 'leave',
    simpleExplanation: 'Short-notice paid leave for personal errands or unexpected needs.',
    definition:
        'Casual leave is a limited pool of paid days off that employees use for short personal matters such as a family event, paperwork or an unexpected errand. It usually requires shorter notice than earned leave, may be capped per month or year, and often cannot be carried forward or encashed. Rules differ by employer and state.',
    example:
        'Aarav needs to visit the bank and renew a document on a Tuesday. He applies for one day of casual leave two days in advance and it is approved from his annual casual leave balance.',
    importance:
        'Casual leave is meant for short, unplanned needs. Check the notice period, maximum days per month and whether unused days lapse at year end.',
    keyPoints: <String>[
      'Usually intended for short personal needs.',
      'Often has a shorter notice requirement than earned leave.',
      'Unused casual leave may lapse or be capped.',
    ],
    relatedTerms: <String>['earned-leave', 'sick-leave', 'leave-policy'],
    tags: <String>['casual leave', 'cl', 'paid leave', 'time off'],
  ),
  GlossaryTerm(
    id: 'bereavement-leave',
    term: 'Bereavement Leave',
    categoryId: 'leave',
    simpleExplanation: 'Paid time off to grieve and manage family arrangements after a death.',
    definition:
        'Bereavement leave is a leave policy that allows employees to take time off following the death of a family member or close relative. Many employers offer a few paid days, sometimes more for immediate family, and may allow additional unpaid or earned leave. It is usually a company benefit rather than a uniform statutory entitlement in India.',
    example:
        'After the death of her grandfather, Nisha applies for three days of bereavement leave under her company policy to travel home and support her family.',
    importance:
        'Know your employer’s policy and the documentation it asks for so you can take time off without worry during a difficult period.',
    keyPoints: <String>[
      'Usually a company-provided benefit.',
      'Paid days often depend on the relationship to the deceased.',
      'Additional time may be taken from other leave balances.',
    ],
    relatedTerms: <String>['leave-policy', 'earned-leave', 'leave-without-pay'],
    tags: <String>['bereavement', 'compassionate leave', 'family', 'time off'],
  ),
  GlossaryTerm(
    id: 'sabbatical-leave',
    term: 'Sabbatical Leave',
    categoryId: 'leave',
    simpleExplanation: 'An extended approved break from work, often unpaid, to study, rest or pursue a personal goal.',
    definition:
        'Sabbatical leave is a long, approved period away from work granted by an employer, typically after a minimum period of service. It may be unpaid or partially paid and can be used for higher study, research, health, caregiving or personal development. The employment relationship may continue during the sabbatical, subject to the terms agreed in writing.',
    example:
        'After five years with her company, Priya receives approval for a six-month unpaid sabbatical to complete a professional certification, with her seniority preserved on return.',
    importance:
        'Get the terms in writing: duration, pay, benefits, PF contributions, return date and whether service continuity is preserved.',
    keyPoints: <String>[
      'Usually requires a minimum tenure and management approval.',
      'Often unpaid, though some employers offer partial pay.',
      'Confirm how benefits and service continuity are treated.',
    ],
    relatedTerms: <String>['leave-policy', 'leave-without-pay', 'earned-leave'],
    tags: <String>['sabbatical', 'career break', 'extended leave', 'study'],
  ),
];
