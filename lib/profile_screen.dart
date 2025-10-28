import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
// This line will have a red underline for now!
import 'package:my_profile_app/theme_provider.dart'; 

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  // Helper function to launch URLs
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint("Could not launch $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          Switch(
            value: themeProvider.isDarkMode,
            onChanged: (value) {
              Provider.of<ThemeProvider>(context, listen: false)
                  .toggleTheme(value);
            },
          ),
        ],
      ),
      body: Center( 
        child: ConstrainedBox( 
          constraints: const BoxConstraints(maxWidth: 600),
          child: SingleChildScrollView( 
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(
                      'https://scontent.fdad4-1.fna.fbcdn.net/v/t39.30808-6/479951887_1934108700325972_3393636286141097667_n.jpg?_nc_cat=107&ccb=1-7&_nc_sid=a5f93a&_nc_ohc=6yi-LhjSkWEQ7kNvwHllneE&_nc_oc=AdmtsEjWQRqRGKG2UznzdtfiQIo6r99sFHVeEjbPXrozZCO4k322JAxLISSlOV1YFIw&_nc_zt=23&_nc_ht=scontent.fdad4-1.fna&_nc_gid=UZSbMdKO8tnRLmPwNY6i8w&oh=00_AffuAXlDN73ejntezww7cnsfvt3yrI2XO03KJcdpvBMJ_Q&oe=6906A159'), // TODO: Add your image
                ),
                const SizedBox(height: 16),
                Text(
                  'Huỳnh Ngọc Thiện', // TODO: Add your name
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'Flutter Developer | Tech Enthusiast', // TODO: Add your bio
                  style: Theme.of(context).textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const Divider(height: 32),

                Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Skills',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8.0, 
                          runSpacing: 4.0, 
                          children: const [ // TODO: Add your skills
                            Chip(label: Text('Flutter')),
                            Chip(label: Text('Dart')),
                            Chip(label: Text('Firebase')),
                            Chip(label: Text('Provider')),
                            Chip(label: Text('Git')),
                            Chip(label: Text('REST APIs')),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                Card(
                  elevation: 2,
                  child: Column(
                    children: [ // TODO: Add your social links
                      ListTile(
                        leading: const Icon(Icons.code),
                        title: const Text('GitHub'),
                        onTap: () => _launchURL('https://github.com/thienhn22git-cloud'),
                      ),
                      const Divider(height: 0),
                      ListTile(
                        leading: const Icon(Icons.business),
                        title: const Text('LinkedIn'),
                        onTap: () =>
                            _launchURL('https://linkedin.com/in/your-username'),
                      ),
                      const Divider(height: 0),
                      ListTile(
                        leading: const Icon(Icons.chat_bubble_outline),
                        title: const Text('Facebook'),
                        onTap: () =>
                            _launchURL('https://www.facebook.com/ngocthien.huynh.921'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}