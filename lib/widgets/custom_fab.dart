import 'package:flutter/material.dart';

/// Custom floating action button with pop-up style
class CustomFAB extends StatefulWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final String? tooltip;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const CustomFAB({
    super.key,
    required this.onPressed,
    this.icon = Icons.add,
    this.tooltip,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  State<CustomFAB> createState() => _CustomFABState();
}

class _CustomFABState extends State<CustomFAB>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    
    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleExpansion() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Positioned(
      right: 16,
      bottom: 80, // Position above bottom navigation
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Main FAB
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.scale(
                scale: _isExpanded ? 1.0 : 0.7,
                child: Opacity(
                  opacity: _isExpanded ? 1.0 : 0.8,
                  child:                   FloatingActionButton(
                    onPressed: _isExpanded ? widget.onPressed : _toggleExpansion,
                    backgroundColor: widget.backgroundColor ?? 
                        theme.colorScheme.primary,
                    foregroundColor: widget.foregroundColor ?? 
                        theme.colorScheme.onPrimary,
                    elevation: 0,
                    mini: true,
                    tooltip: widget.tooltip,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      _isExpanded ? widget.icon : Icons.more_horiz,
                      size: _isExpanded ? 20 : 16,
                    ),
                  ),
                ),
              );
            },
          ),
          
          // Expanded content (appears when expanded)
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimation.value,
                child: Opacity(
                  opacity: _opacityAnimation.value,
                  child: Container(
                    margin: const EdgeInsets.only(top: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: theme.colorScheme.shadow.withValues(alpha: 0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          widget.icon,
                          size: 16,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Add Expense',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Alternative compact FAB that shows only a small part
class CompactFAB extends StatefulWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final String? tooltip;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const CompactFAB({
    super.key,
    required this.onPressed,
    this.icon = Icons.add,
    this.tooltip,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  State<CompactFAB> createState() => _CompactFABState();
}

class _CompactFABState extends State<CompactFAB>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _scaleAnimation;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    
    _slideAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    
    _scaleAnimation = Tween<double>(
      begin: 0.6,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleExpansion() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Positioned(
      right: 0, // Start from the edge
      bottom: 80,
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(
              _isExpanded ? 0 : 40, // Slide in from the right
              0,
            ),
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: GestureDetector(
                onTap: _isExpanded ? widget.onPressed : _toggleExpansion,
                child: Container(
                  width: _isExpanded ? 56 : 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: widget.backgroundColor ?? 
                        theme.colorScheme.primary,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(12),
                      bottomLeft: const Radius.circular(12),
                      topRight: _isExpanded ? const Radius.circular(12) : const Radius.circular(12),
                      bottomRight: _isExpanded ? const Radius.circular(12) : const Radius.circular(12),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: theme.colorScheme.shadow.withValues(alpha: 0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    _isExpanded ? widget.icon : Icons.more_horiz,
                    color: widget.foregroundColor ?? theme.colorScheme.onPrimary,
                    size: _isExpanded ? 20 : 16,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
