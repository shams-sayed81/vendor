import 'package:ebook/features/admin_dashboard/ui/orders_view.dart';
import 'package:ebook/features/admin_dashboard/ui/products_view.dart';
import 'package:ebook/features/admin_dashboard/ui/settings_view.dart';
import 'package:ebook/features/auth/ui/views/login_view.dart';
import 'package:ebook/features/auth/ui/views/sign_up_view.dart';
import 'package:ebook/features/home/manager/home_cubit.dart';
import 'package:ebook/features/home/ui/widgets/marketplace_home.dart';
import 'package:ebook/features/settings/views/help_view.dart';
import 'package:ebook/features/settings/views/policy_view.dart';
import 'package:ebook/features/settings/views/terms_view.dart';
import 'package:ebook/features/settings/views/toggle_language_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/admin_dashboard/ui/admin_categories_view.dart';
import '../../features/admin_dashboard/ui/order_details_view.dart';
import '../../features/home/manager/home_state.dart';
import '../../features/home/ui/views/bottom_nav_bar_view.dart';
import '../../features/settings/views/about_view.dart';
import '../../features/admin_dashboard/ui/admin_dashboard_view.dart';
import '../../features/admin_dashboard/ui/inventory_view.dart';
import '../../features/admin_dashboard/ui/notifications_view.dart';
import '../../features/admin_dashboard/ui/finance_view.dart';
import '../../features/super_admin/ui/finance_payouts_view.dart';
import '../../features/super_admin/ui/super_admin_dashboard_view.dart';
import '../../features/super_admin/ui/seller_management_view.dart';
import '../../features/super_admin/ui/all_orders_view.dart';
import '../../features/home/ui/views/favorites_view.dart';
import '../../features/cart/ui/views/cart_view.dart';
import '../../features/home/ui/views/seller_details_view.dart';
import '../../features/cart/ui/views/checkout_view.dart';
import '../../features/home/ui/views/product_details_view.dart';
import '../../features/orders/data/models/order_model.dart';
import '../../features/orders/ui/views/order_details_view.dart';

class RoutesList {
  static final List<RouteBase> all = [
    //toDo auth-----------------------------------------------------
    GoRoute(
      path: NotificationsView.routeName,
      builder: (context, state) => const NotificationsView(),
    ),
    GoRoute(
      path: FinanceView.routeName,
      builder: (context, state) => const FinanceView(),
    ),
    GoRoute(
      path: InventoryView.routeName,
      builder: (context, state) => const InventoryView(),
    ),
    GoRoute(
      path: LoginView.routeName,
      builder: (context, state) => const LoginView(),
    ),
    GoRoute(
      path: SignUpView.routeName,
      builder: (context, state) => const SignUpView(),
    ),

    //toDo home-----------------------------------------------------
    GoRoute(
      path: BottomNavBarView.routeName,
      builder: (context, state) =>
          BlocProvider(create: (_) => HomeCubit(), child: BottomNavBarView()),
    ),
    GoRoute(
      path: ToggleLanguageView.routeName,
      builder: (context, state) => ToggleLanguageView(),
    ),
    GoRoute(
      path: HelpView.routeName,
      builder: (context, state) => HelpView(),
    ),
    GoRoute(
      path: TermsView.routeName,
      builder: (context, state) => TermsView(),
    ),
    GoRoute(
      path: PolicyView.routeName,
      builder: (context, state) => PolicyView(),
    ),
    GoRoute(
      path: AboutView.routeName,
      builder: (context, state) => AboutView(),
    ),
    GoRoute(
      path: MarketplaceHome.routeName,
      builder: (context, state) => const MarketplaceHome(),
    ),

    //todo super Admin------------------------------------------
    GoRoute(
      path: AdminDashboardView.routeName,
      builder: (context, state) => const AdminDashboardView(),
    ),
    GoRoute(
      path: CategoriesView.routeName,
      builder: (context, state) => const CategoriesView(),
    ),
    GoRoute(
      path: AdminOrdersView.routeName,
      builder: (context, state) => const AdminOrdersView(),
    ),
    GoRoute(
      path: ProductsView.routeName,
      builder: (context, state) => const ProductsView(),
    ),
    GoRoute(
      path: SettingsView.routeName,
      builder: (context, state) => const SettingsView(),
    ),
    GoRoute(
      path: AdminOrderDetailsView.routeName,
      builder: (context, state) => const AdminOrderDetailsView(),
    ),
    GoRoute(
      path: FinancePayoutsView.routeName,
      builder: (context, state) => const FinancePayoutsView(),
    ),
    GoRoute(
      path: SuperAdminDashboardView.routeName,
      builder: (context, state) => const SuperAdminDashboardView(),
    ),
    GoRoute(
      path: SellerManagementView.routeName,
      builder: (context, state) => const SellerManagementView(),
    ),
    GoRoute(
      path: AllOrdersView.routeName,
      builder: (context, state) => const AllOrdersView(),
    ),

    // Additional user routes
    GoRoute(
      path: FavoritesView.routeName,
      builder: (context, state) => const FavoritesView(),
    ),
    GoRoute(
      path: CartView.routeName,
      builder: (context, state) => const CartView(),
    ),
    GoRoute(
      path: CheckoutView.routeName,
      builder: (context, state) => const CheckoutView(),
    ),
    GoRoute(
      path: OrderDetailsView.routeName,
      builder: (context, state) {
        final order = state.extra as OrderModel;
        return OrderDetailsView(order: order);
      },
    ),
    GoRoute(
      path: ProductDetailsView.routeName,
      builder: (context, state) {
        final product = state.extra as MarketProduct;
        return ProductDetailsView(product: product);
      },
    ),
    GoRoute(
      path: SellerDetailsView.routeName,
      builder: (context, state) {
        final sellerId = state.extra as int;
        return SellerDetailsView(sellerId: sellerId);
      },
    ),
  ];
}
