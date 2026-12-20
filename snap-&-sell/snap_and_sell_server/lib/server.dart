import 'dart:io';

import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/cache_busting.dart';
import 'src/generated/serverpod.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Initialize Serverpod. The generated Serverpod class is already connected
  // with your project's generated code.
  final pod = Serverpod(args);

  // Serve the Snap & Sell demo app (a single self-contained HTML page) at
  // the web root. The file lives in web/app/index.html next to the server
  // code and is copied into the deployed container by the Dockerfile.
  // privateNoCache makes sure judges always get the fresh file after a
  // redeploy instead of a cached copy.
  pod.webServer.addRoute(
    StaticRoute.file(
      File('web/app/index.html'),
      cacheControlFactory: StaticRoute.privateNoCache(),
    ),
    '/',
  );
  pod.webServer.addRoute(
    StaticRoute.file(
      File('web/app/index.html'),
      cacheControlFactory: StaticRoute.privateNoCache(),
    ),
    '/index.html',
  );

  // Serve all files in the web/static relative directory under /web.
  pod.webServer.addRoute(
    StaticRoute.withCacheBusting(cacheBustingConfig),
    cacheBustingConfig.mountPrefix,
  );

  // Configure cloud storage.
  // This setup works with Serverpod Cloud without extra configuration.
  // If you want to use a custom provider for cloud storage, replace these
  // with your preferred provider.
  pod.addCloudStorage(
    await ServerpodCloudProvider.private(
      fallback: () => DatabaseCloudStorage('private'),
    ),
  );
  pod.addCloudStorage(
    await ServerpodCloudProvider.public(
      fallback: () => DatabaseCloudStorage('public'),
    ),
  );

  // Start the server.
  await pod.start();
}
