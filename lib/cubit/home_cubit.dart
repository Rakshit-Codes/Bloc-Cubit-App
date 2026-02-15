import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'internet_cubit.dart';

class CubitHomePage extends StatefulWidget {
  const CubitHomePage({super.key});

  @override
  State<CubitHomePage> createState() => _CubitHomePageState();
}

class _CubitHomePageState extends State<CubitHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[200],
      appBar: AppBar(
        title: Text('Cubit Home'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        elevation: 5,
        shadowColor: Colors.black,
      ),
      body: SafeArea(
        child: Center(
          child: BlocConsumer<InternetCubit, InternetState>(
            listener: (context, state) {
              if (state == InternetState.Gained) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Internet Connected'),
                    backgroundColor: Colors.green,
                    elevation: 10,
                  ),
                );
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    Future.delayed(Duration(seconds: 2), () {
                      Navigator.of(context).pop(true);
                    });
                    return AlertDialog(
                      title: Text('Internet connected'),
                      icon: Icon(Icons.wifi),
                      iconColor: Colors.white,
                      backgroundColor: Colors.green,
                      elevation: 10,
                    );
                  },
                );
              } else if (state == InternetState.Lost) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Internet Not Connected'),
                    backgroundColor: Colors.red,
                    elevation: 10,
                  ),
                );
                
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    Future.delayed(Duration(seconds: 3), () {
                      Navigator.of(context).pop(true);
                    });
                    return AlertDialog(
                      title: Text('Internet lost'),
                      icon: Icon(Icons.wifi_off_sharp),
                      iconColor: Colors.white,
                      backgroundColor: Colors.red,
                      elevation: 10,
                    );
                  },
                );
              }
            },
            builder: (context, state) {
              if (state == InternetState.Gained) {
                return Text('Connected');
              } else if (state == InternetState.Lost) {
                return Text('Not connected');
              } else {
                return Text('Loading...');
              }
            },
          ),
        ),
      ),
    );
  }
}
