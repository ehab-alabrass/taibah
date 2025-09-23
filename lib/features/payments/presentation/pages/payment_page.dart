import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taibah/features/payments/data/data_sources/remote/payment_remote_data_source.dart';
import 'package:taibah/features/payments/data/repositories/payment_repository_impl.dart';
import 'package:taibah/features/payments/domain/use_cases/pay_use_case.dart';
import 'package:taibah/features/payments/presentation/manager/blocs/pay/pay_bloc.dart';

class PaymentPage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
  return _PaymentPage();
  }

}
class _PaymentPage extends State<PaymentPage>{
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(),
     body: SizedBox.expand(
       child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         crossAxisAlignment: CrossAxisAlignment.center,
         children: [
           BlocProvider(create: (_){
             return PayBloc(useCase: PayUseCase(repository: PaymentRepositoryImpl(remoteDataSource:
             PaymentRemoteDataSourceWithDio(dio: Dio()))));
           },
           child: BlocConsumer<PayBloc,PayState>(builder: (context,state){
             return MaterialButton(
               onPressed: (){
                 context.read<PayBloc>().add(Pay(amount: 50, currency: 'USD',requestID: 1));
               },
               color: Colors.green,
               child: (state is PayLoading)?CircularProgressIndicator(color: Colors.white,):
               Text('دفع',style: TextStyle(color: Colors.white),),);

           }, listener: (context,state){}),
           ),

       ],),
     ),

   );
  }

}