import 'package:flutter/material.dart';

class FocusIssue extends StatefulWidget {
  final VoidCallback? onPressed;

  const FocusIssue({super.key, this.onPressed});

  @override
  State<FocusIssue> createState() => _FocusIssueState();
}

class _FocusIssueState extends State<FocusIssue> {
  final FocusNode focus = FocusNode();

  Color color = Colors.black;

  @override
  void initState() {
    focus.addListener(() {
      if (focus == primaryFocus) {
        setState(() {
          color = Colors.yellow;
        });
      } else {
        setState(() {
          color = Colors.black;
        });
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TapRegion(
          onTapOutside: (_) => focus.unfocus(),
          child: InkWell(
            onTap: widget.onPressed,
            focusNode: focus,
            canRequestFocus: widget.onPressed != null,
            child: Container(
              height: 25.0,
              width: 25.0,
              decoration: BoxDecoration(
                border: Border.all(color: color, width: 4.0),
                color: Colors.blue,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
