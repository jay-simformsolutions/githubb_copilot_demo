import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import '../../core/constants/app_constants.dart';
import '../../core/di/service_locator.dart';
import '../stores/dog_store.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final DogStore _dogStore;

  @override
  void initState() {
    super.initState();
    _dogStore = sl<DogStore>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text(AppConstants.appName),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Observer(
            builder: (_) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  onPressed:
                      _dogStore.isLoading ? null : _dogStore.fetchRandomDog,
                  child: _dogStore.isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text(AppConstants.randomDogButtonLabel),
                ),
                const SizedBox(height: 24),
                if (_dogStore.hasError)
                  Text(
                    '${AppConstants.errorPrefix}: ${_dogStore.errorMessage}',
                    style: const TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                if (_dogStore.hasData) ...[
                  Text(
                    '${AppConstants.statusLabel}: ${_dogStore.dogImage!.status}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      _dogStore.dogImage!.imageUrl,
                      width: 300,
                      height: 300,
                      fit: BoxFit.cover,
                      loadingBuilder: (_, child, progress) => progress == null
                          ? child
                          : const SizedBox(
                              width: 300,
                              height: 300,
                              child: Center(child: CircularProgressIndicator()),
                            ),
                      errorBuilder: (_, __, ___) => const Text(
                        AppConstants.imageLoadError,
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
