import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_constants.dart';
import '../../constants/app_dimensions.dart';
import '../../constants/app_text_styles.dart';
import '../../constants/asset_constants.dart';
import '../../utils/gradient_utils.dart';
import '../../utils/image_utils.dart';
import '../../utils/style_utils.dart';
import '../../services/url_launcher_service.dart';
import '../../controllers/contextual_cards_controller.dart';
import '../../models/card_model.dart';
import '../formatted_text_widget.dart';

class HC3CardWidget extends StatefulWidget {
  final CardModel card;
  final double? groupHeight;

  const HC3CardWidget({super.key, required this.card, this.groupHeight});

  @override
  State<HC3CardWidget> createState() => _HC3CardWidgetState();
}

class _HC3CardWidgetState extends State<HC3CardWidget>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;
  late Animation<Offset> _cardSlideAnimation;
  bool _isActionPanelVisible = false;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      duration: AppConstants.slideAnimationDuration,
      vsync: this,
    );

    _slideAnimation =
        Tween<Offset>(
          begin: const Offset(-1, 0), // Slide from left
          end: const Offset(0, 0),
        ).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeInOut),
        );

    _cardSlideAnimation =
        Tween<Offset>(
          begin: const Offset(0, 0), // Card starts at normal position
          end: const Offset(0.4, 0), // Card slides right to reveal left panel
        ).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeInOut),
        );
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Close action panel when tapping outside
        if (_isActionPanelVisible) {
          _hideActionPanel();
        }
      },
      child: Material(
        color: Colors.transparent,
        child: Container(
          height: widget.groupHeight ?? 600,
          decoration: StyleUtils.createCardDecoration(
            backgroundColor: _getBackgroundColor(),
            gradient: _getBackgroundGradient(),
          ),
          child: Stack(
            children: [
              // Main card content - slides left when action panel is visible
              SlideTransition(
                position: _cardSlideAnimation,
                child: InkWell(
                  onLongPress: _handleCardLongPress,
                  onTap: () {
                    if (_isActionPanelVisible) {
                      _hideActionPanel();
                    } else if (widget.card.hasUrl) {
                      _handleCardTap();
                    }
                  },

                  child: Stack(
                    children: [
                      // Background Image
                      if (widget.card.hasBgImage) _buildBackgroundImage(),

                      // Content overlay - repositioned for better spacing
                      Positioned(
                        left: AppDimensions.paddingLarge,
                        right: AppDimensions.paddingLarge,
                        top: 250,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildTitle(),
                            if (_hasDescription()) ...[
                              const SizedBox(height: 8),
                              _buildDescription(),
                            ],
                          ],
                        ),
                      ),
                      // CTA Button
                      if (widget.card.hasCTA) _buildCTAButton(),
                    ],
                  ),
                ),
              ),
              // Slide-in action panel from right
              if (_isActionPanelVisible) _buildActionPanel(),
            ],
          ),
        ),
      ),
    ); // Close GestureDetector
  }

  Widget _buildTitle() {
    if (widget.card.formattedTitle != null) {
      return FormattedTextWidget(
        formattedText: widget.card.formattedTitle!,
        baseStyle: AppTextStyles.headlineMedium.copyWith(
          fontWeight: FontWeight.bold,
          height: 1.1,
        ),
      );
    }

    return Text(
      widget.card.displayTitle,
      style: AppTextStyles.headlineMedium.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        height: 1.1,
      ),
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildDescription() {
    if (widget.card.formattedDescription != null) {
      return FormattedTextWidget(
        formattedText: widget.card.formattedDescription!,
        baseStyle: AppTextStyles.bodyLarge.copyWith(color: Colors.white),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      );
    }

    return Text(
      widget.card.displayDescription,
      style: AppTextStyles.bodyLarge.copyWith(color: Colors.white),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  bool _hasDescription() =>
      widget.card.formattedDescription != null ||
      widget.card.displayDescription.isNotEmpty;

  Gradient? _getBackgroundGradient() {
    if (widget.card.hasBgGradient) {
      return GradientUtils.fromGradientModel(widget.card.bgGradient!);
    }
    return null;
  }

  Color _getBackgroundColor() {
    if (widget.card.hasBgColor) {
      return AppColors.fromHex(widget.card.bgColor!);
    }
    return AppColors.primary; // Default purple color from design
  }

  Widget _buildBackgroundImage() {
    return Positioned.fill(
      child: ImageUtils.buildCardImage(
        cardImage: widget.card.bgImage!,
        fit: BoxFit.cover,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
      ),
    );
  }

  Widget _buildCTAButton() {
    final cta = widget.card.cta.first;
    return Positioned(
      left: AppDimensions.paddingLarge,
      right: AppDimensions.paddingLarge,
      bottom: AppDimensions.paddingLarge,
      child: ElevatedButton(
        onPressed: () => _handleCTATap(cta.url),
        style: ElevatedButton.styleFrom(
          backgroundColor: cta.bgColor != null
              ? AppColors.fromHex(cta.bgColor!)
              : Colors.black,
          foregroundColor: cta.textColor != null
              ? AppColors.fromHex(cta.textColor!)
              : Colors.white,
          padding: const EdgeInsets.symmetric(
            vertical: AppDimensions.paddingMedium,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppDimensions.borderRadiusMedium,
            ),
          ),
        ),
        child: Text(cta.text, style: AppTextStyles.labelLarge),
      ),
    );
  }

  Widget _buildActionPanel() {
    return Positioned(
      left: 0,
      top: 0,
      bottom: 0,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          width: 150, // Fixed width for action panel
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.95),
          ),
          child: Column(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: _handleRemindLater,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AssetConstants.remindLater),
                        const SizedBox(height: 8),
                        const Text(
                          'remind later',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black87,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Container(height: 1, color: Colors.black12),
              Expanded(
                child: GestureDetector(
                  onTap: _handleDismissNow,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AssetConstants.dismiss),
                        const SizedBox(height: 8),
                        const Text(
                          'dismiss now',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black87,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleCardTap() {
    HapticFeedback.lightImpact();
    if (widget.card.hasCTA && widget.card.cta.first.url != null) {
      UrlLauncherService.launchURL(widget.card.cta.first.url!);
    }
  }

  void _handleCardLongPress() {
    HapticFeedback.mediumImpact();
    _showActionPanel();
  }

  void _handleCTATap(String? url) {
    HapticFeedback.lightImpact();
    if (url?.isNotEmpty == true) {
      UrlLauncherService.launchURL(url!);
    }
  }

  void _showActionPanel() {
    if (!_isActionPanelVisible) {
      setState(() => _isActionPanelVisible = true);
      _slideController.forward();
    }
  }

  void _hideActionPanel() {
    if (_isActionPanelVisible) {
      _slideController.reverse().then((_) {
        if (mounted) {
          setState(() => _isActionPanelVisible = false);
        }
      });
    }
  }

  void _handleRemindLater() {
    HapticFeedback.lightImpact();
    _hideActionPanel();

    // Store remind later action
    Get.find<ContextualCardsController>().remindLaterCard('${widget.card.id}');
  }

  void _handleDismissNow() {
    HapticFeedback.lightImpact();
    _hideActionPanel();

    // Store dismiss action
    Get.find<ContextualCardsController>().dismissCard('${widget.card.id}');
  }
}
