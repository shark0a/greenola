import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/allergens_widgets/customize_allergens_items_container.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/allergens_widgets/hide_allergens_meals_container.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:provider/provider.dart';

class AllergensAndWarninngContaioner extends StatelessWidget {
  const AllergensAndWarninngContaioner({super.key, required this.provider});
  final ProfileCompleteProvider provider;
  // final allergens = const [
  //   {'emoji': '🐟', 'name': 'Fish'},
  //   {'emoji': '🦐', 'name': 'Shellfish'},
  //   {'emoji': '🦃', 'name': 'Turkey'},
  //   {'emoji': '🐑', 'name': 'Lamb'},
  //   {'emoji': '🥜', 'name': 'Tree Nuts'},
  //   {'emoji': '🥛', 'name': 'Milk / Dairy'},
  //   {'emoji': '🥚', 'name': 'Eggs'},
  //   {'emoji': '🌱', 'name': 'Soy'},
  //   {'emoji': '🌾', 'name': 'Wheat / Gluten'},
  //   {'emoji': '🌿', 'name': 'Sesame'},
  //   {'emoji': '🫘', 'name': 'Beans'},
  //   {'emoji': '🥜', 'name': 'Peanuts'},
  //   {'emoji': '🌿', 'name': 'Psyllium husk'},
  //   {'emoji': '🍬', 'name': 'Sugar'},
  //   {'emoji': '☕', 'name': 'Caffeine'},
  //   {'emoji': '🥕', 'name': 'Carrots'},
  // ];
  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileCompleteProvider>(
      builder: (context, value, child) => value.showAlergens
          ? Column(
              children: [
                Wrap(
                  spacing: 8.w,
                  runSpacing: 16.h,

                  children: value.allergensList.map((allergen) {
                    return GestureDetector(
                      onTap: () {
                        provider.toggleAddToUserAllegrens(allergen);
                      },
                      child: CustomizeAllergensItemsContainer(
                        imageUrl: allergen.image,
                        title: allergen.name,
                        bgColor: provider.isTypeinUserAllegrens(allergen)
                            ? AppStyles.Used_Buttons_Disabled
                            : null,
                      ),
                    );
                  }).toList(),
                ),
                SizedBox(height: 32.h),
                HideAllergensMealsContainer(),
                SizedBox(height: 49.h),
              ],
            )
          : SizedBox.shrink(),
    );
  }
}
