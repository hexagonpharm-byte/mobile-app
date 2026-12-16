/// A text that exists in English and Arabic.
class Localized {
  const Localized(this.en, this.ar);
  final String en;
  final String ar;

  String of(String language) => language == 'ar' ? ar : en;
}

Localized _text(Map<String, dynamic> json, String key) => Localized(
      (json['${key}_en'] as String?) ?? '',
      (json['${key}_ar'] as String?) ?? '',
    );

List<String> _strings(Object? value) =>
    (value as List<dynamic>? ?? const []).cast<String>();

class Family {
  const Family({required this.id, required this.name});

  factory Family.fromJson(Map<String, dynamic> json) =>
      Family(id: json['id'] as String, name: _text(json, 'name'));

  final String id;
  final Localized name;
}

class ProductSize {
  const ProductSize({required this.label, required this.price, this.imageUrl});

  factory ProductSize.fromJson(Map<String, dynamic> json) => ProductSize(
        label: _text(json, 'label'),
        price: (json['price_egp'] as num),
        imageUrl: json['image_url'] as String?,
      );

  final Localized label;
  final num price;
  final String? imageUrl;
}

class Ingredient {
  const Ingredient({required this.name, this.role, this.amount});

  factory Ingredient.fromJson(Map<String, dynamic> json) => Ingredient(
        name: json['n'] as String,
        role: json['r'] as String?,
        amount: json['a'] as String?,
      );

  final String name;
  final String? role;
  final String? amount;
}

class Product {
  const Product({
    required this.id,
    required this.familyId,
    required this.name,
    required this.form,
    required this.pack,
    required this.imageUrl,
    required this.featured,
    required this.comingSoon,
    required this.compositionEn,
    required this.compositionAr,
    required this.compositionNote,
    required this.usesEn,
    required this.usesAr,
    required this.dose,
    required this.warningsEn,
    required this.warningsAr,
    required this.sizes,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    List<Ingredient> ingredients(String key) =>
        (json[key] as List<dynamic>? ?? const [])
            .map((e) => Ingredient.fromJson(e as Map<String, dynamic>))
            .toList();
    final sizes = (json['product_sizes'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .toList()
      ..sort((a, b) =>
          (a['sort_order'] as int? ?? 0).compareTo(b['sort_order'] as int? ?? 0));
    return Product(
      id: json['id'] as String,
      familyId: json['family'] as String,
      name: _text(json, 'name'),
      form: _text(json, 'form'),
      pack: _text(json, 'pack'),
      imageUrl: json['image_url'] as String?,
      featured: json['featured'] as bool? ?? false,
      comingSoon: json['coming_soon'] as bool? ?? false,
      compositionEn: ingredients('composition_en'),
      compositionAr: ingredients('composition_ar'),
      compositionNote: _text(json, 'composition_note'),
      usesEn: _strings(json['uses_en']),
      usesAr: _strings(json['uses_ar']),
      dose: _text(json, 'dose'),
      warningsEn: _strings(json['warnings_en']),
      warningsAr: _strings(json['warnings_ar']),
      sizes: sizes.map(ProductSize.fromJson).toList(),
    );
  }

  final String id;
  final String familyId;
  final Localized name;
  final Localized form;
  final Localized pack;
  final String? imageUrl;
  final bool featured;
  final bool comingSoon;
  final List<Ingredient> compositionEn;
  final List<Ingredient> compositionAr;
  final Localized compositionNote;
  final List<String> usesEn;
  final List<String> usesAr;
  final Localized dose;
  final List<String> warningsEn;
  final List<String> warningsAr;
  final List<ProductSize> sizes;

  List<Ingredient> composition(String language) =>
      language == 'ar' ? compositionAr : compositionEn;
  List<String> uses(String language) => language == 'ar' ? usesAr : usesEn;
  List<String> warnings(String language) =>
      language == 'ar' ? warningsAr : warningsEn;

  num? get lowestPrice => sizes.isEmpty
      ? null
      : sizes.map((s) => s.price).reduce((a, b) => a < b ? a : b);
}

class Catalog {
  const Catalog({required this.families, required this.products});
  final List<Family> families;
  final List<Product> products;

  Family? family(String id) {
    for (final f in families) {
      if (f.id == id) return f;
    }
    return null;
  }
}
