import 'package:flutter/material.dart';

void main() {
  runApp(const ApTrainingApp());
}

class ApTrainingApp extends StatelessWidget {
  const ApTrainingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Accounts Payable P2P Training',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D47A1), // Professional Blue
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardScreen(),
      },
    );
  }
}

// --- Data Models ---

class Topic {
  final String title;
  final String duration;
  final String description;
  final List<String> keyLearnings;

  const Topic({
    required this.title,
    required this.duration,
    required this.description,
    required this.keyLearnings,
  });
}

class TrainingWeek {
  final int weekNumber;
  final String title;
  final String focus;
  final IconData icon;
  final List<Topic> topics;

  const TrainingWeek({
    required this.weekNumber,
    required this.title,
    required this.focus,
    required this.icon,
    required this.topics,
  });
}

// --- Training Data ---

final List<TrainingWeek> trainingData = [
  const TrainingWeek(
    weekNumber: 1,
    title: 'P2P Foundation & Procurement',
    focus: 'Understanding the end-to-end cycle, vendor management, and purchasing.',
    icon: Icons.account_tree_rounded,
    topics: [
      Topic(
        title: 'Overview of the Procure-to-Pay (P2P) Cycle',
        duration: 'Day 1',
        description: 'Introduction to how a business requests, receives, and pays for goods and services. Explains the strategic importance of Accounts Payable within the broader finance organization.',
        keyLearnings: [
          'The 6 core steps: Requisition, PO, Receipt, Invoice, Match, Payment.',
          'Cross-functional collaboration (Procurement, AP, Treasury).',
          'Impact of AP on working capital and vendor relationships.',
        ],
      ),
      Topic(
        title: 'Vendor Master Data Management',
        duration: 'Day 2',
        description: 'Properly setting up and maintaining supplier information to ensure compliance, accurate payments, and fraud prevention.',
        keyLearnings: [
          'Required documentation (W-9, W-8BEN, banking details).',
          'Vendor onboarding workflows and approvals.',
          'Fraud prevention and data validation (TIN matching).',
        ],
      ),
      Topic(
        title: 'Purchase Requisitions (PR) & Purchase Orders (PO)',
        duration: 'Day 3',
        description: 'The front end of the P2P cycle. Understanding how employees request goods and how procurement creates binding orders.',
        keyLearnings: [
          'Differences between PRs and POs.',
          'Standard POs, Blanket POs, and Contract POs.',
          'Approval hierarchies and budget checks.',
        ],
      ),
      Topic(
        title: 'Goods Receipt & Services Entry',
        duration: 'Day 4-5',
        description: 'Confirming that goods or services have been successfully delivered before payment is authorized.',
        keyLearnings: [
          'The receiving process and documentation (Packing slips).',
          'GR/IR (Goods Receipt / Invoice Receipt) clearing accounts.',
          'Handling returns, damages, and partial shipments.',
        ],
      ),
    ],
  ),
  const TrainingWeek(
    weekNumber: 2,
    title: 'Invoice Processing & Matching',
    focus: 'Capturing invoices, coding, and the critical matching processes.',
    icon: Icons.receipt_long_rounded,
    topics: [
      Topic(
        title: 'Invoice Receipt & Data Extraction',
        duration: 'Day 1',
        description: 'How invoices enter the AP system and how data is captured efficiently.',
        keyLearnings: [
          'Intake channels: Mail, Email, EDI, e-Invoicing portals.',
          'OCR (Optical Character Recognition) technology and validation.',
          'Identifying fraudulent or duplicate invoices.',
        ],
      ),
      Topic(
        title: '3-Way and 2-Way Matching',
        duration: 'Day 2-3',
        description: 'The core internal control of AP. Ensuring the company only pays for what was ordered and received.',
        keyLearnings: [
          '2-Way Match: Invoice to PO (typically for services).',
          '3-Way Match: Invoice to PO to Goods Receipt (for physical goods).',
          'Tolerances and variance thresholds.',
        ],
      ),
      Topic(
        title: 'Non-PO Invoices & GL Coding',
        duration: 'Day 4',
        description: 'Processing invoices that do not have a corresponding Purchase Order (e.g., utilities, rent, subscriptions).',
        keyLearnings: [
          'General Ledger (GL) account coding and Cost Centers.',
          'Routing for departmental approval.',
          'Delegation of Authority (DOA) matrices.',
        ],
      ),
      Topic(
        title: 'Exception Handling & Holds',
        duration: 'Day 5',
        description: 'Managing invoices that fail the matching process or lack proper approvals.',
        keyLearnings: [
          'Price and quantity discrepancies.',
          'Missing GR (Goods Receipt) workflows.',
          'Effective communication with vendors and internal buyers.',
        ],
      ),
    ],
  ),
  const TrainingWeek(
    weekNumber: 3,
    title: 'Payments & Reconciliations',
    focus: 'Executing payment runs, managing T&E, and maintaining clean vendor accounts.',
    icon: Icons.payments_rounded,
    topics: [
      Topic(
        title: 'Payment Runs & Disbursement Methods',
        duration: 'Day 1-2',
        description: 'The process of selecting approved invoices for payment and executing the funds transfer.',
        keyLearnings: [
          'Payment methods: ACH, Wire Transfer, Virtual Cards, Paper Checks.',
          'Payment terms (Net 30, Net 60) and optimizing cash flow.',
          'Preparing and approving the weekly/bi-weekly payment proposal.',
        ],
      ),
      Topic(
        title: 'Early Payment Discounts & Working Capital',
        duration: 'Day 3',
        description: 'Leveraging AP to benefit the company\'s bottom line through discounts.',
        keyLearnings: [
          'Understanding terms like 2/10 Net 30.',
          'Dynamic discounting and Supply Chain Finance.',
          'Calculating the cost/benefit of early payments.',
        ],
      ),
      Topic(
        title: 'Travel & Entertainment (T&E) Expenses',
        duration: 'Day 4',
        description: 'Managing employee expense reports and corporate credit card programs.',
        keyLearnings: [
          'T&E policy compliance and auditing.',
          'Receipt management and per diems.',
          'Corporate card reconciliations.',
        ],
      ),
      Topic(
        title: 'Vendor Statement Reconciliations',
        duration: 'Day 5',
        description: 'Ensuring the company\'s AP ledger matches the vendor\'s Accounts Receivable ledger.',
        keyLearnings: [
          'Requesting and reviewing vendor statements.',
          'Identifying missing invoices or unapplied credits.',
          'Resolving long-standing open items and disputes.',
        ],
      ),
    ],
  ),
  const TrainingWeek(
    weekNumber: 4,
    title: 'Close, Compliance & Optimization',
    focus: 'Month-end procedures, tax compliance, audits, and AP metrics.',
    icon: Icons.analytics_rounded,
    topics: [
      Topic(
        title: 'Month-End Close & AP Accruals',
        duration: 'Day 1-2',
        description: 'Critical accounting procedures to ensure expenses are recorded in the correct period.',
        keyLearnings: [
          'Cut-off procedures for invoices.',
          'Calculating and booking AP Accruals (goods received but not invoiced).',
          'Reconciling the AP Subledger to the General Ledger.',
        ],
      ),
      Topic(
        title: 'Tax & Regulatory Compliance',
        duration: 'Day 3',
        description: 'Managing tax obligations related to vendor payments.',
        keyLearnings: [
          '1099 / 1042 reporting (US) or equivalent local tax reporting.',
          'Sales & Use Tax assessments on invoices.',
          'VAT / GST input tax credits and documentation.',
        ],
      ),
      Topic(
        title: 'Internal Controls & Audit Readiness',
        duration: 'Day 4',
        description: 'Protecting the company from fraud and preparing for internal/external audits.',
        keyLearnings: [
          'Segregation of Duties (SOD).',
          'Providing documentation and samples to auditors.',
          'Common AP risks and mitigating controls.',
        ],
      ),
      Topic(
        title: 'AP Metrics, KPIs & Continuous Improvement',
        duration: 'Day 5',
        description: 'Measuring the success of the AP department and looking towards automation.',
        keyLearnings: [
          'Key KPIs: Cost per invoice, processing time, percentage of straight-through processing.',
          'Days Payable Outstanding (DPO).',
          'Identifying bottlenecks and exploring AP automation tools.',
        ],
      ),
    ],
  ),
];

// --- UI Screens ---

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Accounts Payable P2P Training'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _WelcomeBanner(),
                  const SizedBox(height: 32),
                  Text(
                    '4-Week Training Plan',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                  ),
                  const SizedBox(height: 16),
                  if (isDesktop)
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 1.5,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                      ),
                      itemCount: trainingData.length,
                      itemBuilder: (context, index) {
                        return _WeekCard(week: trainingData[index]);
                      },
                    )
                  else
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: trainingData.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        return _WeekCard(week: trainingData[index]);
                      },
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.school_rounded, color: Theme.of(context).colorScheme.primary, size: 32),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'End-to-End P2P Cycle',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Welcome to the comprehensive 4-week Accounts Payable onboarding and training plan. This guide covers every stage of the Procure-to-Pay cycle, from initial requisition to final month-end close. Select a week below to begin.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimaryContainer.withOpacity(0.8),
                  height: 1.5,
                ),
          ),
        ],
      ),
    );
  }
}

class _WeekCard extends StatelessWidget {
  final TrainingWeek week;

  const _WeekCard({required this.week});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => WeekDetailScreen(week: week),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: Theme.of(context).colorScheme.primary,
                width: 6,
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(week.icon, color: Theme.of(context).colorScheme.primary),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Week ${week.weekNumber}',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        Text(
                          week.title,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Text(
                  week.focus,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[700],
                        height: 1.4,
                      ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'View Modules',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(Icons.arrow_forward_rounded, size: 16, color: Theme.of(context).colorScheme.primary),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WeekDetailScreen extends StatelessWidget {
  final TrainingWeek week;

  const WeekDetailScreen({super.key, required this.week});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text('Week ${week.weekNumber}'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                Text(
                  week.title,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  week.focus,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                ),
                const SizedBox(height: 24),
                ...week.topics.map((topic) => _TopicTile(topic: topic)).toList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TopicTile extends StatelessWidget {
  final Topic topic;

  const _TopicTile({required this.topic});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        title: Text(
          topic.title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Row(
            children: [
              Icon(Icons.calendar_today_rounded, size: 14, color: Colors.grey[600]),
              const SizedBox(width: 6),
              Text(
                topic.duration,
                style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
        childrenPadding: const EdgeInsets.all(20),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            topic.description,
            style: const TextStyle(fontSize: 15, height: 1.5),
          ),
          const SizedBox(height: 16),
          Text(
            'Key Learning Points:',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 8),
          ...topic.keyLearnings.map(
            (point) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('• ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Expanded(
                    child: Text(
                      point,
                      style: const TextStyle(fontSize: 14, height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
