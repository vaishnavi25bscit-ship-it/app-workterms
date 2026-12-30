import 'package:flutter/material.dart';

import 'package:workterms/data/models/glossary_term.dart';

/// The six pillars of the WORKTERMS glossary.
const List<GlossaryCategory> kCategories = <GlossaryCategory>[
  GlossaryCategory(
    id: 'contracts',
    name: 'Employment Contracts',
    shortName: 'Contracts',
    description:
        'Offers, appointment letters, probation, clauses and every promise made before you join.',
    icon: Icons.description_rounded,
    accent: Color(0xFF2E5FA8),
  ),
  GlossaryCategory(
    id: 'salary',
    name: 'Salary & Benefits',
    shortName: 'Salary',
    description:
        'CTC, take-home pay, PF, gratuity, bonuses and the components hidden inside your package.',
    icon: Icons.account_balance_wallet_rounded,
    accent: Color(0xFFB8892B),
  ),
  GlossaryCategory(
    id: 'leave',
    name: 'Leave & Time Off',
    shortName: 'Leave',
    description:
        'Earned, sick, maternity, casual and unpaid leave, holidays and encashment rules.',
    icon: Icons.beach_access_rounded,
    accent: Color(0xFF1B8A8F),
  ),
  GlossaryCategory(
    id: 'rights',
    name: 'Employee Rights',
    shortName: 'Rights',
    description:
        'Wages, working hours, safety, dignity and protections every employee should know.',
    icon: Icons.verified_user_rounded,
    accent: Color(0xFF1F8A70),
  ),
  GlossaryCategory(
    id: 'policies',
    name: 'Workplace Policies',
    shortName: 'Policies',
    description:
        'Everyday rules on conduct, attendance, privacy, travel, appraisals and discipline.',
    icon: Icons.policy_rounded,
    accent: Color(0xFF6A5AA8),
  ),
  GlossaryCategory(
    id: 'termination',
    name: 'Termination & Exit',
    shortName: 'Exit',
    description:
        'Resignation, notice pay, severance, relieving letters and leaving on the right terms.',
    icon: Icons.logout_rounded,
    accent: Color(0xFFB05A4A),
  ),
];
