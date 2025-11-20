import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'model/ogrenci_model.dart';

void main() async {


  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter('uygulama');

  FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  var containsEncryptionKey = await secureStorage.containsKey(key: 'key');
  if (!containsEncryptionKey) {
    var key = Hive.generateSecureKey();
    await secureStorage.write(key: 'key', value: base64UrlEncode(key));
  }

  var encrptionKey = base64Url.decode(await secureStorage.read(key: 'key') ?? 'duran');
  var sifreliKutu = await Hive.openBox('ozel',encryptionCipher: HiveAesCipher(encrptionKey));
  await sifreliKutu.put('secret', 'Hive is Cool'); 

  await Hive.openBox('test');

  Hive.registerAdapter(OgrenciAdapter());
  Hive.registerAdapter(GozRenkAdapter());
  await Hive.openBox<Ogrenci>('ogrenciler');

  await Hive.openLazyBox<Ogrenci>('sayilar');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  void _incrementCounter() async{
    var box = Hive.box('test');
    await box.clear();
    box.add('duran');
    box.add('türkuşağı');
    box.add(true);
    box.add(123);
    //await box.addAll(['liste1', 'liste2', false, 456]);

    await box.put('tc', '12345678910');
    await box.put('tema', 'dark');
   // await box.putAll({'ad': 'Duran', 'soyad': 'Türkuşağı', 'yas': 32});

    debugPrint(box.toMap().toString());
    debugPrint(box.get('tema'));
    debugPrint(box.getAt(0));
    debugPrint(box.length.toString());
    
  }

  void _customData() async{
    var duran = Ogrenci(5, 'Duran', GozRenk.siyah);
    var kevin = Ogrenci(7, 'Kevin', GozRenk.mavi);

    var box = Hive.box<Ogrenci>('ogrenciler');

    box.add(duran);
    box.add(kevin);  
  }

  void _lazyAndEncrytedBox() async{

    var sayilar = Hive.lazyBox<int>('sayilar');
    for (var i = 0; i < 50; i++) {
      sayilar.add(i*50);
    }

    for (var i = 0; i < 50; i++) {
      debugPrint(sayilar.getAt(i*50).toString());
    }
    
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _customData,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
