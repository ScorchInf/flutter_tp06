import 'package:flutter/material.dart';
import 'package:projektp6/widget/customnavbar.dart';

class Midtestpage extends StatefulWidget {
  const Midtestpage({super.key});

  @override
  State<Midtestpage> createState() => _MidtestpageState();
}

class _MidtestpageState extends State<Midtestpage> {
  final kontrol=List.generate(5, (_) => TextEditingController());
  String hasil = '';

  @override

  void dispose(){
    for(final k in kontrol){
      k.dispose();
    }
    super.dispose();
  }

  void urutkan(){
    List<int> data=kontrol.map((k) => int.tryParse(k.text.trim())?? 0).toList();
    String teks = 'Data Awal: ${data.join(', ')}\n';

    int start = 0;
    int end = data.length-1;
    bool swapped= true;
    int langkah = 1;

    while(swapped){
      swapped=false;
      for(int i = start; i < end;i++){
        if(data[i] > data[i +1]){
          int temp = data[i];
          data[i] = data [i+1];
          data[i+1] = temp;
          swapped = true;
          teks += '${langkah++}.R -> ${data.join(', ')}\n';
        }
      }
      if(!swapped)break;
      swapped= false;
      end--;
      for(int i = end -1; i >= start; i--){
        if(data[i] > data[i +1]){
          int temp = data[i];
          data[i] = data [i+1];
          data[i+1] = temp;
          swapped = true;
          teks += '${langkah++}.L -> ${data.join(', ')}\n';
        }
      }
      start++;
    }
    setState(() {
      hasil = '$teks\n Data Akhir: ${data.join(', ')}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mid Test"),centerTitle: true,),
      bottomNavigationBar: const Customnavbar(selectedIndex: 1),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text("Teori Singkat Cocktail Sort", style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
          const SizedBox(height: 6,),
          const Text("Cocktai Sort Menyisir Data Dua Arah Yaitu Dari Kiri ke Kanan dan Kanan ke Kiri Hingga Tidak Ada Pertukaran"),
          const SizedBox(height: 16,),
          for (int i = 0; i<5; i++)
            TextField(
              controller: kontrol[i],
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Data ${i + 1}'),
            ),
          const SizedBox(height: 16,),
          ElevatedButton(
            onPressed: urutkan,
            child: const Text("Proses Cocktail Sort"),
          ),
          Text(hasil),
        ],
      ),
    );
  }
}
