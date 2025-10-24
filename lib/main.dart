// main.dart
// Single-file Flutter demo banking app with good UI and navigation.
// Replace the default main.dart in a new Flutter project with this file.

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(BankingApp());
}

class BankingApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ABC Bank',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFF6F8FB),
        primarySwatch: Colors.indigo,
        textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
      ),
      home: MainScaffold(),
      routes: {
        '/transfer': (_) => TransferScreen(),
        '/transactions': (_) => TransactionsScreen(),
        '/profile': (_) => ProfileScreen(),
      },
    );
  }
}

class MainScaffold extends StatefulWidget {
  @override
  _MainScaffoldState createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;
  final _screens = [HomeScreen(), AccountsScreen(), CardsScreen(), MoreScreen()];

  void _onTap(int idx) => setState(() => _selectedIndex = idx);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,
        title: Text('Nimbus Bank', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none),
            onPressed: () {},
          )
        ],
      ),
      drawer: AppDrawer(),
      body: SafeArea(child: _screens[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTap,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey[600],
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance), label: 'Accounts'),
          BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: 'Cards'),
          BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: 'More'),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/transfer'),
        label: Text('Transfer'),
        icon: Icon(Icons.arrow_upward),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}

class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text('Dharanish DJ'),
            accountEmail: Text('dharanish@example.com'),
            currentAccountPicture: CircleAvatar(child: Text('D')),
            decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.indigo, Colors.indigoAccent])),
          ),
          ListTile(leading: Icon(Icons.person), title: Text('Profile'), onTap: () => Navigator.pushNamed(context, '/profile')),
          ListTile(leading: Icon(Icons.receipt_long), title: Text('Transactions'), onTap: () => Navigator.pushNamed(context, '/transactions')),
          ListTile(leading: Icon(Icons.help_outline), title: Text('Help & Support'), onTap: () {}),
          Spacer(),
          ListTile(leading: Icon(Icons.logout), title: Text('Logout'), onTap: () {}),
        ],
      ),
    );
  }
}

// --------------------------- Home Screen ---------------------------
class HomeScreen extends StatelessWidget {
  final accounts = [
    {'name': 'Savings', 'balance': 12450.75},
    {'name': 'Checking', 'balance': 2540.50},
  ];

  final recent = [
    {'title': 'Starbucks', 'amount': -4.50, 'time': '2h ago'},
    {'title': 'Salary', 'amount': 1500.00, 'time': '1d ago'},
    {'title': 'Electric Bill', 'amount': -74.25, 'time': '3d ago'},
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBalanceCard(context),
          SizedBox(height: 18),
          Text('Accounts', style: Theme.of(context).textTheme.titleMedium),
          SizedBox(height: 8),
          SizedBox(
            height: 120,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (c, i) => AccountCard(name: accounts[i]['name'] as String, balance: accounts[i]['balance'] as double),
              separatorBuilder: (_, __) => SizedBox(width: 12),
              itemCount: accounts.length,
            ),
          ),
          SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('Recent Activity', style: Theme.of(context).textTheme.titleMedium), TextButton(onPressed: () => Navigator.pushNamed(context, '/transactions'), child: Text('See all'))],
          ),
          ...recent.map((r) => ActivityTile(title: r['title'] as String, amount: r['amount'] as double, time: r['time'] as String)),
        ],
      ),
    );
  }

  Widget _buildBalanceCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(colors: [Colors.indigo.shade700, Colors.indigoAccent]),
        boxShadow: [BoxShadow(color: Colors.indigo.withOpacity(0.2), blurRadius: 12, offset: Offset(0, 6))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Total Balance', style: TextStyle(color: Colors.white70)),
          SizedBox(height: 8),
          Text('₹15,000.25', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _miniInfo('Income', '₹22,500')),
              Expanded(child: _miniInfo('Expenses', '₹7,500')),
            ],
          )
        ],
      ),
    );
  }

  Widget _miniInfo(String a, String b) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(a, style: TextStyle(color: Colors.white70)), SizedBox(height: 6), Text(b, style: TextStyle(color: Colors.white))]);
}

class AccountCard extends StatelessWidget {
  final String name;
  final double balance;
  const AccountCard({required this.name, required this.balance});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 6))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(name, style: TextStyle(fontWeight: FontWeight.w600)), Icon(Icons.more_horiz)]),
        SizedBox(height: 12),
        Text('₹${balance.toStringAsFixed(2)}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        ElevatedButton(onPressed: () {}, child: Text('View details'), style: ElevatedButton.styleFrom(shape: StadiumBorder(), elevation: 0))
      ]),
    );
  }
}

class ActivityTile extends StatelessWidget {
  final String title;
  final double amount;
  final String time;
  const ActivityTile({required this.title, required this.amount, required this.time});
  @override
  Widget build(BuildContext context) {
    final positive = amount >= 0;
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: CircleAvatar(child: Icon(positive ? Icons.arrow_downward : Icons.arrow_upward, size: 18)),
        title: Text(title),
        subtitle: Text(time),
        trailing: Text('${positive ? '+' : ''}₹${amount.abs().toStringAsFixed(2)}', style: TextStyle(color: positive ? Colors.green : Colors.red, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

// --------------------------- Accounts Screen ---------------------------
class AccountsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Accounts details will appear here', style: TextStyle(fontSize: 16)));
  }
}

// --------------------------- Cards Screen ---------------------------
class CardsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Cards and card controls here', style: TextStyle(fontSize: 16)));
  }
}

// --------------------------- More Screen ---------------------------
class MoreScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(padding: EdgeInsets.all(16), children: [
      ListTile(leading: Icon(Icons.send), title: Text('Payments'), subtitle: Text('Pay bills and utilities')),
      ListTile(leading: Icon(Icons.savings), title: Text('Goals'), subtitle: Text('Set savings goals')),
      ListTile(leading: Icon(Icons.lock), title: Text('Security Center'), subtitle: Text('Change PIN, manage devices')),
    ]);
  }
}

// --------------------------- Transfer Screen ---------------------------
class TransferScreen extends StatefulWidget {
  @override
  _TransferScreenState createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final _formKey = GlobalKey<FormState>();
  String _to = '';
  double _amount = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Transfer')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(decoration: InputDecoration(labelText: 'Recipient account / IFSC', border: OutlineInputBorder()), onSaved: (v) => _to = v ?? ''),
              SizedBox(height: 12),
              TextFormField(decoration: InputDecoration(labelText: 'Amount', border: OutlineInputBorder()), keyboardType: TextInputType.number, onSaved: (v) => _amount = double.tryParse(v ?? '0') ?? 0),
              SizedBox(height: 18),
              Row(children: [Expanded(child: ElevatedButton(onPressed: _submit, child: Text('Continue')))]),
            ],
          ),
        ),
      ),
    );
  }

  void _submit() {
    _formKey.currentState?.save();
    showDialog(context: context, builder: (_) => AlertDialog(title: Text('Confirm'), content: Text('Send ₹${_amount.toStringAsFixed(2)} to $_to?'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')), ElevatedButton(onPressed: () => Navigator.pop(context), child: Text('Confirm'))]));
  }
}

// --------------------------- Transactions Screen ---------------------------
class TransactionsScreen extends StatelessWidget {
  final items = List.generate(15, (i) => {'title': 'Transaction #${i + 1}', 'amount': (i % 3 == 0) ? -20.0 - i : 50.0 + i, 'date': 'Oct ${5 + i}, 2025'});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Transactions')),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (c, i) {
          final it = items[i];
          final amt = it['amount'] as double;
          return ListTile(
            leading: CircleAvatar(child: Text('${i + 1}')),
            title: Text(it['title'] as String),
            subtitle: Text(it['date'] as String),
            trailing: Text('₹${amt.toStringAsFixed(2)}', style: TextStyle(color: amt >= 0 ? Colors.green : Colors.red)),
          );
        },
      ),
    );
  }
}

// --------------------------- Profile Screen ---------------------------
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [CircleAvatar(radius: 36, child: Text('D')), SizedBox(width: 12), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Dharanish DJ', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), Text('dharanish@example.com')])]),
          SizedBox(height: 18),
          ListTile(leading: Icon(Icons.credit_card), title: Text('Manage Cards')),
          ListTile(leading: Icon(Icons.settings), title: Text('Settings')),
          ListTile(leading: Icon(Icons.security), title: Text('Security')),
        ]),
      ),
    );
  }
}


