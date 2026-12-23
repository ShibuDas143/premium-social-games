
import 'package:flutter/material.dart';

void main() => runApp(const ProjectApp());

const purple = Color(0xFF241238);
const purple2 = Color(0xFF392052);
const gold = Color(0xFFD8AD50);
const bg = Color(0xFF100A18);

class ProjectApp extends StatelessWidget {
  const ProjectApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Premium Chips Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(seedColor: gold, brightness: Brightness.dark),
        useMaterial3: true,
        fontFamily: 'Roboto',
        inputDecorationTheme: InputDecorationTheme(
          filled: true, fillColor: const Color(0xFF21152E),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          hintStyle: const TextStyle(color: Colors.white54),
        ),
      ),
      home: const LoginPage(),
    );
  }
}

class AppImage extends StatelessWidget {
  final String asset;
  final double height;
  const AppImage(this.asset, {super.key, this.height = 150});
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(18),
    child: Image.asset('assets/images/$asset', height: height, width: double.infinity, fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(height: height, color: purple2, alignment: Alignment.center,
        child: const Icon(Icons.image_not_supported_outlined, color: gold, size: 38))),
  );
}

class Brand extends StatelessWidget {
  const Brand({super.key});
  @override
  Widget build(BuildContext context) => Column(children: const [
    Icon(Icons.diamond_rounded, color: gold, size: 48),
    SizedBox(height: 6),
    Text('PREMIUM SOCIAL GAMES', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.4, color: gold)),
    SizedBox(height: 3),
    Text('BENGALI • ENGLISH', style: TextStyle(fontSize: 10, color: Colors.white60, letterSpacing: 2)),
  ]);
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override State<LoginPage> createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  final id = TextEditingController(), pass = TextEditingController();
  @override Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(22), child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 460), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Brand(), const SizedBox(height: 22), const AppImage('login_design.jpg', height: 165),
        const SizedBox(height: 24), const Text('Welcome Back', textAlign: TextAlign.center, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6), const Text('Login to continue to your dashboard', textAlign: TextAlign.center, style: TextStyle(color: Colors.white60)),
        const SizedBox(height: 22), TextField(controller: id, decoration: const InputDecoration(labelText: 'Login ID / Email / Mobile', prefixIcon: Icon(Icons.person_outline))),
        const SizedBox(height: 12), TextField(controller: pass, obscureText: true, decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock_outline))),
        const SizedBox(height: 8), Align(alignment: Alignment.centerRight, child: TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgotPage())), child: const Text('Forgot Password?'))),
        const SizedBox(height: 10), GoldButton('LOGIN', onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainShell()))),
        const SizedBox(height: 10), OutlinedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateAccountPage())), child: const Text('CREATE ACCOUNT')),
        const SizedBox(height: 14), const Text('Demo prototype: authentication is not connected yet.', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.white38)),
      ]),
    )))),
  );
}

class CreateAccountPage extends StatelessWidget {
  const CreateAccountPage({super.key});
  @override Widget build(BuildContext context) => SimpleFormPage(title: 'Create Account', fields: const ['Full Name','Email Address or Mobile Number','OTP','Create Password','Confirm Password'], action: 'CREATE ACCOUNT');
}
class ForgotPage extends StatelessWidget {
  const ForgotPage({super.key});
  @override Widget build(BuildContext context) => SimpleFormPage(title: 'Forgot Password', fields: const ['Registered Mobile / Email','OTP','New Password','Confirm Password'], action: 'RESET PASSWORD');
}
class SimpleFormPage extends StatelessWidget {
  final String title, action; final List<String> fields;
  const SimpleFormPage({super.key, required this.title, required this.fields, required this.action});
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(title)), body: ListView(padding: const EdgeInsets.all(20), children: [
    const Brand(), const SizedBox(height: 22), for (final f in fields) ...[TextField(obscureText: f.toLowerCase().contains('password'), decoration: InputDecoration(labelText: f)), const SizedBox(height: 12)],
    GoldButton(action, onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Demo screen — connect backend to activate.'))))
  ]));
}

class MainShell extends StatefulWidget { const MainShell({super.key}); @override State<MainShell> createState()=>_MainShellState(); }
class _MainShellState extends State<MainShell> {
  int index=0;
  final pages = const [HomePage(), GamesPage(), WalletPage(), BonusPage(), ProfilePage()];
  @override Widget build(BuildContext context)=>Scaffold(
    appBar: AppBar(title: const Text('PREMIUM SOCIAL GAMES'), actions:[IconButton(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const HelpPage())),icon:const Icon(Icons.support_agent))]),
    body: pages[index],
    bottomNavigationBar: NavigationBar(selectedIndex:index,onDestinationSelected:(v)=>setState(()=>index=v),destinations:const [
      NavigationDestination(icon:Icon(Icons.home_outlined),label:'Home'),
      NavigationDestination(icon:Icon(Icons.sports_esports),label:'Games'),
      NavigationDestination(icon:Icon(Icons.account_balance_wallet_outlined),label:'Wallet'),
      NavigationDestination(icon:Icon(Icons.card_giftcard),label:'Bonus'),
      NavigationDestination(icon:Icon(Icons.person_outline),label:'Profile'),
    ]),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(16),children:[
    const Text('WELCOME, PLAYER',style:TextStyle(color:gold,fontWeight:FontWeight.bold,letterSpacing:1.2)),
    const SizedBox(height:12), const AppImage('home_dashboard.jpg',height:180),
    const SizedBox(height:16),
    Row(children:[Expanded(child:InfoCard(title:'ADD WALLET',value:'0 Chips',icon:Icons.add_card)),const SizedBox(width:10),Expanded(child:InfoCard(title:'WITHDRAW',value:'Demo only',icon:Icons.outbox))]),
    const SizedBox(height:10),Row(children:[Expanded(child:InfoCard(title:'BONUS',value:'View rewards',icon:Icons.card_giftcard)),const SizedBox(width:10),Expanded(child:InfoCard(title:'REFERRAL',value:'Invite friends',icon:Icons.group_add))]),
    const SizedBox(height:18),const Text('EXPLORE GAMES',style:TextStyle(fontWeight:FontWeight.bold,fontSize:17)),
    const SizedBox(height:10),const AppImage('games_lobby.jpg',height:150),
    const SizedBox(height:12),Wrap(spacing:8,runSpacing:8,children:['7 Up 7 Down','Red vs Black','Dragon vs Tiger','Andar Bahar','Jhandi Munda'].map((x)=>Chip(label:Text(x),backgroundColor:purple2)).toList()),
    const SizedBox(height:14),const Text('All points in this prototype are free demo points with no cash value.',style:TextStyle(color:Colors.white54,fontSize:11)),
  ]);
}

class GamesPage extends StatelessWidget {
  const GamesPage({super.key});
  @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(16),children:[
    const Text('GAME LOBBY',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold,color:gold)),
    const SizedBox(height:12),const AppImage('games_lobby.jpg',height:190),
    for(final g in ['7 Up 7 Down','Red vs Black','Dragon vs Tiger','Andar Bahar','Jhandi Munda'])
      Card(color:purple2,child:ListTile(leading:const Icon(Icons.videogame_asset,color:gold),title:Text(g),subtitle:const Text('Free social entertainment demo'),trailing:const Icon(Icons.chevron_right))),
  ]);
}
class WalletPage extends StatelessWidget {
  const WalletPage({super.key});
  @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(16),children:[
    const Text('WALLET CENTER',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold,color:gold)),
    const SizedBox(height:12),const AppImage('wallet_options.jpg',height:165),
    const InfoCard(title:'DEMO POINTS BALANCE',value:'0 Points',icon:Icons.account_balance_wallet),
    const SizedBox(height:12),
    ActionTile('P2P Chips Add (Demo)',Icons.people,()=>openInfo(context,'P2P Demo Request')),
    ActionTile('Official Chips Add (Demo)',Icons.verified_user,()=>openInfo(context,'Official Demo Request')),
    ActionTile('USDT Chips Add (UI Demo)',Icons.currency_exchange,()=>openInfo(context,'USDT UI Demo')),
    ActionTile('Direct Withdrawal (Demo)',Icons.outbox,()=>openInfo(context,'Withdrawal Demo')),
    ActionTile('P2P Withdrawal (Demo)',Icons.swap_horiz,()=>openInfo(context,'P2P Withdrawal Demo')),
    ActionTile('USDT Withdrawal (UI Demo)',Icons.currency_bitcoin,()=>openInfo(context,'USDT Withdrawal UI Demo')),
    ActionTile('Transaction History',Icons.history,()=>openInfo(context,'Transaction History')),
  ]);
}
class BonusPage extends StatelessWidget {
  const BonusPage({super.key});
  @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(16),children:[
    const Text('BONUS & REFER',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold,color:gold)),
    const SizedBox(height:12),const AppImage('bonus_referral.jpg',height:180),
    const InfoCard(title:'WEEKLY DEMO REWARD',value:'500 Demo Points (sample)',icon:Icons.card_giftcard),
    ActionTile('Daily Check-in',Icons.calendar_month,()=>openInfo(context,'Daily Check-in')),
    ActionTile('Level Bonus',Icons.workspace_premium,()=>openInfo(context,'Level Bonus')),
    ActionTile('Refer & Earn',Icons.share,()=>openInfo(context,'Referral demo')),
  ]);
}
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(16),children:[
    const Text('MY PROFILE',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold,color:gold)),
    const SizedBox(height:12),const AppImage('profile_level.jpg',height:180),
    const InfoCard(title:'USER ID',value:'DEMO-USER-001',icon:Icons.badge),
    const InfoCard(title:'CURRENT LEVEL',value:'Level 0',icon:Icons.stars),
    ActionTile('Account Settings',Icons.settings,()=>openInfo(context,'Account Settings')),
    ActionTile('Login & Device History',Icons.devices,()=>openInfo(context,'Device History')),
    ActionTile('Help Center',Icons.support_agent,()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const HelpPage()))),
  ]);
}
class HelpPage extends StatelessWidget {
  const HelpPage({super.key});
  @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('HELP CENTER')),body:ListView(padding:const EdgeInsets.all(16),children:[
    const AppImage('help_center.jpg',height:170),
    for(final x in ['General Appeal','Deposit Appeal','Withdrawal Appeal','User Appeal','P2P Agent Help','Forward to Admin'])
      ActionTile(x,Icons.support_agent,()=>openInfo(context,x)),
  ]));
}
class InfoCard extends StatelessWidget {
  final String title,value;final IconData icon;
  const InfoCard({super.key,required this.title,required this.value,required this.icon});
  @override Widget build(BuildContext context)=>Container(padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:purple2,borderRadius:BorderRadius.circular(16),border:Border.all(color:gold.withOpacity(.35))),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Icon(icon,color:gold),const SizedBox(height:8),Text(title,style:const TextStyle(fontSize:10,color:Colors.white60)),const SizedBox(height:4),Text(value,style:const TextStyle(fontWeight:FontWeight.bold))]));
}
class ActionTile extends StatelessWidget {
  final String title;final IconData icon;final VoidCallback onTap;
  const ActionTile(this.title,this.icon,this.onTap,{super.key});
  @override Widget build(BuildContext context)=>Card(color:purple2,child:ListTile(leading:Icon(icon,color:gold),title:Text(title),trailing:const Icon(Icons.chevron_right),onTap:onTap));
}
class GoldButton extends StatelessWidget {
  final String label;final VoidCallback onTap;
  const GoldButton(this.label,{super.key,required this.onTap});
  @override Widget build(BuildContext context)=>FilledButton(style:FilledButton.styleFrom(backgroundColor:gold,foregroundColor:bg,padding:const EdgeInsets.symmetric(vertical:16),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(14))),onPressed:onTap,child:Text(label,style:const TextStyle(fontWeight:FontWeight.w900,letterSpacing:1)));
}
void openInfo(BuildContext context,String title)=>Navigator.push(context,MaterialPageRoute(builder:(_)=>InfoPage(title:title)));
class InfoPage extends StatelessWidget {
  final String title;const InfoPage({super.key,required this.title});
  @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(title)),body:Center(child:Padding(padding:const EdgeInsets.all(24),child:Column(mainAxisSize:MainAxisSize.min,children:[const Icon(Icons.construction,color:gold,size:50),const SizedBox(height:12),Text(title,style:const TextStyle(fontSize:22,fontWeight:FontWeight.bold)),const SizedBox(height:8),const Text('This is a UI prototype screen. Connect approved backend services and permissions before enabling live operations.',textAlign:TextAlign.center,style:TextStyle(color:Colors.white60)),const SizedBox(height:18),const Text('Demo only • No real money or transferable value',style:TextStyle(color:gold,fontSize:12))]))));
}
