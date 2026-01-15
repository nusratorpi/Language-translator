import 'package:flutter/material.dart';
import 'package:translator/translator.dart';

class LanguageTranslationPage extends StatefulWidget {
  const LanguageTranslationPage({Key? key}) : super(key: key);

  @override
  State<LanguageTranslationPage> createState() =>
      _LanguageTranslationPageState();
}

class _LanguageTranslationPageState
    extends State<LanguageTranslationPage> {

  final GoogleTranslator translator = GoogleTranslator();

  final List<String> languages = [
    'English',
    'Hindi',
    'Arabic',
    'Bangla'
  ];

  String? originLanguage;
  String? destinationLanguage;
  String output = '';

  final TextEditingController languageController =
  TextEditingController();

  /// Language → Code
  String getLanguageCode(String language) {
    switch (language) {
      case 'English':
        return 'en';
      case 'Hindi':
        return 'hi';
      case 'Arabic':
        return 'ar';
      case 'Bangla':
        return 'bn';
      default:
        return '--';
    }
  }

  Future<void> translateText() async {
    if (originLanguage == null ||
        destinationLanguage == null ||
        languageController.text.isEmpty) {
      setState(() {
        output = 'Please select languages and enter text';
      });
      return;
    }

    final src = getLanguageCode(originLanguage!);
    final dest = getLanguageCode(destinationLanguage!);

    final translation = await translator.translate(
      languageController.text,
      from: src,
      to: dest,
    );

    setState(() {
      output = translation.text;
    });
  }

  @override
  void dispose() {
    languageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff10223d),
      appBar: AppBar(
        title: const Text('Language Translator'),
        centerTitle: true,
        backgroundColor: const Color(0xff10223d),
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [

              const SizedBox(height: 40),

              /// Dropdowns
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  DropdownButton<String>(
                    hint: const Text(
                      'From',
                      style: TextStyle(color: Colors.white),
                    ),
                    value: originLanguage,
                    dropdownColor: Colors.white,
                    iconEnabledColor: Colors.white,
                    items: languages.map((lang) {
                      return DropdownMenuItem(
                        value: lang,
                        child: Text(lang),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        originLanguage = value;
                      });
                    },
                  ),

                  const SizedBox(width: 20),
                  const Icon(Icons.arrow_right_alt,
                      color: Colors.white, size: 40),
                  const SizedBox(width: 20),

                  DropdownButton<String>(
                    hint: const Text(
                      'To',
                      style: TextStyle(color: Colors.white),
                    ),
                    value: destinationLanguage,
                    dropdownColor: Colors.white,
                    iconEnabledColor: Colors.white,
                    items: languages.map((lang) {
                      return DropdownMenuItem(
                        value: lang,
                        child: Text(lang),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        destinationLanguage = value;
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// Text Input
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: languageController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Enter text',
                    labelStyle: TextStyle(color: Colors.white),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                  ),
                ),
              ),

              /// Button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffedeef1),
                ),
                onPressed: translateText,
                child: const Text('Translate'),
              ),

              const SizedBox(height: 20),

              /// Output
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  output,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
