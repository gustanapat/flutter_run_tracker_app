import 'package:flutter_run_tracker_app/views/add_run_ui.dart';
import 'package:material_ui/material_ui.dart';

class ShowAllRunUi extends StatefulWidget {
  const ShowAllRunUi({super.key});

  @override
  State<ShowAllRunUi> createState() => _ShowAllRunUiState();
}

class _ShowAllRunUiState extends State<ShowAllRunUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF090359),
        title: const Text(
          'Run Tracker',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // เปิดไปหน้า AddRunUi แบบย้อนกลับได้
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) => const AddRunUi(),
            ),
          );
        },
        backgroundColor: const Color(0xFF090359),
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: Center(
          child: Column(
        children: [
          SizedBox(height: 16),
          Image.asset(
            'assets/icon/run.png',
            width: MediaQuery.of(context).size.width * 0.4,
            height: MediaQuery.of(context).size.width * 0.4,
            fit: BoxFit.cover,
          ),
          Text(
            'วิ่งกันเถอะ',
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.width * 0.070,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
        ],
      )),
    );
  }
}
