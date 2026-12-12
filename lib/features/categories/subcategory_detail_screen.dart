import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/ui_helpers.dart';
import '../../core/widgets/mk_card.dart';
import '../../core/widgets/mk_image.dart';
import '../../core/widgets/product_card.dart';
import '../../data/models/category.dart';
import '../guides/guide_card.dart';
import '../marketplace/product_detail_screen.dart';

class SubcategoryDetailScreen extends StatelessWidget {
  const SubcategoryDetailScreen({
    super.key,
    required this.category,
    required this.subcategory,
  });

  final AgriCategory category;
  final Subcategory subcategory;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final products = state.products
        .where(
          (item) =>
              item.categoryId == category.id &&
              item.subcategoryId == subcategory.id,
        )
        .toList();
    final guides = state.repo.guides
        .where(
          (item) =>
              item.categoryId == category.id &&
              item.subcategoryId == subcategory.id,
        )
        .toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(title: Text(subcategory.name)),
        body: Column(
          children: [
            SizedBox(
              height: 170,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  MkImage(asset: subcategory.imageAsset),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.65),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: AppSpacing.page,
                    right: AppSpacing.page,
                    bottom: AppSpacing.lg,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          category.name,
                          style: AppText.small.copyWith(
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                        ),
                        Text(
                          '${subcategory.listingCount} bidhaa zinazopatikana',
                          style: AppText.h3.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const TabBar(
              tabs: [
                Tab(text: 'Bidhaa'),
                Tab(text: 'Miongozo'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  products.isEmpty
                      ? const _SubcategoryEmpty(
                          title: 'Hakuna bidhaa za aina hii',
                          message: 'Bidhaa za aina hii zitaonekana mara zitakapowekwa sokoni.',
                        )
                      : GridView.builder(
                          padding: const EdgeInsets.all(AppSpacing.page),
                          itemCount: products.length,
                          gridDelegate:
                              const SliverGridDelegateWithMaxCrossAxisExtent(
                                maxCrossAxisExtent: 210,
                                mainAxisSpacing: AppSpacing.md,
                                crossAxisSpacing: AppSpacing.md,
                                childAspectRatio: 0.74,
                              ),
                          itemBuilder: (context, index) {
                            final product = products[index];
                            return ProductGridCard(
                              product: product,
                              favorite: state.isFavorite(product.id),
                              onFavorite: () =>
                                  state.toggleFavorite(product.id),
                              onTap: () => pushScreen(
                                context,
                                ProductDetailScreen(product: product),
                              ),
                            );
                          },
                        ),
                  guides.isEmpty
                      ? const _SubcategoryEmpty(
                          title: 'Hakuna mwongozo maalum',
                          message: 'Miongozo ya aina hii itaongezwa wakati itakuwa tayari.',
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.all(AppSpacing.page),
                          itemCount: guides.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: AppSpacing.md),
                          itemBuilder: (context, index) {
                            final guide = guides[index];
                            return GuideCard(guide: guide);
                          },
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SubcategoryEmpty extends StatelessWidget {
  const _SubcategoryEmpty({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: MkCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.inventory_2_outlined,
                size: 38,
                color: AppColors.muted,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(title, style: AppText.h3, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.sm),
              Text(message, style: AppText.small, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
