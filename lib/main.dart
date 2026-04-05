import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'Flutter Demo Form',
      theme: ThemeData (
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const RowColumnPage(),
    );
  }
}

class RowColumnPage extends StatelessWidget{
  const RowColumnPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context){
    MediaQueryData mediaQueryData = MediaQuery.of(context);
    double screenWidth = mediaQueryData.size.width;
    double screenHeight = mediaQueryData.size.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Flutter Row Column',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepOrangeAccent,
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Container(
            child: AspectRatio(aspectRatio: 1.0,
            child: Container(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 10.0),
              padding: EdgeInsets.all(20.0),
              color: Colors.lightGreen,
              child: Center(
                child: Image.network('https://picsum.photos/200',
                  fit: BoxFit.cover,
                  width: 500,
                ),
              ),
            ),
           )
          ),
          Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 10.0),
            padding: EdgeInsets.all(20.0),
            color: Colors.lightBlue,
            child: Text('What image is that', 
              style: TextStyle(
                fontSize: 20.0,
                color: Colors.white,
              ),
            ),
          ),
            FormImage(),
        ],
      ),
    );
  }
}

class FormImage extends StatefulWidget {
  const FormImage({super.key});

  @override
  State<FormImage> createState() => _FormImageState();
}

class _FormImageState extends State<FormImage> {
  final _formKey = GlobalKey<FormState>();
  String _answer = '';
  TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Form(
        key: _formKey,
        child: Column(
          children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
               TextFormField(
                decoration: InputDecoration(
                  label: Text('Enter your Answer'),
                ),
                validator: (value)=> value!.isEmpty ? 'Please enter your answer' : null,
                onSaved: (value) => setState(() {
                _answer = value!;
                }),
               ),
                ElevatedButton(onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    _formKey.currentState!.reset();
                  }
                }, child: Text("Answer"))
              ],
            ),
          ),
          Container(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 10.0),
              padding: EdgeInsets.all(20.0),
              color: Colors.yellow[200],
              child: Text("Your answer: $_answer"))

        ],
        ),
        
      )
    );
  }
}