import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../features/bryan/achievements/achievements_module.dart';
import '../features/bryan/communities/community_models.dart';
import '../features/bryan/communities/community_screens.dart';
import '../features/bryan/friends/friends_hub_screen.dart';
import '../features/bryan/messaging/new_message_screen.dart';
import '../features/bryan/notifications/notification_prefs.dart';
import '../features/bryan/reminders/reminders_module.dart';
import '../features/bryan/social_profile/user_social_profile_screen.dart';
import '../models/chat_models.dart';
import '../screens/account/edit_account_screen.dart';
import '../screens/account/settings_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/onboarding_screen.dart';
import '../screens/auth/otp_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/auth/splash_screen.dart';
import '../screens/donation/donation_checkout_screen.dart';
import '../screens/donation/donation_detail_screen.dart';
import '../screens/donation/donation_transparency_screens.dart';
import '../screens/donation/payment_success_screen.dart';
import '../screens/donation/qris_payment_screen.dart';
import '../screens/home/nearby_screen.dart';
import '../screens/home/notification_screen.dart';
import '../screens/main_navigation.dart';
import '../screens/messages/chat_detail_screen.dart';
import '../screens/orphanage/create_post_screen.dart';
import '../screens/orphanage/orphanage_need_detail_screen.dart';
import '../screens/orphanage/orphanage_profile_screen.dart';

/// Pusat navigasi (routing) aplikasi Bantu Kita.
///
/// Alur Utama:
/// /splash -> /onboarding -> /login <-> /register -> /otp -> /main
///
/// Dari /main (Bottom Navigation: Beranda, Donasi, Dampak, Pesan, Akun):
/// - Donasi: /donation-detail -> /donation-checkout -> /qris-payment -> /payment-success
/// - Transparansi: /fund-usage -> /fund-disbursement, /activity-report, /donor-history, /prayers
/// - Panti & Sekitar: /nearby, /orphanage-profile, /orphanage-need, /create-post
/// - Pesan & Notifikasi: /chat-detail, /notifications
/// - Akun: /edit-account, /settings
class AppRoutes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
      case '/splash':
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case '/onboarding':
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case '/register':
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case '/otp':
        final destination =
            (settings.arguments as String?) ??
            FirebaseAuth.instance.currentUser?.email ??
            '';
        return MaterialPageRoute(
          builder: (_) => OtpVerificationScreen(destination: destination),
        );
      case '/main':
        return MaterialPageRoute(builder: (_) => const MainNavigation());
      case '/nearby':
        return MaterialPageRoute(builder: (_) => const NearbyScreen());
      case '/notifications':
        return MaterialPageRoute(builder: (_) => const NotificationScreen());
      case '/donation-detail':
        final campaign =
            (settings.arguments as DonationCampaign?) ??
            DummyData.campaigns.first;
        return MaterialPageRoute(
          builder: (_) => DonationDetailScreen(campaign: campaign),
        );
      case '/fund-usage':
        final arg = settings.arguments;
        return MaterialPageRoute(
          builder: (_) => arg is DonationCampaign
            ? FundUsageScreen(campaign: arg)
            : (arg is String && arg.isNotEmpty
              ? FundUsageScreen(targetId: arg)
              : const CampaignTransparencyPickerScreen()),
        );
      case '/fund-disbursement':
        final campaign =
            (settings.arguments as DonationCampaign?) ??
            DummyData.campaigns.first;
        return MaterialPageRoute(
          builder: (_) => FundDisbursementScreen(campaign: campaign),
        );
      case '/activity-report':
        final campaign =
            (settings.arguments as DonationCampaign?) ??
            DummyData.campaigns.first;
        return MaterialPageRoute(
          builder: (_) => ActivityReportScreen(campaign: campaign),
        );
      case '/donor-history':
        final campaign =
            (settings.arguments as DonationCampaign?) ??
            DummyData.campaigns.first;
        return MaterialPageRoute(
          builder: (_) => DonorHistoryScreen(campaign: campaign),
        );
      case '/prayers':
        final campaign =
            (settings.arguments as DonationCampaign?) ??
            DummyData.campaigns.first;
        return MaterialPageRoute(
          builder: (_) => PrayersScreen(campaign: campaign),
        );
      case '/donation-checkout':
        final campaign =
            (settings.arguments as DonationCampaign?) ??
            DummyData.campaigns.first;
        return MaterialPageRoute(
          builder: (_) => DonationCheckoutScreen(campaign: campaign),
        );
      case '/qris-payment':
        final args =
            settings.arguments as ({DonationCampaign campaign, int amount})?;
        return MaterialPageRoute(
          builder: (_) => QrisPaymentScreen(
            campaign: args?.campaign ?? DummyData.campaigns.first,
            amount: args?.amount ?? 100000,
          ),
        );
      case '/payment-success':
        final args =
            settings.arguments as ({DonationCampaign campaign, int amount})?;
        return MaterialPageRoute(
          builder: (_) => PaymentSuccessScreen(
            campaign: args?.campaign ?? DummyData.campaigns.first,
            amount: args?.amount ?? 100000,
          ),
        );
      case '/orphanage-profile':
        return MaterialPageRoute(
          builder: (_) => OrphanageProfileScreen(
            orphanageId: settings.arguments is String ? settings.arguments as String : null,
          ),
        );
      case '/orphanage-need':
        final args = settings.arguments;
        final id = args is OrphanageNeed ? args.id : (args is String ? args : null);
        return MaterialPageRoute(builder: (_) => id == null || id.isEmpty
          ? Scaffold(appBar: AppBar(title: const Text('Kebutuhan Panti')),
              body: const Center(child: Text('Pilih kebutuhan terlebih dahulu.')))
          : OrphanageNeedDetailScreen(needId: id));
      case '/create-post':
        return MaterialPageRoute(builder: (_) => CreatePostScreen(
          orphanageId: settings.arguments is String ? settings.arguments as String : null,
        ));
      case '/chat-detail':
        final arg = settings.arguments;
        if (arg is ({ChatRoom room, DonationCampaign? campaignContext})) {
          return MaterialPageRoute(
            builder: (_) => ChatDetailScreen(
              room: arg.room,
              campaignContext: arg.campaignContext,
            ),
          );
        }
        return MaterialPageRoute(
          builder: (_) => arg is ChatRoom
              ? ChatDetailScreen(room: arg)
              : Scaffold(
                  appBar: AppBar(title: const Text('Chat')),
                  body: const Center(
                    child: Text('Pilih percakapan terlebih dahulu.'),
                  ),
                ),
        );
      case '/edit-account':
        return MaterialPageRoute(builder: (_) => const EditAccountScreen());
      case '/settings':
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      // ---------- Bryan additive routes ----------
      case '/friends':
        return MaterialPageRoute(builder: (_) => const FriendsHubScreen());
      case '/social-profile':
        final uid = (settings.arguments as String?) ??
            FirebaseAuth.instance.currentUser?.uid ??
            '';
        return MaterialPageRoute(
          builder: (_) => UserSocialProfileScreen(targetUid: uid),
        );
      case '/communities':
        return MaterialPageRoute(builder: (_) => const CommunitiesScreen());
      case '/community-detail':
        final comm = settings.arguments;
        return MaterialPageRoute(
          builder: (_) => comm is Community
              ? CommunityDetailScreen(community: comm)
              : (comm is String && comm.isNotEmpty
                    ? CommunityDetailByIdScreen(communityId: comm)
                    : Scaffold(
                        appBar: AppBar(title: const Text('Komunitas')),
                        body: const Center(
                          child: Text('Komunitas tidak ditemukan.'),
                        ),
                      )),
        );
      case '/notification-prefs':
        return MaterialPageRoute(
          builder: (_) => const NotificationPrefsScreen(),
        );
      case '/achievements':
        return MaterialPageRoute(builder: (_) => const AchievementsScreen());
      case '/reminders':
        return MaterialPageRoute(builder: (_) => const RemindersScreen());
      case '/new-message':
        return MaterialPageRoute(builder: (_) => const NewMessageScreen());
      default:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
    }
  }
}
