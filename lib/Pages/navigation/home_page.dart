import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:farm_guide/constants/colors.dart';
import 'package:farm_guide/constants/textStyle.dart';
import 'package:farm_guide/models/education_model.dart';
import 'package:farm_guide/models/user_model.dart';
import 'package:farm_guide/services/auth_service.dart';
import 'package:farm_guide/widgets/category_card.dart';
import 'package:farm_guide/widgets/edu_card.dart';
import 'package:farm_guide/widgets/weather_card.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  UserModel? currentUser;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final user = await AuthService().getCurrentUser();
      setState(() {
        currentUser = user;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading user data: ${e.toString()}')),
      );
    }
  }

  // Stream for featured topics
  Stream<List<EducationModel>> getFeaturedTopicsStream() {
    return FirebaseFirestore.instance
        .collection('education')
        .limit(4) // Limit to 4 featured topics
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => EducationModel.fromJson(doc.data(), docId: doc.id))
            .toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isLoading)
                  Center(
                    child: CircularProgressIndicator(
                      color: AppColors.green1,
                    ),
                  )
                else if (currentUser != null)
                  _buildUserInfo(currentUser!)
                else
                  const Text('No user is currently signed in'),
                const SizedBox(height: 20),
                const WeatherCard(),
                const SizedBox(height: 35),
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: AppColors.greyColor,
                        thickness: 1.5,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      "Category",
                      style: AppTextstyle.title2,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Divider(
                        color: AppColors.greyColor,
                        thickness: 1.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CategoryCard(
                      icon: FontAwesomeIcons.carrot,
                    ),
                    CategoryCard(
                      icon: FontAwesomeIcons.appleWhole,
                    ),
                    CategoryCard(
                      icon: FontAwesomeIcons.bowlFood,
                    ),
                    CategoryCard(
                      icon: FontAwesomeIcons.seedling,
                    )
                  ],
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: AppColors.greyColor,
                        thickness: 1.5,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      "Featured Topics",
                      style: AppTextstyle.title2,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Divider(
                        color: AppColors.greyColor,
                        thickness: 1.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // StreamBuilder for featured topics
                StreamBuilder<List<EducationModel>>(
                  stream: getFeaturedTopicsStream(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: AppColors.green1,
                        ),
                      );
                    }

                    if (snapshot.hasError) {
                      return Text(
                        'Error loading featured topics',
                        style: AppTextstyle.body,
                        textAlign: TextAlign.center,
                      );
                    }

                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(
                        child: Text(
                          'No featured topics available',
                          style: AppTextstyle.body,
                          textAlign: TextAlign.center,
                        ),
                      );
                    }

                    final featuredTopics = snapshot.data!;

                    return SizedBox(
                      height: MediaQuery.of(context).size.height * 0.3,
                      child: ListView.builder(
                        itemCount: featuredTopics.length,
                        itemBuilder: (context, index) {
                          return SizedBox(
                            width: 300,
                            child: EduCard(
                              education: featuredTopics[index],
                              deleteEduPost: null,
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUserInfo(UserModel user) {
    return Text(
      'Hello, ${user.name}',
      style: AppTextstyle.title1.copyWith(
        fontSize: 30,
        color: AppColors.primaryColor,
      ),
    );
  }
}
