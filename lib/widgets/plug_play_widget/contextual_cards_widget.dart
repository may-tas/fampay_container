import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/contextual_cards_controller.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../constants/app_dimensions.dart';
import '../card_group_widget.dart';
import '../../models/card_group_model.dart';

/// A plug-and-play contextual cards widget that can be embedded anywhere in any Flutter app.
///
/// Features:
/// - Customizable loading and error widgets
/// - Optional callback handlers
/// - Works with existing GetX controller or creates its own
/// - Fully self-contained with proper error handling
///
/// Usage:
/// ```dart
/// ContextualCardsWidget(
///   apiUrl: 'https://your-api-endpoint.com',
/// )
/// ```
class ContextualCardsWidget extends StatefulWidget {
  /// API endpoint URL to fetch contextual cards from
  final String? apiUrl;

  /// Optional existing controller instance (if null, creates its own)
  final ContextualCardsController? controller;

  /// Custom loading widget (if null, shows default spinner)
  final Widget? loadingWidget;

  /// Custom error widget builder (if null, shows default error state)
  final Widget Function(String error, VoidCallback retry)? errorBuilder;

  /// Custom empty state widget (if null, shows default empty state)
  final Widget? emptyWidget;

  /// Whether to show pull-to-refresh functionality
  final bool enableRefresh;

  /// Background color for the widget
  final Color? backgroundColor;

  /// Padding around the entire widget
  final EdgeInsetsGeometry? padding;

  /// Height constraint for the widget (null = unconstrained)
  final double? height;

  /// Whether to use scrollable physics (useful when embedding in other scrollable widgets)
  final ScrollPhysics? scrollPhysics;

  const ContextualCardsWidget({
    super.key,
    this.apiUrl,
    this.controller,
    this.loadingWidget,
    this.errorBuilder,
    this.emptyWidget,
    this.enableRefresh = true,
    this.backgroundColor,
    this.padding,
    this.height,
    this.scrollPhysics,
  });

  @override
  State<ContextualCardsWidget> createState() => _ContextualCardsWidgetState();
}

class _ContextualCardsWidgetState extends State<ContextualCardsWidget> {
  late ContextualCardsController _controller;
  bool _isLocalController = false;

  @override
  void initState() {
    super.initState();
    _initializeController();
  }

  void _initializeController() {
    if (widget.controller != null) {
      _controller = widget.controller!;
    } else {
      // Create a local controller instance
      _controller = ContextualCardsController();
      _isLocalController = true;

      // Set custom API URL if provided
      if (widget.apiUrl != null) {
        _controller.setCustomApiUrl(widget.apiUrl!);
      }

      // Initialize the controller manually since it won't be managed by GetX
      _controller.onInit();
    }
  }

  @override
  void dispose() {
    // Only dispose if we created the controller locally
    if (_isLocalController) {
      _controller.onClose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget content = Obx(() {
      // Loading state
      if (_controller.isLoading.value && _controller.cardGroups.isEmpty) {
        return _buildLoadingWidget();
      }

      // Error state
      if (_controller.hasError.value) {
        return _buildErrorWidget();
      }

      // Empty state
      if (_controller.cardGroups.isEmpty) {
        return _buildEmptyWidget();
      }

      // Cards content
      return _buildCardsContent();
    });

    // Wrap with refresh indicator if enabled
    if (widget.enableRefresh) {
      content = RefreshIndicator(
        onRefresh: () async => _controller.refreshCards(),
        child: content,
      );
    }

    // Apply background color if provided
    if (widget.backgroundColor != null) {
      content = Container(color: widget.backgroundColor, child: content);
    }

    // Apply padding if provided
    if (widget.padding != null) {
      content = Padding(padding: widget.padding!, child: content);
    }

    // Apply height constraint if provided
    if (widget.height != null) {
      content = SizedBox(height: widget.height, child: content);
    }

    return content;
  }

  Widget _buildLoadingWidget() {
    if (widget.loadingWidget != null) {
      return widget.loadingWidget!;
    }

    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: AppColors.primary),
          SizedBox(height: AppDimensions.spacing16),
          Text('Loading contextual cards...', style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }

  Widget _buildErrorWidget() {
    if (widget.errorBuilder != null) {
      return widget.errorBuilder!(
        _controller.errorMessage.value,
        () => _controller.loadCards(),
      );
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingLarge),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: AppDimensions.iconXLarge * 1.5,
              color: AppColors.error,
            ),
            const SizedBox(height: AppDimensions.spacing16),
            const Text(
              'Something went wrong',
              style: AppTextStyles.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.spacing8),
            Text(
              _controller.errorMessage.value,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.spacing24),
            ElevatedButton(
              onPressed: () => _controller.loadCards(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyWidget() {
    if (widget.emptyWidget != null) {
      return widget.emptyWidget!;
    }

    return const Center(
      child: Padding(
        padding: EdgeInsets.all(AppDimensions.paddingLarge),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: AppDimensions.iconXLarge * 2,
              color: AppColors.textTertiary,
            ),
            SizedBox(height: AppDimensions.spacing16),
            Text(
              'No cards available',
              style: AppTextStyles.headlineSmall,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppDimensions.spacing8),
            Text(
              'Pull down to refresh and get the latest cards',
              style: TextStyle(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardsContent() {
    return ListView.builder(
      physics: widget.scrollPhysics ?? const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(
        vertical: AppDimensions.paddingMedium,
      ),
      itemCount: _controller.cardGroups.length,
      itemBuilder: (context, index) {
        final cardGroup = _controller.cardGroups[index];
        return _ContextualCardGroupWrapper(cardGroup: cardGroup);
      },
    );
  }
}

/// Internal wrapper widget to handle card interactions without exposing internal dependencies
class _ContextualCardGroupWrapper extends StatelessWidget {
  final CardGroupModel cardGroup;

  const _ContextualCardGroupWrapper({required this.cardGroup});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(child: CardGroupWidget(cardGroup: cardGroup));
  }
}
