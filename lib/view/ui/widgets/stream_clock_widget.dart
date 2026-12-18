import 'package:flutter/material.dart';
import'package:flutter_screenutil/flutter_screenutil.dart';
import'package:intl/intl.dart';

class StreamClockWidget extends StatefulWidget {
  const StreamClockWidget({super.key});

  @override
  State<StreamClockWidget> createState() => _StreamClockWidgetState();
}

class _StreamClockWidgetState extends State<StreamClockWidget> {
  late final Stream<DateTime> _clock = Stream.periodic(const Duration(seconds: 1), (_) => DateTime.now());
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DateTime>(
                    stream: _clock,
                    builder: (context, asyncSnapshot) {
                      return Text(
                        DateFormat('hh:mm:ss a').format(asyncSnapshot.data ?? DateTime.now()),
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: Colors.black,
                          fontFamily: "Cairo",
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    }
                  );
  }
}