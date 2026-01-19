import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learning/providider/crypto.dart';

class Cryptoscreen extends ConsumerStatefulWidget {
  const Cryptoscreen({super.key});

  @override
  ConsumerState<Cryptoscreen> createState() => _CryptoscreenState();
}

class _CryptoscreenState extends ConsumerState<Cryptoscreen> {
  @override
  Widget build(BuildContext context) {
    final crypto = ref.watch(socketprovider);
    return Scaffold(
        appBar: AppBar(),
        body:crypto.when(data: (data){
            return Column(
                children: [
                    Text(data["p"])

                ],
            );
        }, error: (error,stk){
            Text("errorrrr");
            

        }, loading:(){
            Center(
                child: CircularProgressIndicator(),
            );
        } )
    );


  }
}