import 'package:flutter/material.dart';

SnackBar customSnackBarError(BuildContext context, String message) {
  return SnackBar(
    backgroundColor: const Color.fromRGBO(211, 47, 47, 1),
    behavior: SnackBarBehavior.floating,
    width: MediaQuery.sizeOf(context).width * 0.5,
    content: Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.error_outline,
            color: Colors.white,
          ),
          const SizedBox(
            width: 5,
          ),
          Expanded(
            child: Text(message),
          ),
        ],
      ),
    ),
  );
}

SnackBar customSnackBarSuccess(BuildContext context, String message) {
  return SnackBar(
    backgroundColor: const Color.fromRGBO(46, 125, 50, 1),
    behavior: SnackBarBehavior.floating,
    width: MediaQuery.sizeOf(context).width * 0.5,
    content: Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle_outline, color: Colors.white),
          const SizedBox(
            width: 5,
          ),
          Expanded(
            child: Text(message),
          ),
        ],
      ),
    ),
  );
}

SnackBar customSnackBarWarning(BuildContext context, String message) {
  return SnackBar(
    backgroundColor: const Color.fromRGBO(237, 108, 2, 1),
    behavior: SnackBarBehavior.floating,
    width: MediaQuery.sizeOf(context).width * 0.5,
    content: Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.warning_amber, color: Colors.white),
          const SizedBox(
            width: 5,
          ),
          Expanded(
            child: Text(message),
          ),
        ],
      ),
    ),
  );
}

SnackBar customSnackBarInfo(BuildContext context, String message) {
  return SnackBar(
    backgroundColor: const Color.fromRGBO(2, 136, 209, 1),
    behavior: SnackBarBehavior.floating,
    width: MediaQuery.sizeOf(context).width * 0.5,
    content: Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.info_outline, color: Colors.white),
          const SizedBox(
            width: 5,
          ),
          Expanded(
            child: Text(message),
          ),
        ],
      ),
    ),
  );
}
