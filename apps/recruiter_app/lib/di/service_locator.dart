/// BigUp V3 Recruiter App — Service Locator / Dependency Injection
/// All repository providers are configured here.
/// TODO(backend): To connect real APIs, change Mock*Repository to Api*Repository.
/// This is the ONLY file that needs to change for backend integration.
library;

import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared/shared.dart';

/// Returns all providers for the Recruiter app.
/// Wrap MaterialApp with MultiProvider using these.
List<SingleChildWidget> get appProviders => [
      Provider<ProfileRepository>(
        create: (_) => MockProfileRepository(),
      ),
      Provider<JobRepository>(
        create: (_) => MockJobRepository(),
      ),
      Provider<TestRepository>(
        create: (_) => MockTestRepository(),
      ),
      Provider<MessageRepository>(
        create: (_) => MockMessageRepository(),
      ),
    ];
