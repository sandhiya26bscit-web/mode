import '../models/legal_topic.dart';

/// Standard legal-awareness disclaimer shown inside topic details and settings.
const String kLegalDisclaimer =
    'Rentora provides general legal-awareness education in plain English and is not '
    'a substitute for legal advice from a qualified lawyer. Specific notice periods, '
    'deposit caps, and tenant protections depend on your state, city, and written lease.';

/// Core tenant-awareness lessons organized across five legal areas.
const List<LegalTopic> kRentoraTopics = [
  LegalTopic(
    id: 'lease-essentials',
    title: 'Reading Lease Clauses Before Signing',
    category: LegalCategory.leaseAndAgreements,
    summary:
        'Spot key obligations around rent, duration, subletting, and automatic renewals before committing.',
    plainEnglishPoints: [
      'Verify who is named as landlord and tenant, the exact monthly rent, due date, and payment channel.',
      'Check the lease term (fixed-term vs. month-to-month) and whether renewal happens automatically unless you give written notice.',
      'Review restrictions on guests, roommates, subletting, pets, and wall/fixture alterations.',
      'Confirm which utilities, maintenance charges, or society fees are included in rent versus billed separately.',
    ],
    realLifeExample:
        'A student signs a 12-month lease assuming rent includes water and garbage. Two months later a separate utility bill arrives because a clause in Section 8 shifted shared utilities to the tenant.',
    tenantChecklist: [
      'Read every blank field and cross out or clarify verbal promises not written in the agreement.',
      'Keep a fully signed and dated copy (digital + print) before handing over keys or deposits.',
      'Write down utility meter readings on move-in day.',
    ],
    legalReference:
        'Contract & Tenancy Principles: Written terms govern rights unless overridden by mandatory local housing statutes.',
    readMinutes: 3,
  ),
  LegalTopic(
    id: 'verbal-vs-written',
    title: 'Verbal Promises, Addenda & Lock-In Periods',
    category: LegalCategory.leaseAndAgreements,
    summary:
        'Why spoken assurances rarely override written clauses and how lock-in periods affect early exits.',
    plainEnglishPoints: [
      'If a landlord promises to paint a room or fix an appliance, attach it as a signed addendum with a target date.',
      'A lock-in period prevents early termination without penalty; make sure the duration and exit fee are symmetrical and clear.',
      'Most written leases include an "entire agreement" clause, meaning prior spoken conversations may not hold up later.',
    ],
    realLifeExample:
        'A landlord verbally says "feel free to leave anytime with 15 days notice," but the signed contract enforces a 6-month lock-in with forfeiture of the deposit for leaving early.',
    tenantChecklist: [
      'Send an email or message summarizing any agreed repairs and ask for written confirmation before moving in.',
      'Verify whether the lock-in applies equally to both landlord and tenant.',
    ],
    legalReference:
        'Parol Evidence & Lease Addenda Practice: Written modifications signed by both parties take precedence over informal chats.',
    readMinutes: 3,
  ),
  LegalTopic(
    id: 'deposit-rules',
    title: 'Security Deposit Caps & Permitted Deductions',
    category: LegalCategory.securityDeposits,
    summary:
        'Understand how deposits differ from advance rent and what landlords can lawfully deduct.',
    plainEnglishPoints: [
      'A security deposit protects against unpaid rent or damage beyond normal wear and tear—not ordinary aging.',
      'Normal wear and tear (faded paint, minor carpet wear, small nail marks) is the landlord’s responsibility.',
      'Deductions for actual damage typically require an itemized statement, repair invoices, or move-out comparison proof.',
      'Many jurisdictions limit how many months of rent can be collected as a security deposit.',
    ],
    realLifeExample:
        'After two years in an apartment, paint near the hallway shows light scuffs. The landlord withholds the entire deposit for a full repaint without showing bills or damage beyond normal use.',
    tenantChecklist: [
      'Ensure the exact deposit amount and refund conditions are written in the agreement.',
      'Request a receipt specifically labeling the payment as a refundable security deposit.',
      'Ask for itemized bills if any deduction is claimed.',
    ],
    legalReference:
        'Security Deposit & Wear-and-Tear Rules: Landlords may recover actual unpaid rent or tenant-caused damage, not routine upkeep.',
    readMinutes: 4,
  ),
  LegalTopic(
    id: 'move-out-inspection',
    title: 'Move-In / Move-Out Inspection & Deposit Refunds',
    category: LegalCategory.securityDeposits,
    summary:
        'Document unit condition at move-in and move-out to protect your refund timeline.',
    plainEnglishPoints: [
      'Take timestamped photos and video of every room, appliance, lock, and pre-existing scratch before unpacking.',
      'Request a joint walkthrough before handing back keys so issues can be noted or fixed immediately.',
      'Provide your forwarding address and bank details in writing so refund deadlines start cleanly.',
    ],
    realLifeExample:
        'A tenant records a 3-minute walkthrough video on move-in day showing a cracked bathroom tile. At move-out, that video proves the damage existed before the tenancy started.',
    tenantChecklist: [
      'Email move-in photos to yourself and the landlord on day one to preserve timestamps.',
      'Collect a signed key-return receipt stating the handover date.',
      'Follow up in writing if the refund window passes without an itemized statement.',
    ],
    legalReference:
        'Deposit Accounting & Burden of Proof: Baseline condition records prevent improper damage charges at move-out.',
    readMinutes: 3,
  ),
  LegalTopic(
    id: 'rent-receipts',
    title: 'Rent Receipts, Due Dates & Late Fee Rules',
    category: LegalCategory.rentAndIncreases,
    summary:
        'Keep clean proof of every rent payment and verify whether grace periods or late-fee limits apply.',
    plainEnglishPoints: [
      'Always use traceable payment channels (bank transfer, UPI, check) or get a signed receipt if paying cash.',
      'Check whether your lease includes a grace period (often 3–5 days) before a late fee can be charged.',
      'Late fees generally must be stated in the written lease and be reasonable rather than punitive.',
    ],
    realLifeExample:
        'A tenant pays cash for four months without receipts. When a ledger mistake occurs later, neither side has written proof of the third month’s payment.',
    tenantChecklist: [
      'Include the month and unit address in digital payment notes (e.g., "Rent Oct - Apt 4B").',
      'Save monthly receipts in one folder for tax, proof of residence, and dispute protection.',
    ],
    legalReference:
        'Payment Proof & Fee Enforceability: Unwritten or punitive penalties are commonly restricted by tenancy law.',
    readMinutes: 2,
  ),
  LegalTopic(
    id: 'rent-increases',
    title: 'Notice Rules for Rent Increases & Renewals',
    category: LegalCategory.rentAndIncreases,
    summary:
        'Know when rent can legally increase and how much advance written notice is normally required.',
    plainEnglishPoints: [
      'During a fixed-term lease, rent usually cannot be raised unless the contract explicitly includes an escalation clause.',
      'For month-to-month tenancies or lease renewals, landlords generally must give advance written notice (commonly 30–60 days depending on local rules).',
      'Sudden mid-term rent hikes used to punish a tenant for requesting repairs may qualify as unlawful retaliation.',
    ],
    realLifeExample:
        'Six months into a 12-month fixed lease with no escalation clause, a landlord texts that rent will jump 20% next week. Because the lease fixes rent for 12 months, an immediate hike violates the agreed term.',
    tenantChecklist: [
      'Check your lease for fixed-term protection or annual escalation percentages.',
      'Ask for any proposed rent change in writing with the effective date.',
    ],
    legalReference:
        'Fixed-Term Stability & Statutory Increase Notice: Rent modifications require contract authority or statutory advance notice.',
    readMinutes: 3,
  ),
  LegalTopic(
    id: 'habitability-repairs',
    title: 'Habitability Standards & Urgent Repairs',
    category: LegalCategory.repairsAndPrivacy,
    summary:
        'Learn which essential housing conditions landlords must maintain and how to report defects.',
    plainEnglishPoints: [
      'Rentable homes generally carry an implied warranty of habitability: safe structure, working plumbing, electricity, water, sanitation, and weatherproofing.',
      'Notify the landlord promptly in writing whenever an essential repair arises so a clear paper trail exists.',
      'Never withhold rent unilaterally without checking local law first—many regions require written notice, cure periods, or formal escrow/repair procedures.',
    ],
    realLifeExample:
        'A kitchen pipe bursts and floods the floor. The tenant sends photos and an urgent email immediately, creating a timestamped record so the landlord cannot blame the tenant for delayed reporting.',
    tenantChecklist: [
      'Report leaks, electrical faults, or broken locks in writing with photos attached.',
      'Keep copies of all repair requests and follow-up dates.',
      'Know local housing-code helplines if serious safety issues remain unaddressed.',
    ],
    legalReference:
        'Implied Warranty of Habitability: Landlords must keep premises safe and fit for human habitation throughout the lease.',
    readMinutes: 4,
  ),
  LegalTopic(
    id: 'landlord-entry-privacy',
    title: 'Landlord Entry Notice & Right to Quiet Enjoyment',
    category: LegalCategory.repairsAndPrivacy,
    summary:
        'Balance your landlord’s repair/inspection access with your right to privacy and peaceful use.',
    plainEnglishPoints: [
      'Tenants hold a right to "quiet enjoyment," meaning peaceful possession free from unannounced drop-ins or harassment.',
      'For routine inspections, repairs, or showings, landlords generally must give reasonable advance notice (commonly 24–48 hours) at reasonable daytime hours.',
      'Immediate entry without advance notice is usually limited to genuine emergencies (fire, burst pipe, gas leak).',
    ],
    realLifeExample:
        'A landlord unlocks the front door unannounced on a Sunday morning to show the apartment to a prospective renter. Under standard notice rules, non-emergency entry requires advance notice.',
    tenantChecklist: [
      'Check your lease’s entry-notice clause and politely ask for advance written scheduling for routine visits.',
      'Document repeated unannounced entries with dates and messages.',
    ],
    legalReference:
        'Covenant of Quiet Enjoyment & Entry Notice: Ownership does not permit arbitrary unannounced entry into an occupied rental.',
    readMinutes: 3,
  ),
  LegalTopic(
    id: 'termination-notice',
    title: 'Proper Notice to Vacate & Early Termination',
    category: LegalCategory.noticeAndEviction,
    summary:
        'Avoid unintended renewal rent or disputes by serving clear written move-out notice on time.',
    plainEnglishPoints: [
      'Check the required notice window (often 30 or 60 days) and whether notice must align with a rent cycle date.',
      'Deliver notice through a verifiable method named in the lease (email, certified mail, signed acknowledgment).',
      'If you must leave early, review break-lease clauses, subletting rights, and landlord mitigation duties.',
    ],
    realLifeExample:
        'A lease requires 30 days written notice before the 1st of the month. Giving oral notice on the 10th may leave the tenant responsible for the following full month unless agreed otherwise in writing.',
    tenantChecklist: [
      'Set a calendar reminder 45–60 days before lease expiration.',
      'Include move-out date, unit address, and deposit-return address in your notice.',
    ],
    legalReference:
        'Notice Delivery & Mitigation Principles: Written, timely notice protects against holdover charges.',
    readMinutes: 3,
  ),
  LegalTopic(
    id: 'eviction-protections',
    title: 'Protection Against Unlawful Lockouts & Retaliation',
    category: LegalCategory.noticeAndEviction,
    summary:
        'Recognize illegal self-help eviction tactics and the formal steps an eviction legally requires.',
    plainEnglishPoints: [
      'Landlords generally cannot change locks, shut off water/electricity, or remove belongings without a formal court eviction order.',
      'Valid eviction proceedings normally require written notice (such as a "cure or quit" notice), filing in court, and an opportunity to respond.',
      'Retaliating against a tenant for reporting code violations or asserting legal rights is prohibited in most jurisdictions.',
    ],
    realLifeExample:
        'After a tenant reports a broken heater to city code enforcement, the landlord threatens to cut off power if they do not vacate in 48 hours. Utility shutoffs and lockouts without court authority are unlawful self-help.',
    tenantChecklist: [
      'Preserve all written notices, texts, and photographs of locks or utilities.',
      'Never ignore a court summons—attend the hearing or contact local legal aid immediately.',
    ],
    legalReference:
        'Due Process & Anti-Lockout Protections: Only lawful court process—not self-help force or utility shutoff—can remove a tenant.',
    readMinutes: 4,
  ),
];

/// Scenario-based quiz bank covering all five Rentora categories.
const List<QuizQuestion> kRentoraQuizQuestions = [
  QuizQuestion(
    id: 'q1',
    topicId: 'lease-essentials',
    category: LegalCategory.leaseAndAgreements,
    question:
        'Your landlord agrees orally to repaint the bedroom before move-in, but the printed lease says nothing about painting. What is the safest step before signing?',
    options: [
      'Sign as-is and trust the verbal promise.',
      'Add a short written addendum specifying the painting work and date, signed by both parties.',
      'Deduct the painting cost from your first rent payment without asking.',
      'Wait until move-out to mention it.',
    ],
    correctIndex: 1,
    explanation:
        'Written addenda signed by both parties prevent disputes later if the lease has an "entire agreement" clause.',
  ),
  QuizQuestion(
    id: 'q2',
    topicId: 'verbal-vs-written',
    category: LegalCategory.leaseAndAgreements,
    question:
        'A lease contains a 6-month lock-in clause, while a text message earlier said "short stays are fine." Which usually controls in a dispute?',
    options: [
      'The signed written contract unless amended in writing.',
      'Whichever message is shorter.',
      'Verbal conversations always override signed leases.',
      'Neither; lock-in clauses never apply to tenants.',
    ],
    correctIndex: 0,
    explanation:
        'Signed written agreements generally override prior informal statements unless modified by a written addendum.',
  ),
  QuizQuestion(
    id: 'q3',
    topicId: 'deposit-rules',
    category: LegalCategory.securityDeposits,
    question:
        'After 3 years of careful living, the living room wall paint looks slightly faded near sunny windows. Can the landlord typically keep your security deposit to repaint?',
    options: [
      'Yes, any change in paint color allows keeping the full deposit.',
      'No—ordinary fading and aging are normal wear and tear, not tenant damage.',
      'Yes, unless you painted the walls every year.',
      'Only if the lease omits a due date.',
    ],
    correctIndex: 1,
    explanation:
        'Security deposits cover unpaid rent or damage beyond normal wear and tear, not ordinary aging from everyday living.',
  ),
  QuizQuestion(
    id: 'q4',
    topicId: 'move-out-inspection',
    category: LegalCategory.securityDeposits,
    question:
        'Which habit gives you the strongest proof against unfair damage deductions when you move out?',
    options: [
      'Leaving the keys inside the mailbox without notifying anyone.',
      'Recording timestamped move-in and move-out photos/videos plus getting a signed key-return receipt.',
      'Paying the final month in unreceipted cash.',
      'Deleting old repair messages to save phone storage.',
    ],
    correctIndex: 1,
    explanation:
        'Timestamped baseline photos, move-out walkthrough records, and a key-handover receipt provide objective proof.',
  ),
  QuizQuestion(
    id: 'q5',
    topicId: 'rent-receipts',
    category: LegalCategory.rentAndIncreases,
    question:
        'Your landlord insists on cash rent this month. What should you do to protect yourself?',
    options: [
      'Hand over cash with no documentation.',
      'Ask for a signed, dated written receipt showing the amount, month covered, and property address.',
      'Pay half this month and half next year.',
      'Skip recording the payment.',
    ],
    correctIndex: 1,
    explanation:
        'If paying cash, a signed and dated receipt proves timely payment and prevents ledger disputes.',
  ),
  QuizQuestion(
    id: 'q6',
    topicId: 'rent-increases',
    category: LegalCategory.rentAndIncreases,
    question:
        'You are in month 4 of a 12-month fixed-term lease that has no rent-escalation clause. Can the landlord normally raise rent immediately?',
    options: [
      'No—fixed-term rent normally stays locked until the term ends unless the contract permits an increase.',
      'Yes, at any time with 24 hours text notice.',
      'Yes, whenever neighborhood prices rise.',
      'Only on weekends.',
    ],
    correctIndex: 0,
    explanation:
        'A fixed-term lease locks in the agreed rent for the duration of the term unless an explicit escalation clause applies.',
  ),
  QuizQuestion(
    id: 'q7',
    topicId: 'habitability-repairs',
    category: LegalCategory.repairsAndPrivacy,
    question:
        'Hot water stops working in your apartment. What should your very first step be?',
    options: [
      'Stop paying rent immediately without telling anyone.',
      'Report the problem promptly in writing with photos/details so there is a timestamped repair request.',
      'Replace the entire building boiler yourself without consent.',
      'Wait six months before mentioning it.',
    ],
    correctIndex: 1,
    explanation:
        'Prompt written notice gives the landlord a clear opportunity to cure the defect and builds a documented timeline.',
  ),
  QuizQuestion(
    id: 'q8',
    topicId: 'landlord-entry-privacy',
    category: LegalCategory.repairsAndPrivacy,
    question:
        'When may a landlord typically enter your occupied rental unit WITHOUT prior advance notice?',
    options: [
      'Whenever they want to check your furniture.',
      'Only during genuine emergencies such as a fire, gas leak, or burst pipe.',
      'Every Friday evening for routine cleaning checks.',
      'Whenever a neighbor is curious.',
    ],
    correctIndex: 1,
    explanation:
        'Non-emergency repairs and showings require reasonable advance notice; immediate entry is reserved for true emergencies.',
  ),
  QuizQuestion(
    id: 'q9',
    topicId: 'termination-notice',
    category: LegalCategory.noticeAndEviction,
    question:
        'Your lease requires 30 days written notice before moving out, and asks for your forwarding address. Why does providing your forwarding address matter?',
    options: [
      'It cancels your driver’s license.',
      'It lets the landlord send your itemized deposit statement and refund within the legal window.',
      'It extends the lease another year automatically.',
      'It waives your right to a refund.',
    ],
    correctIndex: 1,
    explanation:
        'Providing a forwarding address in writing prevents delays or claims that the landlord could not return your deposit.',
  ),
  QuizQuestion(
    id: 'q10',
    topicId: 'eviction-protections',
    category: LegalCategory.noticeAndEviction,
    question:
        'A landlord locks you out and shuts off electricity without a court order because rent is 3 days late. How does housing law generally treat this?',
    options: [
      'As lawful self-help because the landlord owns the building.',
      'As an unlawful lockout / self-help eviction; eviction generally requires formal notice and court process.',
      'As mandatory maintenance.',
      'As an automatic lease renewal.',
    ],
    correctIndex: 1,
    explanation:
        'Self-help lockouts and utility shutoffs bypass due process and are prohibited across standard residential tenancy laws.',
  ),
  QuizQuestion(
    id: 'q11',
    topicId: 'lease-essentials',
    category: LegalCategory.leaseAndAgreements,
    question:
        'Before signing a lease, why should you verify which utilities and society fees are included in the monthly rent?',
    options: [
      'To avoid unexpected separate bills after moving in.',
      'Because utilities are always free for tenants.',
      'Only landlords are legally allowed to read utility bills.',
      'Utility clauses do not affect monthly housing costs.',
    ],
    correctIndex: 0,
    explanation:
        'Hidden separate charges for water, trash, or society maintenance can significantly increase your real monthly cost.',
  ),
  QuizQuestion(
    id: 'q12',
    topicId: 'lease-essentials',
    category: LegalCategory.leaseAndAgreements,
    question:
        'What does an automatic renewal clause in a fixed-term lease typically mean?',
    options: [
      'Rent drops by half automatically every year.',
      'The lease continues for another term unless you give written notice within the deadline.',
      'You can leave anytime with zero notice.',
      'The landlord must repaint every six months.',
    ],
    correctIndex: 1,
    explanation:
        'Missing an auto-renewal opt-out deadline can lock you into an unintended extra month or full lease term.',
  ),
  QuizQuestion(
    id: 'q13',
    topicId: 'verbal-vs-written',
    category: LegalCategory.leaseAndAgreements,
    question:
        'If a printed lease has blank fields for deposit amount or move-in date, what should you do before signing?',
    options: [
      'Sign quickly and fill them in later from memory.',
      'Fill in every blank clearly or cross out unused fields before both parties sign.',
      'Leave them blank so the landlord can decide next year.',
      'Take no copy of the agreement.',
    ],
    correctIndex: 1,
    explanation:
        'Completed, unambiguous fields prevent later disagreements or unauthorized additions to the signed document.',
  ),
  QuizQuestion(
    id: 'q14',
    topicId: 'verbal-vs-written',
    category: LegalCategory.leaseAndAgreements,
    question:
        'What does "joint and several liability" mean when two roommates sign one shared lease?',
    options: [
      'Each roommate only owes half even if the other leaves.',
      'Each roommate can legally be held responsible for the entire rent if the other defaults.',
      'Only the older roommate has to pay rent.',
      'Deposits cannot be collected from roommates.',
    ],
    correctIndex: 1,
    explanation:
        'Under joint and several liability, the landlord may recover the full unpaid rent from any co-tenant on the lease.',
  ),
  QuizQuestion(
    id: 'q15',
    topicId: 'deposit-rules',
    category: LegalCategory.securityDeposits,
    question:
        'How is a refundable security deposit different from advance rent?',
    options: [
      'There is no difference; landlords always keep both.',
      'A security deposit is held for unpaid rent or damage beyond normal wear and returned after move-out.',
      'Advance rent is only for commercial shops.',
      'Security deposits can never be documented with receipts.',
    ],
    correctIndex: 1,
    explanation:
        'Labeling a payment specifically as a refundable security deposit protects your right to an accounting and refund.',
  ),
  QuizQuestion(
    id: 'q16',
    topicId: 'deposit-rules',
    category: LegalCategory.securityDeposits,
    question:
        'When a landlord deducts money from your security deposit for alleged damage, what should they generally provide?',
    options: [
      'A verbal estimate with no explanation.',
      'An itemized written statement showing each deduction and supporting repair bills or invoices.',
      'A random lump sum rounded to the full deposit.',
      'Nothing at all.',
    ],
    correctIndex: 1,
    explanation:
        'Itemized statements and receipts let you verify that deductions reflect actual, reasonable repair costs.',
  ),
  QuizQuestion(
    id: 'q17',
    topicId: 'move-out-inspection',
    category: LegalCategory.securityDeposits,
    question:
        'When is the best time to take baseline condition photos of a rented apartment?',
    options: [
      'Six months after moving in.',
      'On move-in day before unpacking furniture, plus a final set at move-out.',
      'Only after the landlord withholds your deposit.',
      'Photos are never useful in tenancy disputes.',
    ],
    correctIndex: 1,
    explanation:
        'Move-in photos establish the starting condition so you are not charged for pre-existing scratches or cracks.',
  ),
  QuizQuestion(
    id: 'q18',
    topicId: 'move-out-inspection',
    category: LegalCategory.securityDeposits,
    question:
        'Which item is MOST likely considered normal wear and tear rather than chargeable damage?',
    options: [
      'A large hole punched in a bedroom wall.',
      'Minor scuffs on hallway paint after two years of ordinary living.',
      'A shattered bathroom mirror caused by a dropped object.',
      'Unauthorized bright-red paint on living room walls.',
    ],
    correctIndex: 1,
    explanation:
        'Gradual scuffs and light aging from everyday living are normal wear and tear, not tenant-caused damage.',
  ),
  QuizQuestion(
    id: 'q19',
    topicId: 'rent-receipts',
    category: LegalCategory.rentAndIncreases,
    question:
        'Which details make a bank transfer or UPI rent payment record easiest to verify later?',
    options: [
      'Sending money with a blank note.',
      'Adding the rental month, unit address, and tenant name in the payment remark.',
      'Splitting payments across random third-party accounts.',
      'Deleting transaction screenshots every month.',
    ],
    correctIndex: 1,
    explanation:
        'A clear remark links each transaction ID directly to the month and apartment covered.',
  ),
  QuizQuestion(
    id: 'q20',
    topicId: 'rent-receipts',
    category: LegalCategory.rentAndIncreases,
    question:
        'What is a grace period in a rental agreement?',
    options: [
      'A free month of rent every year.',
      'A short window after the due date (often 3–5 days) before a late fee can be charged.',
      'The landlord’s right to enter without notice.',
      'A penalty for paying rent early.',
    ],
    correctIndex: 1,
    explanation:
        'Checking your grace period prevents surprise late fees when bank transfers take an extra day to clear.',
  ),
  QuizQuestion(
    id: 'q21',
    topicId: 'rent-increases',
    category: LegalCategory.rentAndIncreases,
    question:
        'For a month-to-month tenancy or renewal, what do landlords generally owe before raising the rent?',
    options: [
      'Advance written notice (commonly 30–60 days depending on local law).',
      'No notice at all.',
      'A verbal comment after the new month begins.',
      'Retroactive billing for the previous year.',
    ],
    correctIndex: 0,
    explanation:
        'Advance written notice gives tenants time to budget, negotiate, or give move-out notice instead.',
  ),
  QuizQuestion(
    id: 'q22',
    topicId: 'rent-increases',
    category: LegalCategory.rentAndIncreases,
    question:
        'A landlord hikes rent sharply right after you report a dangerous wiring fault in writing. What concern does this raise?',
    options: [
      'Standard preventive maintenance.',
      'Potential unlawful retaliation for asserting tenant rights.',
      'Automatic lease extension.',
      'Normal wear and tear.',
    ],
    correctIndex: 1,
    explanation:
        'Retaliatory rent increases or threats aimed at punishing tenants for safety complaints are widely restricted.',
  ),
  QuizQuestion(
    id: 'q23',
    topicId: 'habitability-repairs',
    category: LegalCategory.repairsAndPrivacy,
    question:
        'Which issue falls squarely under a landlord’s habitability and essential-repair duty?',
    options: [
      'Choosing new decorative throw pillows.',
      'Fixing a burst main water pipe or non-working exterior door lock.',
      'Buying groceries for the tenant.',
      'Cleaning the tenant’s personal dishes.',
    ],
    correctIndex: 1,
    explanation:
        'Essential utilities, safe plumbing, electrical systems, and secure locks are core habitability obligations.',
  ),
  QuizQuestion(
    id: 'q24',
    topicId: 'habitability-repairs',
    category: LegalCategory.repairsAndPrivacy,
    question:
        'What should you do if you notice a slow water leak under the kitchen sink?',
    options: [
      'Ignore it until you move out.',
      'Report it promptly in writing with photos so it can be repaired before causing major damage.',
      'Pour concrete into the cabinet.',
      'Cancel your rent payments without telling the landlord.',
    ],
    correctIndex: 1,
    explanation:
        'Early written reporting helps limit damage and protects you from blame for delayed notification.',
  ),
  QuizQuestion(
    id: 'q25',
    topicId: 'landlord-entry-privacy',
    category: LegalCategory.repairsAndPrivacy,
    question:
        'What does the tenant’s right to "quiet enjoyment" protect?',
    options: [
      'The right to live peacefully without unannounced landlord drop-ins or harassment.',
      'The right to make unlimited noise at 3 AM.',
      'The right to stop paying agreed rent.',
      'The right to ignore all repair access requests permanently.',
    ],
    correctIndex: 0,
    explanation:
        'Quiet enjoyment protects your privacy and peaceful possession of the rented home.',
  ),
  QuizQuestion(
    id: 'q26',
    topicId: 'landlord-entry-privacy',
    category: LegalCategory.repairsAndPrivacy,
    question:
        'If a proposed routine inspection time conflicts with your work schedule, what is the best response?',
    options: [
      'Change the locks without telling anyone.',
      'Politely reply in writing proposing an alternate daytime window.',
      'Refuse all entry permanently.',
      'Ignore all messages from the landlord.',
    ],
    correctIndex: 1,
    explanation:
        'Polite written rescheduling documents cooperation while preserving your privacy boundary.',
  ),
  QuizQuestion(
    id: 'q27',
    topicId: 'termination-notice',
    category: LegalCategory.noticeAndEviction,
    question:
        'Why is it important to send your move-out notice in writing through an agreed channel?',
    options: [
      'It creates verifiable proof of the exact date notice was given.',
      'Written notices are invalid in tenancy law.',
      'It cancels your utility accounts automatically.',
      'It allows staying for free after the move-out date.',
    ],
    correctIndex: 0,
    explanation:
        'Written notice with a timestamp prevents disputes over whether notice met the contract deadline.',
  ),
  QuizQuestion(
    id: 'q28',
    topicId: 'termination-notice',
    category: LegalCategory.noticeAndEviction,
    question:
        'On handover day when moving out, what should you collect after returning all keys and remotes?',
    options: [
      'Nothing—just leave keys with a stranger.',
      'A signed or written key-return receipt stating the exact handover date.',
      'A blank check from the landlord.',
      'An unsigned verbal promise.',
    ],
    correctIndex: 1,
    explanation:
        'A key-handover receipt proves when your occupancy ended and starts any deposit-refund timeline.',
  ),
  QuizQuestion(
    id: 'q29',
    topicId: 'eviction-protections',
    category: LegalCategory.noticeAndEviction,
    question:
        'What is a "Cure or Quit" notice?',
    options: [
      'An immediate police lockout order.',
      'A formal written notice giving a set period to fix a lease violation or vacate.',
      'A receipt proving your security deposit was refunded.',
      'A landlord’s permission to sublet the unit.',
    ],
    correctIndex: 1,
    explanation:
        'A cure-or-quit notice is a preliminary warning giving you a chance to resolve the issue before any court filing.',
  ),
  QuizQuestion(
    id: 'q30',
    topicId: 'eviction-protections',
    category: LegalCategory.noticeAndEviction,
    question:
        'What should you do if you ever receive a formal court summons regarding your tenancy?',
    options: [
      'Ignore it and hope it disappears.',
      'Read it carefully, attend the hearing on time, and contact local legal aid if needed.',
      'Throw away all rent receipts and messages.',
      'Cut off the building utilities in protest.',
    ],
    correctIndex: 1,
    explanation:
        'Ignoring a summons can result in a default judgment; attending with your written records protects your rights.',
  ),
];

/// Quick-reference glossary terms and legal concepts.
const List<QuickReferenceItem> kQuickReferences = [
  QuickReferenceItem(
    id: 'ref-wear-tear',
    term: 'Normal Wear and Tear',
    category: LegalCategory.securityDeposits,
    plainMeaning:
        'Expected, gradual deterioration from ordinary everyday living (minor scuffs, slight paint fading, loose hinges).',
    keyTakeaway:
        'Landlords cannot deduct normal wear and tear from your security deposit—only actual damage beyond normal use.',
  ),
  QuickReferenceItem(
    id: 'ref-habitability',
    term: 'Implied Warranty of Habitability',
    category: LegalCategory.repairsAndPrivacy,
    plainMeaning:
        'Basic legal requirement that a rented home stays safe, weatherproof, and equipped with working water, power, plumbing, and locks.',
    keyTakeaway:
        'Report essential repair failures in writing promptly to trigger the landlord’s repair duty.',
  ),
  QuickReferenceItem(
    id: 'ref-quiet-enjoyment',
    term: 'Quiet Enjoyment',
    category: LegalCategory.repairsAndPrivacy,
    plainMeaning:
        'A tenant’s right to live peacefully in the rented home without unannounced landlord drop-ins, harassment, or interference.',
    keyTakeaway:
        'Routine entries require reasonable advance notice; only emergencies justify immediate entry.',
  ),
  QuickReferenceItem(
    id: 'ref-cure-or-quit',
    term: 'Cure or Quit Notice',
    category: LegalCategory.noticeAndEviction,
    plainMeaning:
        'A formal written notice giving a tenant a set number of days to fix a lease violation (e.g., pay overdue rent) or move out.',
    keyTakeaway:
        'It is a preliminary notice, not an eviction order—timely payment or cure resolves the issue.',
  ),
  QuickReferenceItem(
    id: 'ref-notice-to-vacate',
    term: 'Notice to Vacate',
    category: LegalCategory.noticeAndEviction,
    plainMeaning:
        'Written communication from tenant or landlord stating the exact date the tenancy will end, served within the contract window.',
    keyTakeaway:
        'Always send notice in writing with proof of delivery and keep a dated copy.',
  ),
  QuickReferenceItem(
    id: 'ref-itemization',
    term: 'Itemized Deposit Statement',
    category: LegalCategory.securityDeposits,
    plainMeaning:
        'A written breakdown listing each deduction taken from a security deposit along with reasons and repair costs.',
    keyTakeaway:
        'Vague lump-sum deductions without itemization or receipts can often be challenged.',
  ),
  QuickReferenceItem(
    id: 'ref-sublet-assign',
    term: 'Subletting vs. Assignment',
    category: LegalCategory.leaseAndAgreements,
    plainMeaning:
        'Subletting transfers part of your lease term while you remain responsible; assignment transfers the entire remaining lease.',
    keyTakeaway:
        'Check your lease before bringing in a replacement tenant and obtain written landlord consent.',
  ),
  QuickReferenceItem(
    id: 'ref-joint-several',
    term: 'Joint and Several Liability',
    category: LegalCategory.leaseAndAgreements,
    plainMeaning:
        'When co-tenants sign one shared lease, each roommate can legally be held responsible for the full rent if another defaults.',
    keyTakeaway:
        'Have a clear roommate agreement in writing covering rent shares, utilities, and move-out replacement.',
  ),
  QuickReferenceItem(
    id: 'ref-retaliation',
    term: 'Retaliatory Conduct',
    category: LegalCategory.noticeAndEviction,
    plainMeaning:
        'Punishing a tenant (through sudden eviction notices, rent hikes, or reduced services) for reporting unsafe conditions or asserting rights.',
    keyTakeaway:
        'Keep dated copies of repair requests and inspections—they help prove improper retaliation.',
  ),
  QuickReferenceItem(
    id: 'ref-rent-receipt',
    term: 'Proof of Rent Payment',
    category: LegalCategory.rentAndIncreases,
    plainMeaning:
        'Bank transfer confirmations, UPI references, or signed paper receipts verifying when and how much rent was paid.',
    keyTakeaway:
        'Never pay recurring rent in cash without receiving a signed, dated receipt.',
  ),
  QuickReferenceItem(
    id: 'ref-holdover',
    term: 'Holdover Tenancy',
    category: LegalCategory.rentAndIncreases,
    plainMeaning:
        'Remaining in a rental unit after the lease term ends without signing a renewal—often converting to month-to-month or triggering extra fees.',
    keyTakeaway:
        'Confirm renewal or move-out plans in writing well before the lease expiration date.',
  ),
  QuickReferenceItem(
    id: 'ref-lock-in',
    term: 'Lock-In Clause',
    category: LegalCategory.leaseAndAgreements,
    plainMeaning:
        'A fixed period during which neither party may terminate early without paying the specified exit penalty or remaining rent.',
    keyTakeaway:
        'Negotiate realistic lock-in lengths and verify notice requirements after the lock-in ends.',
  ),
];

/// Interactive tenant checklist persisted locally in Saved -> Checklist.
const List<LeaseChecklistItem> kMoveInChecklist = [
  LeaseChecklistItem(
    id: 'chk-signed-copy',
    stage: 'Move-In',
    title: 'Keep a fully signed & dated lease copy',
    detail: 'Confirm both landlord and tenant signatures plus any repair addenda.',
  ),
  LeaseChecklistItem(
    id: 'chk-photos',
    stage: 'Move-In',
    title: 'Capture timestamped room & appliance photos',
    detail: 'Document walls, floors, plumbing, locks, and existing scratches before moving furniture.',
  ),
  LeaseChecklistItem(
    id: 'chk-deposit-receipt',
    stage: 'Move-In',
    title: 'Save refundable security deposit receipt',
    detail: 'Verify the receipt states the exact deposit amount and refund terms.',
  ),
  LeaseChecklistItem(
    id: 'chk-meters',
    stage: 'Move-In',
    title: 'Record initial water, gas & electricity meter readings',
    detail: 'Avoid paying for prior occupant utility consumption.',
  ),
  LeaseChecklistItem(
    id: 'chk-rent-proof',
    stage: 'Monthly',
    title: 'Archive monthly rent payment confirmations',
    detail: 'Add month and unit notes to transfers or request signed cash receipts.',
  ),
  LeaseChecklistItem(
    id: 'chk-repair-log',
    stage: 'Monthly',
    title: 'Submit maintenance requests in writing',
    detail: 'Attach clear photos and keep dates of every response.',
  ),
  LeaseChecklistItem(
    id: 'chk-notice-reminder',
    stage: 'Move-Out',
    title: 'Send written move-out notice within lease deadline',
    detail: 'Check whether 30 or 60 days advance notice is required.',
  ),
  LeaseChecklistItem(
    id: 'chk-key-receipt',
    stage: 'Move-Out',
    title: 'Get a signed key handover & forwarding confirmation',
    detail: 'Complete final walkthrough photos and share your deposit return address in writing.',
  ),
];

/// Interactive moving-out checklist persisted locally in Saved -> Checklist.
const List<LeaseChecklistItem> kMovingOutChecklist = [
  LeaseChecklistItem(
    id: 'mo-chk-written-notice',
    stage: 'Notice',
    title: 'Send written move-out notice on time',
    detail: 'Confirm delivery within your lease’s 30- or 60-day notice window.',
  ),
  LeaseChecklistItem(
    id: 'mo-chk-clean-unit',
    stage: 'Inspection',
    title: 'Clean rooms, kitchen & bathrooms',
    detail: 'Remove personal belongings and trash before the final walkthrough.',
  ),
  LeaseChecklistItem(
    id: 'mo-chk-final-photos',
    stage: 'Inspection',
    title: 'Take final move-out photos & video',
    detail: 'Document walls, floors, and appliances to protect your deposit.',
  ),
  LeaseChecklistItem(
    id: 'mo-chk-utilities',
    stage: 'Final Bills',
    title: 'Record final meter readings & close utilities',
    detail: 'Capture water, gas, and electricity readings and settle final bills.',
  ),
  LeaseChecklistItem(
    id: 'mo-chk-keys',
    stage: 'Handover',
    title: 'Return all keys, cards & remotes with receipt',
    detail: 'Get a signed or messaged handover acknowledgment with the date.',
  ),
  LeaseChecklistItem(
    id: 'mo-chk-deposit-followup',
    stage: 'Refund',
    title: 'Share forwarding address & track deposit refund',
    detail: 'Provide bank details in writing and request itemized proof for any deductions.',
  ),
];
