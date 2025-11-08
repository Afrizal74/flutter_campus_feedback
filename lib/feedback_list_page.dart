import 'package:flutter/material.dart';
import 'model/feedback_item.dart';
import 'feedback_service.dart';
import 'feedback_detail_page.dart';

class FeedbackListPage extends StatefulWidget {
  final List<FeedbackItem> listData;

  const FeedbackListPage({super.key, this.listData = const []});

  @override
  _FeedbackListPageState createState() => _FeedbackListPageState();
}

class _FeedbackListPageState extends State<FeedbackListPage> {
  late List<FeedbackItem> _currentList;

  @override
  void initState() {
    super.initState();

    _currentList = widget.listData;
  }

  void _refreshFeedbackList() {
    setState(() {
      _currentList = FeedbackService().getAllFeedback();
    });
  }

  Widget _getFeedbackIcon(String jenisFeedback) {
    Color iconColor;
    switch (jenisFeedback) {
      case 'Apresiasi':
        iconColor = Colors.green;
        break;
      case 'Saran':
        iconColor = Colors.amber;
        break;
      case 'Keluhan':
        iconColor = Colors.red;
        break;
      default:
        iconColor = Colors.grey;
    }
    return Icon(Icons.circle, color: iconColor, size: 20);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Feedback'),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontFamily: 'Poppins',
          fontSize: 20,
        ),
        backgroundColor: Colors.indigo,
      ),

      body: (_currentList.isEmpty)
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Belum Ada Data Feedback',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey,
                      fontFamily: 'Poppins1',
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: _currentList.length,
              itemBuilder: (BuildContext context, int index) {
                final FeedbackItem item = _currentList[index];

                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 6.0),
                  child: ListTile(
                    leading: _getFeedbackIcon(item.jenisFeedback),
                    title: Text(
                      item.nama,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(item.fakultas),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Nilai:'),
                        Text(
                          item.nilaiKepuasan.round().toString(),
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
                    ),
                    isThreeLine: true,
                    onTap: () {
                      // 6. Navigation to Detail Page
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FeedbackDetailPage(
                            item: item,
                            onFeedbackDeleted: _refreshFeedbackList,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
