import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:final_project_weather_app/services/weather_services.dart';
import 'package:final_project_weather_app/models/weather_model.dart';
import 'package:final_project_weather_app/Card_Screen/card_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherService _weatherServices = WeatherService();
  bool _isloading = false;
  Weather? _weather;
  final TextEditingController _controller = TextEditingController();

  final List<String> _cities = [
    "Karachi",
    "Lahore",
    "Islamabad",
    "New York",
    "London",
    "Paris",
    "Tokyo",
    "Delhi",
    "Dubai",
    "Toronto",
  ];

  // Banner ad variables
  BannerAd? _bannerAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();
    MobileAds.instance.initialize(); // AdMob initialize

    // Banner ad create
    _bannerAd = BannerAd(
      adUnitId: "ca-app-pub-1009241231806786/1572536076",
      size: AdSize.banner,
      request: AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          setState(() {
            _isAdLoaded = true;
          });
        },
        onAdFailedToLoad: (ad, error) {
          print("Banner ad failed to load: $error");
          ad.dispose();
        },
      ),
    )..load();
  }

  void _getWeather() async {
    FocusScope.of(context).unfocus();

    setState(() {
      _isloading = true;
    });
    try {
      final weather = await _weatherServices.fetchWeather(_controller.text);
      setState(() {
        _weather = weather;
        _isloading = false;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error Araha Hai Yaar Apna Net Check karo")),
      );
    }
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                gradient: _weather != null &&
                    _weather!.description.contains('rain')
                    ? const LinearGradient(
                  colors: [Color(0xFF373B44), Color(0xFF4286f4)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
                    : _weather != null &&
                    _weather!.description.contains('clear')
                    ? const LinearGradient(
                  colors: [Colors.orangeAccent, Colors.blueAccent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
                    : const LinearGradient(
                  colors: [Colors.blue, Colors.lightBlueAccent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const SizedBox(height: 25),
                    const Text(
                      "Weather App",
                      style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    const SizedBox(height: 25),
                    TextField(
                      controller: _controller,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: "Enter Any City Name",
                        labelStyle: TextStyle(color: Colors.white),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    DropdownButton<String>(
                      value: null,
                      hint: const Text("Or select a city",
                          style: TextStyle(color: Colors.white)),
                      dropdownColor: Colors.black,
                      items: _cities.map((city) {
                        return DropdownMenuItem(
                          value: city,
                          child: Text(city,
                              style: const TextStyle(color: Colors.white)),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            _controller.text = value;
                          });
                          _getWeather();
                        }
                      },
                    ),
                    const SizedBox(height: 25),
                    ElevatedButton(
                      onPressed: _getWeather,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightBlueAccent,
                        foregroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text("Get Weather",
                          style: TextStyle(fontSize: 18, color: Colors.white)),
                    ),
                    if (_isloading)
                      const Padding(
                        padding: EdgeInsets.all(20),
                        child:
                        CircularProgressIndicator(color: Colors.blueGrey),
                      ),
                    if (_weather != null) WeatherCard(weather: _weather!),
                    const SizedBox(height: 80), // ad space
                  ],
                ),
              ),
            ),

            // Banner ad at bottom
            if (_isAdLoaded)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  width: _bannerAd!.size.width.toDouble(),
                  height: _bannerAd!.size.height.toDouble(),
                  child: AdWidget(ad: _bannerAd!),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
