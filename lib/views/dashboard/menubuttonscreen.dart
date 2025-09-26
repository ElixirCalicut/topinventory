import 'package:flutter/material.dart';
import 'package:topinv/views/dashboard/backoffice.dart';

import '../sales/salesscreen.dart';


class MenuButton extends StatefulWidget {
  final String value;
  final VoidCallback? onTap;
  const MenuButton({super.key, required this.value, this.onTap});

  @override
  State<MenuButton> createState() => _MenuButtonState();
}

class _MenuButtonState extends State<MenuButton> {
  // Base colors/gradients
  static const Color kBaseMaroon = Color(0xFF3F0404);
  static const Color kHoverDanger = Color(0xFFAD2020);
  static const Color kSalesText = Color(0xFF5B5A5A);

  // Sales gradient (header)
  static const List<Color> kSalesGradient = [
    Color(0xFFD7E5F7),
    Color(0xFFB1C1D7),
  ];

  // Transaction default gradient (idle)
  static const List<Color> kTransactionGradient = [
    Color(0xFF706F6F),
    Color(0xFF3D3E3F),
  ];

  // Yellow hover/active gradient
  static const List<Color> kYellowHighlight = [
    Color(0xFFFFF3C0),
    Color(0xFFF6D976),
    Color(0xFFFFF3C0),
  ];

  bool _isHover = false;
  bool _isPressed = false;

  bool get _isDanger =>
      widget.value == 'Open Counter' ||
          widget.value == 'Close Counter' ||
          widget.value == 'Logout';

  @override
  Widget build(BuildContext context) {
    final bool isSales = widget.value == 'Sales';
    final bool highlight = _isHover || _isPressed;

    final BoxDecoration decoration = BoxDecoration(
      border: Border.all(color: Colors.white, width: 1),

      // SALES TILE (header)
      gradient: isSales
          ? LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: highlight ? kYellowHighlight : kSalesGradient,
      )

      // NON-SALES BUTTONS
          : (!_isDanger
          ? LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: highlight
            ? kYellowHighlight // hover/active yellow
            : kTransactionGradient, // default grey
      )
          : null),

      // Danger buttons fallback to maroon/red
      color: _isDanger
          ? (highlight ? kHoverDanger : kBaseMaroon)
          : null,
    );

    final double w = isSales ? 470 : MediaQuery.sizeOf(context).width * 0.078;
    final double h = isSales ? MediaQuery.sizeOf(context).height * 0.15 : 80.0;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHover = true),
      onExit: (_) => setState(() {
        _isHover = false;
        _isPressed = false;
      }),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapCancel: () => setState(() => _isPressed = false),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTap: (){
          if (widget.value == 'Back Office') {

            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const BackOfficeScreen()),
            );

          }
          if (widget.value == 'Sales') {

            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>POSSalesScreen()),
            );

          }
        },
        child: Padding(
          padding: const EdgeInsets.all(0.8),
          child: Container(
            width: w,
            height: h,
            decoration: decoration,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Text(
                  widget.value,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: isSales ? 36 : 16,
                    fontWeight: isSales ? FontWeight.bold : FontWeight.w500,
                    color: isSales ? kSalesText : Colors.white,
                  ),
                ),
                if (isSales)
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 25),
                      child: Icon(
                        Icons.shopping_cart_outlined,
                        size: 45,
                        color: kSalesText,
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
