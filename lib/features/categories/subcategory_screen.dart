import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/ui_helpers.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/mk_button.dart';
import '../../core/widgets/mk_card.dart';
import '../../core/widgets/mk_image.dart';
import '../../core/widgets/product_card.dart';
import '../community/create_post_screen.dart';
import '../guides/guide_card.dart';
import '../marketplace/create_listing_screen.dart';
import '../marketplace/product_detail_screen.dart';
import '../prices/price_widgets.dart';
import '../prices/prices_screen.dart';

/// Everything about one crop, animal or input: buy, learn, check prices, act.
class SubcategoryScreen extends StatelessWidget {
  const SubcategoryScreen({
    super.key,
    required this.categoryId,
    required this.subcategoryId,
  });

  final String categoryId;
  final String subcategoryId;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final category = state.repo.category(categoryId);
    final sub = state.repo.subcategory(categoryId, subcategoryId);
    if (category == null || sub == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Aina haipatikani')),
      );
    }

    final products = state.products
        .where(
          (p) => p.categoryId == categoryId && p.subcategoryId == subcategoryId,
        )
        .toList();
    final guides = state.repo.guides
        .where(
          (g) => g.categoryId == categoryId && g.subcategoryId == subcategoryId,
        )
        .toList();
    final term = sub.name.toLowerCase().split(' ').first;
    final prices = state.repo.prices
        .where(
          (p) =>
              p.categoryId == categoryId &&
              p.commodity.toLowerCase().contains(term),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(sub.name)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.page,
          0,
          AppSpacing.page,
          AppSpacing.xxxl,
        ),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: MkImage(asset: sub.imageAsset),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text('${category.name} · ${sub.nameEn}', style: AppText.small),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: MkButton(
                  label: 'Uza',
                  icon: Icons.sell_outlined,
                  onPressed: () =>
                      pushScreen(context, const CreateListingScreen()),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: MkButton(
                  label: 'Uliza swali',
                  icon: Icons.help_outline_rounded,
                  variant: MkButtonVariant.outline,
                  onPressed: () =>
                      pushScreen(context, const CreatePostScreen()),
                ),
              ),
            ],
          ),
          if (prices.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xl),
            Text('Bei elekezi', style: AppText.h2),
            const SizedBox(height: AppSpacing.sm),
            MkCard(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Column(
                children: [
                  for (var i = 0; i < prices.length; i++)
                    PriceListTile(
                      commodity: prices[i].commodity,
                      market: prices[i].market,
                      region: prices[i].region,
                      retail: prices[i].retail,
                      unit: prices[i].unit,
                      changePercent: prices[i].changePercent,
                      trend: prices[i].trend,
                      sourceLabel: prices[i].sourceLabel,
                      showDivider: i != prices.length - 1,
                      onTap: () => pushScreen(context, const PricesScreen()),
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.xl),
          Text('Bidhaa sokoni', style: AppText.h2),
          const SizedBox(height: AppSpacing.sm),
          if (products.isEmpty)
            const EmptyState(
              icon: Icons.storefront_outlined,
              title: 'Hakuna bidhaa kwa sasa',
              message: 'Kuwa wa kwanza kutangaza bidhaa ya aina hii.',
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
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
                  onFavorite: () => state.toggleFavorite(product.id),
                  onTap: () => pushScreen(
                    context,
                    ProductDetailScreen(product: product),
                  ),
                );
              },
            ),
          if (guides.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xl),
            Text('Jifunze', style: AppText.h2),
            const SizedBox(height: AppSpacing.sm),
            for (final guide in guides) ...[
              GuideCard(guide: guide),
              const SizedBox(height: AppSpacing.md),
            ],
          ],
        ],
      ),
    );
  }
}
