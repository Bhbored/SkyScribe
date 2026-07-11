import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:skyscribe/core/constant/app_sizes.dart';
import 'package:skyscribe/domain/providers/bookmarks_provider.dart';
import 'package:skyscribe/features/screens/dashboard/subscreens/flight_chat_screen.dart';
import 'package:skyscribe/features/screens/dashboard/subscreens/search_screen.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/flight_card/flight_card.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/header/dashboard_header.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/skeletons/flight_card_skeleton.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/states/search_error_state.dart';
import 'package:skyscribe/features/shared/navigation/dynamic_inner_screen.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  Future<void> _onRefresh(WidgetRef ref) async {
    await ref.read(bookmarksProvider.notifier).refresh();
  }

  String _errorMessage(Object error) {
    return error.toString().replaceFirst(RegExp(r'^Exception:\s*'), '');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final bookmarksAsync = ref.watch(bookmarksProvider);

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLow,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            openInnerScreen(widget: const FlightChatScreen()),
          );
        },
        icon: const Icon(LucideIcons.messageCircle, size: 20),
        label: const Text('Chat'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    context.containerMargin,
                    context.spacingLg,
                    context.containerMargin,
                    0,
                  ),
                  child: DashboardHeader(
                    flightCount: bookmarksAsync.value?.length ?? 0,
                    onSearchTap: () {
                      Navigator.of(context).push(
                        openInnerScreen(widget: const SearchScreen()),
                      );
                    },
                  ),
                ),
                SizedBox(height: context.spacingLg),
                Expanded(
                  child: bookmarksAsync.when(
                    loading: () => const FlightCardsSkeletonList(),
                    error: (error, _) => RefreshIndicator(
                      onRefresh: () => _onRefresh(ref),
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(
                          horizontal: context.containerMargin,
                        ),
                        children: [
                          SizedBox(height: context.spacingXl * 2),
                          SearchErrorState(
                            message: _errorMessage(error),
                            onRetry: () => _onRefresh(ref),
                          ),
                        ],
                      ),
                    ),
                    data: (bookmarks) => RefreshIndicator(
                      onRefresh: () => _onRefresh(ref),
                      child: bookmarks.isEmpty
                          ? ListView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              padding: EdgeInsets.fromLTRB(
                                context.containerMargin,
                                0,
                                context.containerMargin,
                                context.spacingXl,
                              ),
                              children: [
                                SizedBox(height: context.spacingXl * 3),
                                Icon(
                                  LucideIcons.bookmark,
                                  size: 48,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                                SizedBox(height: context.spacingMd),
                                Text(
                                  'No saved flights yet',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: context.spacingSm),
                                Text(
                                  'Search for flights and tap the star to save them here.',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            )
                          : ListView.separated(
                              physics: const AlwaysScrollableScrollPhysics(),
                              padding: EdgeInsets.fromLTRB(
                                context.containerMargin,
                                0,
                                context.containerMargin,
                                context.spacingXl,
                              ),
                              itemCount: bookmarks.length,
                              separatorBuilder: (_, _) =>
                                  SizedBox(height: context.spacingMd),
                              itemBuilder: (context, index) {
                                return FlightCard(
                                  flight: bookmarks[index].flight,
                                );
                              },
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
