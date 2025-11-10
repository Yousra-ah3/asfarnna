import 'package:asfarnna/Features/auth/presentation/view/first_view.dart';
import 'package:asfarnna/Features/auth/presentation/view/forget_password_view.dart';
import 'package:asfarnna/Features/auth/presentation/view/login_view.dart';
import 'package:asfarnna/Features/auth/presentation/view/signup_view.dart';
import 'package:asfarnna/Features/booking/presentation/view/booking_details_view.dart';
import 'package:asfarnna/Features/booking/presentation/view/chosse_passengers_for_booking_view.dart';
import 'package:asfarnna/Features/home/presentation/view/notifications_view.dart';
import 'package:asfarnna/Features/home/presentation/view/search_result_view.dart';
import 'package:asfarnna/Features/navigation/presentation/view/main_layout.dart';
import 'package:asfarnna/Features/passengers/presentation/view/add_passengers_view.dart';
import 'package:asfarnna/Features/passengers/presentation/view/edit_passengers_view.dart';
import 'package:asfarnna/Features/settings/presentation/view/change_old_password_view.dart';

import 'package:asfarnna/Features/splash/presentation/splash_view.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const kFirstView = '/firstView';
  static const kLoginView = '/loginView';
  static const kSignUpView = '/signupView';
  static const kForgetPassView = '/forgetPasswordView';
  static const kHomeView = '/homeView';
  static const kSearchResultView = '/searchResultView';
  static const kAddPassengersView = '/addPassengersView';
  static const kEditPassengersView = '/editPassengersView';
  static const kBookingDetailsView = '/bookingDetailsView';
  static const kChoosePassengersView = '/choosePassengersView';
  static const kChangeOldPasswordView = '/changeOldPasswordView';
  static const kNotificationView = '/notificationView';
  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashView()),
      GoRoute(path: kFirstView, builder: (context, state) => const FirstView()),
      GoRoute(path: kLoginView, builder: (context, state) => const LoginView()),
      GoRoute(
        path: kSignUpView,
        builder: (context, state) => const SignupView(),
      ),
      GoRoute(
        path: kForgetPassView,
        builder: (context, state) => const ForgetPasswordView(),
      ),
      GoRoute(path: kHomeView, builder: (context, state) => const MainLayout()),
      GoRoute(
        path: kSearchResultView,
        builder: (context, state) => const SearchResultView(),
      ),

      GoRoute(
        path: kAddPassengersView,
        builder: (context, state) {
          final returnToBooking = state.extra as bool? ?? false;
          return AddPassengersView(returnToBooking: returnToBooking);
        },
      ),
      GoRoute(
        path: kBookingDetailsView,
        builder: (context, state) => const BookingDetailsView(),
      ),
      GoRoute(
        path: kEditPassengersView,
        builder: (context, state) => const EditPassengersView(),
      ),
      GoRoute(
        path: kChoosePassengersView,
        builder: (context, state) => const ChossePassengersForBookingView(),
      ),
      GoRoute(
        path: kChangeOldPasswordView,
        builder: (context, state) => const ChangeOldPasswordView(),
      ),
      GoRoute(
        path: kNotificationView,
        builder: (context, state) => const NotificationView(),
      ),
    ],
  );

  // GoRoute(
  //   path: kSearchView,
  //   builder: (context, state) => const SearchView(),
  // ),
  // GoRoute(
  //   path: kBookDetailsView,
  //   builder: (context, state) => BlocProvider(
  //     create: (context) => SimilarBookCubit(getIt.get<HomeRepoImpl>()),
  //     child:  BookDetailsView(bookModel: state.extra as BookModel),
  //   ),
  // ),
  // ],
  // );
}
