import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slider_provider/silder_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        centerTitle: true,
        title: Text('Slider'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Consumer(
            builder: (context, ref, child) {
             final slider= ref.watch(sliderProvider.select((state)=>state.showPassword));
            
            return InkWell(
              onTap: (){
                final StateProvider = ref.read(sliderProvider.notifier);
              StateProvider.state = StateProvider.state.copyWith(showPassword: !slider);
              },
              child: SizedBox(
                height: 200,
                width: 200,
                child: slider ? Icon(Icons.remove_red_eye): Icon(Icons.image) ,
              ),
            );
            }
          ),
          Consumer(
            builder: (context, ref, child) {
              final slider= ref.watch(sliderProvider.select((state)=>state.slider));
          
            
            return Container(
              height: 200,
              width: 200,
              color:  Colors.red.withOpacity(slider),
            );
            }
          ),
          Consumer(
            builder: (context, ref, child) {
              final slider= ref.watch(sliderProvider.select((state)=>state.slider));
            
            return Slider(value: slider, onChanged: (value){
              final stateProvider = ref.read(sliderProvider.notifier);
              stateProvider.state = stateProvider.state.copyWith(slider: value);

            });
            }
          ),
         
        ],
      ),
    );
  }
}