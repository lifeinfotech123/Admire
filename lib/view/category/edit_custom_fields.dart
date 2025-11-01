
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../model/category_model/get_custom_field_subcategory.dart';
import '../../model/product_detail_model.dart';
import '../../provider/category_provider/category_provider.dart';

//
// class EditCustomFieldsScreen extends StatefulWidget {
//   final String subCategoryId;
//   final String productId;
//   final String? categoryId;
//
//
//   const EditCustomFieldsScreen({super.key, required this.subCategoryId,
//     this.categoryId, required this.productId,});
//
//   @override
//   State<EditCustomFieldsScreen> createState() => _EditCustomFieldsScreenState();
// }
//
// class _EditCustomFieldsScreenState extends State<EditCustomFieldsScreen>  {
//   @override
//   void initState() {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<CategoryProvider>(context, listen: false)
//           .fetchCustomFieldSubCategory(widget.subCategoryId.toString());
//     });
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
//             final provider = Provider.of<CategoryProvider>(context, listen: false);
//             final customFields = provider.customFieldSubCategory?.customFields ?? [];
//
//             List<Map<String, dynamic>> fieldsData = [];
//
//             for (var field in customFields) {
//               Map<String, dynamic> fieldData = {
//                 'field_id': field.id,
//                 'field_type': field.customFieldType,
//                 'field_value': ''
//               };
//
//               if (field.customFieldType == 'dropdown') {
//                 fieldData['field_value'] = provider.selectedDropdownValue;
//               } else if (field.customFieldType == 'checkbox') {
//                 fieldData['field_value'] = provider.checkboxValues.entries
//                     .where((entry) => entry.value == true)
//                     .map((entry) => entry.key)
//                     .toList();
//               } else if (field.customFieldType == 'radio') {
//                 fieldData['field_value'] = provider.selectedRadioValue;
//               } else if (field.customFieldType == 'text') {
//                 fieldData['field_value'] = textControllerMap[field.id.toString()]?.text ?? "";
//               }
//
//               fieldsData.add(fieldData);
//             }
//
//             print("Selected Custom Field Data: $fieldsData");
//
//             provider.
//
//             updateCustomFieldPostData(context, fieldsData,widget.productId.toString());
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



import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EditCustomFieldsScreen extends StatefulWidget {
  final String subCategoryId;
  final String productId;
  final String? categoryId;

  const EditCustomFieldsScreen({
    super.key,
    required this.subCategoryId,
    this.categoryId,
    required this.productId,
  });

  @override
  State<EditCustomFieldsScreen> createState() => _EditCustomFieldsScreenState();
}

class _EditCustomFieldsScreenState extends State<EditCustomFieldsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  Map<String, TextEditingController> textControllerMap = {};
  bool _isSubmitting = false;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _initializeData();
      _animationController.forward();
    });
  }

  Future<void> _initializeData() async {
    final categoryProvider = Provider.of<CategoryProvider>(context, listen: false);

    // Load both product details and custom field definitions in parallel
    await Future.wait([
      categoryProvider.fetchProductDetails(widget.productId),
      categoryProvider.fetchCustomFieldSubCategory(widget.subCategoryId),
    ]);

    // Now initialize the form with saved values
    _initializeFormWithSavedValues();

    setState(() {
      _isInitialized = true;
    });
  }

  void _initializeFormWithSavedValues() {
    final categoryProvider = Provider.of<CategoryProvider>(context, listen: false);
    final product = categoryProvider.productDetailsModel?.product;
    final savedFields = product?.customFieldsDetails ?? [];
    final fieldDefinitions = categoryProvider.customFieldSubCategory?.customFields ?? [];

    if (savedFields.isEmpty) return;

    // Reset all provider values before initializing
    // categoryProvider.clearFieldValues();

    // Create a map of field names to their saved values for easy lookup
    final savedValuesMap = {
      for (var field in savedFields)
        field.name ?? '': field.value ?? ''
    };

    // Initialize each form field with its saved value
    for (var fieldDef in fieldDefinitions) {
      final fieldName = fieldDef.customFieldName ?? '';
      final savedValue = savedValuesMap[fieldName];

      if (savedValue == null || savedValue.isEmpty) continue;

      switch (fieldDef.customFieldType) {
        case 'dropdown':
          categoryProvider.setDropdownValue(savedValue);
          break;

        case 'radio':
          categoryProvider.setRadioValue(savedValue);
          break;

        case 'checkbox':
        // Handle comma-separated values for checkboxes
          final selectedValues = savedValue.split(',');
          for (var value in selectedValues) {
            if (value.trim().isNotEmpty) {
              categoryProvider.checkboxValues[value.trim()] = true;
            }
          }
          break;

        case 'text':
          textControllerMap.putIfAbsent(
              fieldDef.id.toString(),
                  () => TextEditingController(text: savedValue)
          );
          break;
      }
    }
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
    if (_isSubmitting) return;

    setState(() {
      _isSubmitting = true;
    });

    try {
      final provider = Provider.of<CategoryProvider>(context, listen: false);
      final customFields = provider.customFieldSubCategory?.customFields ?? [];

      List<Map<String, dynamic>> fieldsData = [];

      for (var field in customFields) {
        String fieldValue = '';

        switch (field.customFieldType) {
          case 'dropdown':
            fieldValue = provider.selectedDropdownValue;
            break;

          case 'checkbox':
            fieldValue = provider.checkboxValues.entries
                .where((e) => e.value)
                .map((e) => e.key)
                .join(',');
            break;

          case 'radio':
            fieldValue = provider.selectedRadioValue;
            break;

          case 'text':
            fieldValue = textControllerMap[field.id.toString()]?.text ?? '';
            break;
        }

        fieldsData.add({
          'field_id': field.id,
          'field_type': field.customFieldType,
          'field_value': fieldValue
        });
      }

      await provider.updateCustomFieldPostData(
          context,
          fieldsData,
          widget.productId.toString()
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Custom fields updated successfully'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );

      // Delay a bit before popping to show the success message
      await Future.delayed(const Duration(milliseconds: 1500));
      if (mounted) Navigator.of(context).pop();

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error saving fields: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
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
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text("Edit Custom Fields",style: TextStyle(color: Colors.white),),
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
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      bottomNavigationBar: Consumer<CategoryProvider>(
        builder: (context, provider, _) {
          final customFields = provider.customFieldSubCategory?.customFields ?? [];
          final bool hasFields = customFields.isNotEmpty;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: hasFields ? 80 : 0,
            child: hasFields ? Padding(
              padding: const EdgeInsets.all(12.0),
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _saveFields,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isSubmitting
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
                    : const Text('SAVE CHANGES',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ) : const SizedBox.shrink(),
          );
        },
      ),
      body: Consumer<CategoryProvider>(
        builder: (context, categoryProvider, _) {
          if (categoryProvider.isLoading || !_isInitialized) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.cyan),
            );
          }

          final customFields = categoryProvider.customFieldSubCategory?.customFields ?? [];
          final product = categoryProvider.productDetailsModel?.product;
          final savedFields = product?.customFieldsDetails ?? [];

          if (customFields.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off, size: 60, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No custom fields defined',
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'This subcategory has no custom fields to edit',
                    style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return FadeTransition(
            opacity: _fadeAnimation,
            child: ListView(
              padding: const EdgeInsets.only(top: 100, bottom: 20, left: 16, right: 16),
              children: [
                if (savedFields.isNotEmpty) ...[
                  _buildSavedFieldsPreview(savedFields),
                  const SizedBox(height: 20),
                ],
                ...customFields.map((field) {
                  return SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.2),
                      end: Offset.zero,
                    ).animate(
                      CurvedAnimation(
                        parent: _animationController,
                        curve: Interval(
                          0.1 * customFields.indexOf(field),
                          0.1 * customFields.indexOf(field) + 0.6,
                          curve: Curves.easeOutQuart,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: CustomFieldCard(
                        field: field,
                        provider: categoryProvider,
                        textControllerMap: textControllerMap,
                      ),
                    ),
                  );
                }).toList(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSavedFieldsPreview(List<CustomFieldsDetails> savedFields) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.cyan.withOpacity(0.2), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.history, color: Colors.cyan, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Current Values',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.cyan,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...savedFields.map((field) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${field.name}: ',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    Expanded(
                      child: Text(
                        field.value ?? '',
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}

class CustomFieldCard extends StatelessWidget {
  final CustomFields field;
  final CategoryProvider provider;
  final Map<String, TextEditingController> textControllerMap;

  const CustomFieldCard({
    super.key,
    required this.field,
    required this.provider,
    required this.textControllerMap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fieldName = field.customFieldName ?? 'Untitled Field';
    final fieldType = field.customFieldType ?? 'text';

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  _getFieldIcon(fieldType),
                  color: Colors.cyan,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  fieldName,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Chip(
                  label: Text(
                    fieldType.toUpperCase(),
                    style: const TextStyle(fontSize: 10),
                  ),
                  backgroundColor: Colors.cyan.withOpacity(0.1),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildFieldWidget(context, field),
          ],
        ),
      ),
    );
  }

  Widget _buildFieldWidget(BuildContext context, CustomFields field) {
    final theme = Theme.of(context);
    final fieldType = field.customFieldType ?? 'text';
    final fieldValues = field.customFieldValues ?? [];

    switch (fieldType) {
      case 'dropdown':
      // Ensure dropdown values are unique
        final uniqueValues = fieldValues.toSet().toList();

        // Get current value from provider
        final currentValue = provider.selectedDropdownValue;

        // Check if current value exists in available options
        final isValidValue = uniqueValues.contains(currentValue);

        return DropdownButtonFormField<String>(
          value: isValidValue ? currentValue : null,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          ),
          items: uniqueValues.map((value) {
            return DropdownMenuItem(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              provider.setDropdownValue(value);
            }
          },
          hint: const Text('Select an option'),
        );

      case 'radio':
        return Column(
          children: fieldValues.map((value) {
            return RadioListTile<String>(
              title: Text(value),
              value: value,
              groupValue: provider.selectedRadioValue.isNotEmpty
                  ? provider.selectedRadioValue
                  : null,
              onChanged: (selected) {
                if (selected != null) {
                  provider.setRadioValue(selected);
                }
              },
              activeColor: Colors.cyan,
            );
          }).toList(),
        );

      case 'checkbox':
        return Column(
          children: fieldValues.map((value) {
            return CheckboxListTile(
              title: Text(value),
              value: provider.checkboxValues[value] ?? false,
              onChanged: (checked) {
                if (checked != null) {
                  provider.toggleCheckbox(value);
                }
              },
              activeColor: Colors.cyan,
            );
          }).toList(),
        );

      case 'text':
        return TextFormField(
          controller: textControllerMap[field.id.toString()],
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
          ),
        );

      default:
        return Text('Unsupported field type: $fieldType');
    }
  }

  IconData _getFieldIcon(String fieldType) {
    switch (fieldType) {
      case 'dropdown': return Icons.arrow_drop_down_circle;
      case 'radio': return Icons.radio_button_checked;
      case 'checkbox': return Icons.check_box;
      case 'text': return Icons.text_fields;
      default: return Icons.widgets;
    }
  }
}