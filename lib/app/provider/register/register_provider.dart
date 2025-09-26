import 'package:provider/provider.dart';
import 'package:urolog/app/provider/current_data.dart';
import 'package:urolog/features/auth/presentation/forgot_password/view_model/forgot_pass_view_model.dart';
import 'package:urolog/features/auth/presentation/login/view_model/login_view_model.dart';
import 'package:urolog/features/auth/presentation/profile/view_model/profile_view_model.dart';
import 'package:urolog/features/auth/presentation/signup/view_model/signup_view_model.dart';
import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_history_viewmodel.dart';
import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_violation_viewmodel.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view_model/minicex_detail_konsulen_view_model.dart';
import 'package:urolog/features/konsulen/repository/presentation/view_model/model_view_resident_repository_konsulen.dart';
import 'package:urolog/features/ppds/dashboard_detail_card/presentation/detail_view_model/detail_view_model.dart';
import 'package:urolog/features/ppds/epa_assessment/presentation/view_model/epa_assesment_view_model.dart';
import 'package:urolog/features/ppds/mini_cex/presentation/view_model/mini_cex_list_view_model.dart';
import 'package:urolog/features/ppds/notifikasi/presentation/view_model/notifcation_view_model.dart';
import 'package:urolog/features/ppds/pending_assesment/presentation/view_model/log_practice_detail_view_model.dart';
import 'package:urolog/features/ppds/repository/presentation/view_model/repsitory_view_model.dart';
import 'package:urolog/features/ppds/repository/presentation/view_model/repository_detail_view_model.dart';
import 'package:urolog/features/ppds/research/presentation/view_model/research_detail_view_model.dart';
import 'package:urolog/features/ppds/research/presentation/view_model/research_view_model.dart';
import '../../../features/konsulen/dashboard_detail_card_konsulen/presentation/detail_view_model/dashboard_detail_view_model_konsulen.dart';
import '../../../features/konsulen/home/presentation/view_model/home_screen_konsulen_view_model.dart';
import '../../../features/konsulen/mini_cex/presentation/view_model/mini_cex_penilaian_view_model.dart';
import '../../../features/konsulen/mini_cex/presentation/view_model/minicex_konsulen_view_model.dart';

var providers = [
  ChangeNotifierProvider<CurrentData>(create: ((context) => CurrentData())),

  ChangeNotifierProvider<LoginViewModel>(
    create: ((context) => LoginViewModel()),
  ),
  ChangeNotifierProvider<SignupViewModel>(
    create: ((context) => SignupViewModel()),
  ),
  ChangeNotifierProvider<NotificationPushMessageViewModel>(
    create: ((context) => NotificationPushMessageViewModel()),
  ),
  ChangeNotifierProvider<EpaAssesmentViewModel>(
    create: ((context) => EpaAssesmentViewModel()),
  ),
  ChangeNotifierProvider<ResearchDetailViewModel>(
    create: ((context) => ResearchDetailViewModel()),
  ),
  ChangeNotifierProvider<RepositoryViewModel>(
    create: ((context) => RepositoryViewModel()),
  ),
  ChangeNotifierProvider<LogPracticalDetailViewModel>(
    create: ((context) => LogPracticalDetailViewModel()),
  ),
  ChangeNotifierProvider<RepositoryDetailViewModel>(
    create: ((context) => RepositoryDetailViewModel()),
  ),
  ChangeNotifierProvider<DashboardDetailCardViewModel>(
    create: ((context) => DashboardDetailCardViewModel()),
  ),
  ChangeNotifierProvider<ResearchDetailViewModel>(
    create: ((context) => ResearchDetailViewModel()),
  ),
  ChangeNotifierProvider<ResearchViewModel>(
    create: ((context) => ResearchViewModel()),
  ),
  ChangeNotifierProvider<MiniCexListViewModel>(
    create: ((context) => MiniCexListViewModel()),
  ),
  ChangeNotifierProvider<ForgotPassViewModel>(
    create: ((context) => ForgotPassViewModel()),
  ),
  ChangeNotifierProvider<HomeScreenKonsulenViewModel>(
    create: ((context) => HomeScreenKonsulenViewModel()),
  ),
  ChangeNotifierProvider<DashboardDetailCardViewModelKonsulen>(
    create: ((context) => DashboardDetailCardViewModelKonsulen()),
  ),
  ChangeNotifierProvider<ModelViewResidentRepositoryKonsulen>(
    create: (_) => ModelViewResidentRepositoryKonsulen(),
  ),
  ChangeNotifierProvider<MiniCexPenilaianViewModel>(
    create: (_) => MiniCexPenilaianViewModel(),
  ),
  ChangeNotifierProvider<ApproveMiniCexViewModel>(
    create: (_) => ApproveMiniCexViewModel(),
  ),
  ChangeNotifierProvider<MiniCekKonsulenViewModel>(
    create: (_) => MiniCekKonsulenViewModel(),
  ),
  ChangeNotifierProvider<EthicalViolationViewModel>(
    create: (_) => EthicalViolationViewModel(),
  ),
  ChangeNotifierProvider<EthicalHistoryViewModel>(
    create: (_) => EthicalHistoryViewModel(),
  ),
  ChangeNotifierProvider<ProfileViewModel>(create: (_) => ProfileViewModel()),

  // ChangeNotifierProvider<MiniCexDetailKonsulenViewModel>(
  //   create: (_) => MiniCexDetailKonsulenViewModel(),
  // ),
];
