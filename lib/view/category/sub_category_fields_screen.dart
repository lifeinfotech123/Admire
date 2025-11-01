
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../model/category_model/get_custom_field_subcategory.dart';
import '../../provider/category_provider/category_provider.dart';

//
// class SubCategoryFieldsScreen extends StatefulWidget {
//   final String subCategoryId;
//   final String? categoryId;
//
//
//   const SubCategoryFieldsScreen({super.key, required this.subCategoryId,
//      this.categoryId,});
//
//   @override
//   State<SubCategoryFieldsScreen> createState() => _SubCategoryFieldsScreenState();
// }
//
// class _SubCategoryFieldsScreenState extends State<SubCategoryFieldsScreen>  {
//   @override
//   void initState() {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<CategoryProvider>(context, listen: false)
//           .fetchCustomFieldSubCategory(widget.categoryId.toString());
//     });
//     print('subcatogeyID'+widget.categoryId.toString());
//     super.initState();
//   }
//   Map<String, TextEditingController> textControllerMap = {};
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//
//     return Scaffold(
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ElevatedButton.icon(
//           onPressed: () {
//               final provider = Provider.of<CategoryProvider>(context, listen: false);
//               final customFields = provider.customFieldSubCategory?.customFields ?? [];
//
//               List<Map<String, dynamic>> fieldsData = [];
//
//               for (var field in customFields) {
//                 Map<String, dynamic> fieldData = {
//                   'field_id': field.id,
//                   'field_type': field.customFieldType,
//                   'field_value': ''
//                 };
//
//                 if (field.customFieldType == 'dropdown') {
//                   fieldData['field_value'] = provider.selectedDropdownValue;
//                 } else if (field.customFieldType == 'checkbox') {
//                   fieldData['field_value'] = provider.checkboxValues.entries
//                       .where((entry) => entry.value == true)
//                       .map((entry) => entry.key)
//                       .toList();
//                 } else if (field.customFieldType == 'radio') {
//                   fieldData['field_value'] = provider.selectedRadioValue;
//                 } else if (field.customFieldType == 'text') {
//                   fieldData['field_value'] = textControllerMap[field.id.toString()]?.text ?? "";
//                 }
//
//                 fieldsData.add(fieldData);
//               }
//
//               print("Selected Custom Field Data: $fieldsData");
//
//               provider.addCustomFieldPostData(context, fieldsData,widget.subCategoryId.toString());
//
//
//           },
//
//           icon: const Icon(Icons.save),
//           label: const Text("Save Fields"),
//           style: ElevatedButton.styleFrom(
//             backgroundColor: theme.primaryColor,
//             foregroundColor: theme.colorScheme.onPrimary,
//             padding: const EdgeInsets.symmetric(vertical: 14),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(12),
//             ),
//           ),
//         ),
//       ),
//
//       appBar: AppBar(
//         title: const Text("Custom Fields"),
//         centerTitle: true,
//         backgroundColor: theme.primaryColor,
//         foregroundColor: theme.colorScheme.onPrimary,
//       ),
//
//       body: Consumer<CategoryProvider>(
//         builder: (context, categoryProvider, child) {
//           if (categoryProvider.isLoading) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(color: theme.primaryColor),
//                   const SizedBox(height: 16),
//                   Text("Loading fields...", style: theme.textTheme.bodyLarge),
//                 ],
//               ),
//             );
//           }
//
//           var customFields = categoryProvider.customFieldSubCategory?.customFields ?? [];
//
//           if (customFields.isEmpty) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.search_off_rounded, size: 64, color: theme.primaryColor.withOpacity(0.6)),
//                   const SizedBox(height: 16),
//                   Text("No custom fields found", style: theme.textTheme.titleLarge),
//                   const SizedBox(height: 8),
//                   Text(
//                     "Try selecting a different subcategory",
//                     style: theme.textTheme.bodyMedium?.copyWith(
//                       color: theme.colorScheme.onSurface.withOpacity(0.6),
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }
//
//           return ListView.separated(
//             padding: const EdgeInsets.all(20),
//             itemCount: customFields.length,
//             separatorBuilder: (_, __) => const SizedBox(height: 24),
//             itemBuilder: (context, index) {
//               var field = customFields[index];
//               return Card(
//                 color: theme.cardColor,
//                 elevation: 3,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: buildCustomFieldWidget(context, field, categoryProvider),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
//
//   Widget buildCustomFieldWidget(BuildContext context, CustomFields field, CategoryProvider provider) {
//     final theme = Theme.of(context);
//
//     final fieldTitle = Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Row(
//         children: [
//           Icon(_getIconForFieldType(field.customFieldType), color: theme.primaryColor, size: 20),
//           const SizedBox(width: 8),
//           Expanded(
//             child: Text(
//               field.customFieldName ?? '',
//               style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
//             ),
//           ),
//         ],
//       ),
//     );
//
//     switch (field.customFieldType) {
//       case 'dropdown':
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             fieldTitle,
//             DecoratedBox(
//               decoration: BoxDecoration(
//                 color: theme.cardColor,
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: theme.primaryColor.withOpacity(0.3)),
//               ),
//               child: DropdownButtonFormField<String>(
//                 decoration: const InputDecoration(
//                   border: InputBorder.none,
//                   contentPadding: EdgeInsets.symmetric(horizontal: 16),
//                 ),
//                 value: provider.selectedDropdownValue.isNotEmpty
//                     ? provider.selectedDropdownValue
//                     : null,
//                 items: field.customFieldValues!.map((value) {
//                   return DropdownMenuItem(value: value, child: Text(value));
//                 }).toList(),
//                 onChanged: (value) => provider.setDropdownValue(value!),
//                 icon: Icon(Icons.arrow_drop_down, color: theme.primaryColor),
//                 dropdownColor: theme.cardColor,
//                 style: theme.textTheme.bodyLarge,
//               ),
//             ),
//           ],
//         );
//
//       case 'checkbox':
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             fieldTitle,
//             ...field.customFieldValues!.map((value) {
//               return CheckboxListTile(
//                 title: Text(value, style: theme.textTheme.bodyLarge),
//                 value: provider.checkboxValues[value] ?? false,
//                 onChanged: (checked) => provider.toggleCheckbox(value),
//                 activeColor: theme.primaryColor,
//                 checkColor: theme.colorScheme.onPrimary,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                 dense: true,
//                 contentPadding: const EdgeInsets.symmetric(horizontal: 12),
//               );
//             }).toList(),
//           ],
//         );
//
//       case 'radio':
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             fieldTitle,
//             Column(
//               children: field.customFieldValues!.map((value) {
//                 return RadioListTile<String>(
//                   title: Text(value, style: theme.textTheme.bodyLarge),
//                   value: value,
//                   groupValue: provider.selectedRadioValue,
//                   onChanged: (selected) => provider.setRadioValue(selected!),
//                   activeColor: theme.primaryColor,
//                   dense: true,
//                   contentPadding: const EdgeInsets.symmetric(horizontal: 16),
//                 );
//               }).toList(),
//             ),
//           ],
//         );
//
//       case 'text':
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             fieldTitle,
//             TextFormField(
//               controller: textControllerMap.putIfAbsent(
//                   field.id.toString(),
//                       () => TextEditingController()
//               ),
//               decoration: InputDecoration(
//                 hintText: "Enter ${field.customFieldName}",
//                 filled: true,
//                 fillColor: theme.cardColor,
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide: BorderSide(color: theme.primaryColor.withOpacity(0.3)),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide: BorderSide(color: theme.primaryColor, width: 2),
//                 ),
//                 contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//               ),
//               style: theme.textTheme.bodyLarge,
//             ),
//           ],
//         );
//
//       default:
//         return const SizedBox();
//     }
//   }
//
//   IconData _getIconForFieldType(String? type) {
//     switch (type) {
//       case 'dropdown': return Icons.arrow_drop_down_circle_outlined;
//       case 'checkbox': return Icons.check_box_outlined;
//       case 'radio': return Icons.radio_button_checked_outlined;
//       case 'text': return Icons.text_fields_outlined;
//       default: return Icons.widgets_outlined;
//     }
//   }
// }


class SubCategoryFieldsScreen extends StatefulWidget {
  final String subCategoryId;
  final String? categoryId;

  const SubCategoryFieldsScreen({
    super.key,
    required this.subCategoryId,
    this.categoryId,
  });

  @override
  State<SubCategoryFieldsScreen> createState() => _SubCategoryFieldsScreenState();
}

class _SubCategoryFieldsScreenState extends State<SubCategoryFieldsScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  Map<String, TextEditingController> textControllerMap = {};
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();

    // Setup animations
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    // Fetch data
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Provider.of<CategoryProvider>(context, listen: false)
          .fetchCustomFieldSubCategory(widget.categoryId.toString());
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    for (var controller in textControllerMap.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _saveFields() async {
    if (_isSaving) return;

    setState(() {
      _isSaving = true;
    });

    try {
      final provider = Provider.of<CategoryProvider>(context, listen: false);
      final customFields = provider.customFieldSubCategory?.customFields ?? [];

      List<Map<String, dynamic>> fieldsData = [];

      for (var field in customFields) {
        Map<String, dynamic> fieldData = {
          'field_id': field.id,
          'field_type': field.customFieldType,
          'field_value': ''
        };

        if (field.customFieldType == 'dropdown') {
          fieldData['field_value'] = provider.selectedDropdownValue;
        } else if (field.customFieldType == 'checkbox') {
          fieldData['field_value'] = provider.checkboxValues.entries
              .where((entry) => entry.value == true)
              .map((entry) => entry.key)
              .toList();
        } else if (field.customFieldType == 'radio') {
          fieldData['field_value'] = provider.selectedRadioValue;
        } else if (field.customFieldType == 'text') {
          fieldData['field_value'] = textControllerMap[field.id.toString()]?.text ?? "";
        }

        fieldsData.add(fieldData);
      }

      await provider.addCustomFieldPostData(
          context,
          fieldsData,
          widget.subCategoryId.toString()
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white),
                SizedBox(width: 16),
                Text('Fields saved successfully'),
              ],
            ),
            backgroundColor: Colors.cyan.shade700,
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.all(16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.error_outline, color: Colors.white),
                SizedBox(width: 16),
                Expanded(child: Text('Error saving fields: ${e.toString()}')),
              ],
            ),
            backgroundColor: Colors.red.shade700,
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.all(16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          "Custom Fields",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
        ),
        centerTitle: true,
        backgroundColor: Colors.cyan,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          splashRadius: 24,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Consumer<CategoryProvider>(
        builder: (context, categoryProvider, child) {
          if (categoryProvider.isLoading) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 50,
                    height: 50,
                    child: CircularProgressIndicator(
                      color: Colors.cyan,
                      strokeWidth: 3,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    "Loading custom fields...",
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.cyan,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }

          var customFields = categoryProvider.customFieldSubCategory?.customFields ?? [];

          if (customFields.isEmpty) {
            return Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.cyan.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.search_off_rounded,
                        size: 70,
                        color: Colors.cyan,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      "No custom fields found",
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.cyan,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Try selecting a different subcategory",
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton.icon(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back_rounded),
                      label: const Text("Go Back"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.cyan,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return Stack(
            children: [
              FadeTransition(
                opacity: _fadeAnimation,
                child: ListView.builder(
                  padding: const EdgeInsets.only(top: 120, bottom: 100, left: 20, right: 20),
                  physics: const BouncingScrollPhysics(),
                  itemCount: customFields.length,
                  itemBuilder: (context, index) {
                    var field = customFields[index];

                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.2),
                        end: Offset.zero,
                      ).animate(
                        CurvedAnimation(
                          parent: _animationController,
                          curve: Interval(
                            0.1 * index,
                            0.1 * index + 0.6,
                            curve: Curves.easeOutQuart,
                          ),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: _buildFieldCard(field, categoryProvider, theme),
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: _buildBottomActionBar(theme, colorScheme, customFields.isNotEmpty),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBottomActionBar(ThemeData theme, ColorScheme colorScheme, bool hasFields) {
    if (!hasFields) return const SizedBox.shrink();

    return Container(
      height: 100,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _isSaving
            ? Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.cyan,
                  strokeWidth: 3,
                ),
              ),
              const SizedBox(width: 16),
              Text(
                "Saving fields...",
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.cyan,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        )
            : ElevatedButton(
          onPressed: _saveFields,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.cyan,
            foregroundColor: Colors.white,
            elevation: 4,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            shadowColor: Colors.cyan.withOpacity(0.5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.save_rounded, size: 24),
              const SizedBox(width: 12),
              const Text(
                "Save Fields",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFieldCard(CustomFields field, CategoryProvider provider, ThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Material(
          color: Colors.transparent,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Field header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                decoration: BoxDecoration(
                  color: Colors.cyan.withOpacity(0.1),
                  border: Border(
                    left: BorderSide(
                      color: Colors.cyan,
                      width: 5,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _getIconForFieldType(field.customFieldType),
                      color: Colors.cyan,
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        field.customFieldName ?? '',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Field content
              Padding(
                padding: const EdgeInsets.all(16),
                child: buildCustomFieldWidget(context, field, provider),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCustomFieldWidget(BuildContext context, CustomFields field, CategoryProvider provider) {
    final theme = Theme.of(context);

    switch (field.customFieldType) {
      case 'dropdown':
        return DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.cyan.withOpacity(0.3)),
          ),
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              hintText: "Select an option",
              hintStyle: TextStyle(color: theme.hintColor),
            ),
            value: provider.selectedDropdownValue.isNotEmpty
                ? provider.selectedDropdownValue
                : null,
            items: field.customFieldValues!.map((value) {
              return DropdownMenuItem(value: value, child: Text(value));
            }).toList(),
            onChanged: (value) => provider.setDropdownValue(value!),
            icon: Icon(Icons.keyboard_arrow_down_rounded, color: Colors.cyan),
            dropdownColor: theme.cardColor,
            style: theme.textTheme.bodyLarge,
            isExpanded: true,
          ),
        );

      case 'checkbox':
        return Column(
          children: field.customFieldValues!.map((value) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: theme.dividerColor.withOpacity(
                    provider.checkboxValues[value] == true ? 0.0 : 0.2,
                  ),
                ),
                color: provider.checkboxValues[value] == true
                    ? Colors.cyan.withOpacity(0.1)
                    : null,
              ),
              child: CheckboxListTile(
                title: Text(
                  value,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: provider.checkboxValues[value] == true
                        ? Colors.cyan
                        : null,
                    fontWeight: provider.checkboxValues[value] == true
                        ? FontWeight.w600
                        : null,
                  ),
                ),
                value: provider.checkboxValues[value] ?? false,
                onChanged: (checked) => provider.toggleCheckbox(value),
                activeColor: Colors.cyan,
                checkColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                dense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              ),
            );
          }).toList(),
        );

      case 'radio':
        return Column(
          children: field.customFieldValues!.map((value) {
            final isSelected = provider.selectedRadioValue == value;

            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected
                      ? Colors.cyan
                      : theme.dividerColor.withOpacity(0.2),
                ),
                color: isSelected ? Colors.cyan.withOpacity(0.1) : null,
              ),
              child: RadioListTile<String>(
                title: Text(
                  value,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: isSelected ? Colors.cyan : null,
                    fontWeight: isSelected ? FontWeight.w600 : null,
                  ),
                ),
                value: value,
                groupValue: provider.selectedRadioValue,
                onChanged: (selected) => provider.setRadioValue(selected!),
                activeColor: Colors.cyan,
                dense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            );
          }).toList(),
        );

      case 'text':
        return TextFormField(
          controller: textControllerMap.putIfAbsent(
            field.id.toString(),
                () => TextEditingController(),
          ),
          decoration: InputDecoration(
            hintText: "Enter ${field.customFieldName}",
            filled: true,
            fillColor: theme.cardColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.cyan.withOpacity(0.3)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: theme.dividerColor.withOpacity(0.3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.cyan, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            prefixIcon: Icon(
              Icons.edit_rounded,
              color: Colors.cyan.withOpacity(0.7),
              size: 20,
            ),
          ),
          style: theme.textTheme.bodyLarge,
          cursorColor: Colors.cyan,
        );

      default:
        return const SizedBox();
    }
  }

  IconData _getIconForFieldType(String? type) {
    switch (type) {
      case 'dropdown': return Icons.arrow_drop_down_circle_outlined;
      case 'checkbox': return Icons.check_box_outlined;
      case 'radio': return Icons.radio_button_checked_outlined;
      case 'text': return Icons.text_fields_outlined;
      default: return Icons.widgets_outlined;
    }
  }
}
