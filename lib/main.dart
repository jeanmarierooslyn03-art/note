import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BON PRIX SHOP',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        primaryColor: Color(0xFF673AB7),
        scaffoldBackgroundColor: Color(0xFFF3E5F5),
      ),
      home: WelcomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ================ PAJ BIENVENI ================
class WelcomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Color(0xFF673AB7), Color(0xFFE91E63)],
          ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 15)],
                  ),
                  child: Center(
                    child: Text('BP', style: TextStyle(color: Color(0xFF673AB7), fontWeight: FontWeight.bold, fontSize: 50)),
                  ),
                ),
                SizedBox(height: 30),
                Text(
                  'BON PRIX SHOP',
                  style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 2),
                ),
                Text('Chwazi kalite, Chwazi pri', style: TextStyle(color: Colors.white70, fontSize: 16)),
                SizedBox(height: 60),
                _btn(context, 'KONEKTE', Colors.white, Color(0xFF673AB7), true),
                SizedBox(height: 15),
                _btn(context, 'KREYE KONT', Colors.transparent, Colors.white, false),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _btn(BuildContext context, String t, Color b, Color c, bool isLogin) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: b,
          foregroundColor: c,
          side: b == Colors.transparent ? BorderSide(color: Colors.white) : null,
          padding: EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage(isLogin: isLogin))),
        child: Text(t, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    );
  }
}

// ================ PAJ KONEKSYON ================
class LoginPage extends StatefulWidget {
  final bool isLogin;
  LoginPage({required this.isLogin});
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nomController = TextEditingController();
  bool isLoading = false;

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => isLoading = true);
      final prefs = await SharedPreferences.getInstance();
      
      if (widget.isLogin) {
        String? sEmail = prefs.getString('user_email');
        String? sPass = prefs.getString('user_password');
        
        if (sEmail == _emailController.text && sPass == _passwordController.text) {
          await prefs.setString('active_email', _emailController.text);
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomePage()));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Imèl oswa modpas pa bon!'), backgroundColor: Colors.red));
        }
      } else {
        await prefs.setString('user_email', _emailController.text);
        await prefs.setString('user_password', _passwordController.text);
        await prefs.setString('user_name', _nomController.text);
        await prefs.setString('active_email', _emailController.text);
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomePage()));
      }
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xFF673AB7), title: Text(widget.isLogin ? 'Login' : 'Enskripsyon')),
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                if (!widget.isLogin) TextFormField(controller: _nomController, decoration: InputDecoration(labelText: 'Non konplè', prefixIcon: Icon(Icons.person))),
                TextFormField(controller: _emailController, decoration: InputDecoration(labelText: 'Imèl', prefixIcon: Icon(Icons.email))),
                TextFormField(controller: _passwordController, decoration: InputDecoration(labelText: 'Modpas', prefixIcon: Icon(Icons.lock)), obscureText: true),
                SizedBox(height: 40),
                ElevatedButton(
                  onPressed: isLoading ? null : _submit,
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFE91E63), minimumSize: Size(double.infinity, 55), shape: StadiumBorder()),
                  child: isLoading ? CircularProgressIndicator(color: Colors.white) : Text('KONTINYE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================ PAJ AKEY ================
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _idx = 0; // 0 vle di "Paj Akey"
  String _name = 'Kliyan';

  @override
  void initState() {
    super.initState();
    _initUser();
  }

  _initUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _name = prefs.getString('user_name') ?? 'Kliyan');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BP SHOP'), backgroundColor: Color(0xFF673AB7),
        actions: [
          IconButton(icon: Icon(Icons.shopping_bag_outlined), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => CartPage())))
        ],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF673AB7)),
              accountName: Text(_name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              accountEmail: Text("Kliyan VIP"),
              currentAccountPicture: CircleAvatar(backgroundColor: Colors.white, child: Text(_name[0], style: TextStyle(fontSize: 24, color: Color(0xFF673AB7)))),
            ),
            ListTile(leading: Icon(Icons.home), title: Text('Akey'), onTap: () => setState(() { _idx = 0; Navigator.pop(context); })),
            ListTile(leading: Icon(Icons.laptop), title: Text('Elektwonik'), onTap: () => setState(() { _idx = 1; Navigator.pop(context); })),
            ListTile(leading: Icon(Icons.checkroom), title: Text('Koleksyon Rad'), onTap: () => setState(() { _idx = 2; Navigator.pop(context); })),
            Spacer(),
            ListTile(leading: Icon(Icons.logout, color: Colors.red), title: Text('Dekonekte'), onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => WelcomePage()))),
          ],
        ),
      ),
      body: _getBody(),
    );
  }

  Widget _getBody() {
    if (_idx == 1) return ProductList(cat: 'E');
    if (_idx == 2) return ProductList(cat: 'R');
    
    // Mesaj k ap parèt lè itilizatè a fèk konekte
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.touch_app, size: 80, color: Color(0xFFE91E63)),
          SizedBox(height: 20),
          Text(
            'Byenvini, $_name!',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF673AB7)),
          ),
          SizedBox(height: 10),
          Text(
            'Tanpri chwazi yon opsyon nan meni an',
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

// ================ LIST PWODWI ================
class ProductList extends StatelessWidget {
  final String cat;
  ProductList({required this.cat});

  final List items = [
    {'n': 'Laptop Pro', 'p': '45000 HTG', 'i': 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=400'},
    {'n': 'Smartphone Z', 'p': '18500 HTG', 'i': 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400'},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(15),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 15, mainAxisSpacing: 15),
      itemCount: items.length,
      itemBuilder: (context, i) => Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 4,
        child: Column(
          children: [
            Expanded(child: ClipRRect(borderRadius: BorderRadius.vertical(top: Radius.circular(20)), child: Image.network(items[i]['i'], fit: BoxFit.cover, width: double.infinity))),
            Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                children: [
                  Text(items[i]['n'], style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(items[i]['p'], style: TextStyle(color: Color(0xFFE91E63), fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => _add(context, items[i]),
                    style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF673AB7), foregroundColor: Colors.white, shape: StadiumBorder()),
                    child: Text('Add'),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  void _add(BuildContext context, Map item) async {
    final prefs = await SharedPreferences.getInstance();
    String email = prefs.getString('active_email') ?? 'guest';
    String key = 'cart_$email';
    List<String> cart = prefs.getStringList(key) ?? [];
    cart.add("${item['n']}|${item['p']}|${item['i']}");
    await prefs.setStringList(key, cart);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Ajoute nan panyen ou!'), backgroundColor: Colors.green, duration: Duration(milliseconds: 800)));
  }
}

// ================ PAJ PANYEN ================
class CartPage extends StatefulWidget {
  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<String> items = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  _load() async {
    final prefs = await SharedPreferences.getInstance();
    String email = prefs.getString('active_email') ?? 'guest';
    setState(() => items = prefs.getStringList('cart_$email') ?? []);
  }

  _remove(int i) async {
    final prefs = await SharedPreferences.getInstance();
    String email = prefs.getString('active_email') ?? 'guest';
    items.removeAt(i);
    await prefs.setStringList('cart_$email', items);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Panyen Mwen"), backgroundColor: Color(0xFF673AB7)),
      body: items.isEmpty
          ? Center(child: Text("Panyen ou vid pou kounye a!", style: TextStyle(color: Colors.grey)))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, i) {
                var d = items[i].split('|');
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  child: ListTile(
                    leading: Image.network(d[2], width: 50, height: 50, fit: BoxFit.cover),
                    title: Text(d[0], style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(d[1], style: TextStyle(color: Color(0xFFE91E63))),
                    trailing: IconButton(icon: Icon(Icons.delete_outline, color: Colors.red), onPressed: () => _remove(i)),
                  ),
                );
              },
            ),
    );
  }
}