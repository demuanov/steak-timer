import 'package:flutter/material.dart';

class WatchPage extends StatelessWidget {
  const WatchPage({
    required this.child,
    this.title,
    this.canPop = true,
    super.key,
  });

  final Widget child;
  final String? title;
  final bool canPop;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);

    return PopScope(
      canPop: canPop,
      child: MediaQuery(
        data: media.copyWith(
          textScaler: media.textScaler.clamp(
            minScaleFactor: 0.85,
            maxScaleFactor: 1.0,
          ),
        ),
        child: Scaffold(
          body: SafeArea(
            minimum: const EdgeInsets.all(14),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: SizedBox(
                      width: constraints.maxWidth,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (title != null) ...[
                            Text(
                              title!,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(letterSpacing: 1.2),
                            ),
                            const SizedBox(height: 10),
                          ],
                          child,
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
