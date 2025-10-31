import 'package:auth/auth/auth_service.dart';
import 'package:flutter/material.dart';
import '../generated/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';


class ProfilePage extends StatefulWidget {
  final List<Locale> supportedLocales;
  final Function(Locale) onLocaleChanged;

  final double cardWidth;     
  final double cardHeight;     
  final double imageHeight;    

  const ProfilePage({
    super.key,
    required this.supportedLocales,
    required this.onLocaleChanged,
    this.cardWidth = 350,      
    this.cardHeight = 200,     
    this.imageHeight = 70,    
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final authService = AuthService();

  void logout() async {
    await authService.signOut();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final currentEmail = authService.getCurrentUserEmail();
    int _currentIndex = 0;
    final List<String> items = [
      '1', '2', '3', '4', '5', '6'
    ];

    

    Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Не удалось открыть ссылку: $url')),
      );
    }
  }

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.profile),
        actions: [
          IconButton(
            onPressed: logout,
            icon: const Icon(Icons.logout),
            tooltip: localizations.logout,
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              width: widget.cardWidth,
              child: Card(
                margin: EdgeInsets.all(8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: double.infinity, 
                      height: widget.imageHeight,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ), 
                      ),
                      child: ClipRRect( 
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                        child: Column(
                          children: List.generate(5, (rowIndex) => Row(
                            mainAxisSize: MainAxisSize.max,
                            children: List.generate(15, (colIndex) {
                              bool isEvenRow = rowIndex % 2 == 0;
                              bool isEvenCol = colIndex % 2 == 0;
                              Color color;

                              if (isEvenRow) {
                                color = isEvenCol ? const Color.fromARGB(255, 198, 255, 200) : const Color.fromARGB(255, 117, 187, 110);
                              } else {
                                color = isEvenCol ?const Color.fromARGB(255, 117, 187, 110) : const Color.fromARGB(255, 198, 255, 200);
                              }

                              return Expanded( 
                                child: Container(
                                  height: 10,
                                  color: color,
                                  margin: const EdgeInsets.all(1),
                                ),
                              );
                            }),
                          )),
                        ),
                      ),
                    ),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'User Profile',
                            style: TextStyle(
                              color: Colors.green[400],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Welcome to your profile!',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Here you can manage your account settings, view activity history and more.',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: Colors.grey),
                          ),
                          SizedBox(height: 16),
                          Row(
                            children: [
                              Icon(Icons.account_circle_rounded, color: Colors.green[400]),
                              SizedBox(width: 8),
                              Text(
                                '$currentEmail',
                                style: TextStyle(
                                  color: Colors.green[400],
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child:
            SizedBox(
              height: 600,
              width: 800, 
              child: GridView.count(
                crossAxisCount: 2,
                childAspectRatio: 1.2, 
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                padding: const EdgeInsets.all(8),
                children: List.generate(items.length, (index) {
                  final lightnessFactor = 1 - (index / (items.length - 1));
                  final color = Color.lerp(
                    Colors.lightGreen[900]!,
                    Colors.green[100]!,
                    lightnessFactor,
                  )!;
                  return Card(
                    color: color,
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Center(
                      child: Text(
                        items[index],
                        style: TextStyle(
                          fontSize: 16,
                          color: color.computeLuminance() < 0.5 ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            ),
            BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (int index) {
                setState(() {
                  _currentIndex = index;
                });
                if (index == 0) {
                  _launchURL('https://web.telegram.org/k/'); 
                } else if (index == 1) {
                  _launchURL('https://www.youtube.com/');          
                } else if (index == 2) {
                  _launchURL('https://www.aviasales.ru/');          
                }
              },
              items: const <BottomNavigationBarItem>[
                BottomNavigationBarItem(icon: Icon(Icons.telegram), label: 'Telegram'),
                BottomNavigationBarItem(icon: Icon(Icons.youtube_searched_for_sharp), label: 'Youtube'),
                BottomNavigationBarItem(icon: Icon(Icons.airlines), label: 'Airlines'),
              ],
            )
          ],
        ),
      ),
    );
  }
}
