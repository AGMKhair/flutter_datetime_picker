library flutter_datetime_picker;

import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'src/date_model.dart';
import 'src/i18n_model.dart';
import 'src/datetime_picker_theme.dart' as fdp;

// EXPORTS
export 'src/datetime_picker_theme.dart';
export 'src/date_model.dart';
export 'src/i18n_model.dart';

typedef DateChangedCallback = void Function(DateTime time);
typedef DateCancelledCallback = void Function();
typedef StringAtIndexCallBack = String? Function(int index);

class DatePicker {
  static Future<DateTime?> showDatePicker(
      BuildContext context, {
        bool showTitleActions = true,
        DateTime? minTime,
        DateTime? maxTime,
        DateChangedCallback? onChanged,
        DateChangedCallback? onConfirm,
        DateCancelledCallback? onCancel,
        LocaleType locale = LocaleType.en,
        DateTime? currentTime,
        fdp.DatePickerTheme? theme,
      }) {
    return Navigator.push(
      context,
      _DatePickerRoute(
        locale: locale,
        showTitleActions: showTitleActions,
        onChanged: onChanged,
        onConfirm: onConfirm,
        onCancel: onCancel,
        theme: theme,
        barrierLabel:
        MaterialLocalizations.of(context).modalBarrierDismissLabel,
        pickerModel: DatePickerModel(
          currentTime: currentTime,
          minTime: minTime,
          maxTime: maxTime,
          locale: locale,
        ),
      ),
    );
  }

  static Future<DateTime?> showPicker(
      BuildContext context, {
        bool showTitleActions = true,
        DateChangedCallback? onChanged,
        DateChangedCallback? onConfirm,
        DateCancelledCallback? onCancel,
        required BasePickerModel pickerModel,
        LocaleType locale = LocaleType.en,
        fdp.DatePickerTheme? theme,
      }) {
    return Navigator.push(
      context,
      _DatePickerRoute(
        locale: locale,
        showTitleActions: showTitleActions,
        onChanged: onChanged,
        onConfirm: onConfirm,
        onCancel: onCancel,
        theme: theme,
        barrierLabel:
        MaterialLocalizations.of(context).modalBarrierDismissLabel,
        pickerModel: pickerModel,
      ),
    );
  }

  static Future<DateTime?> showTimePicker(
      BuildContext context, {
        bool showTitleActions = true,
        bool showSecondsColumn = true,
        DateChangedCallback? onChanged,
        DateChangedCallback? onConfirm,
        DateCancelledCallback? onCancel,
        LocaleType locale = LocaleType.en,
        DateTime? currentTime,
        fdp.DatePickerTheme? theme,
      }) {
    return Navigator.push(
      context,
      _DatePickerRoute(
        locale: locale,
        showTitleActions: showTitleActions,
        onChanged: onChanged,
        onConfirm: onConfirm,
        onCancel: onCancel,
        theme: theme,
        barrierLabel:
        MaterialLocalizations.of(context).modalBarrierDismissLabel,
        pickerModel: TimePickerModel(
          currentTime: currentTime,
          showSecondsColumn: showSecondsColumn,
          locale: locale,
        ),
      ),
    );
  }

  static Future<DateTime?> showTime12hPicker(
      BuildContext context, {
        bool showTitleActions = true,
        DateChangedCallback? onChanged,
        DateChangedCallback? onConfirm,
        DateCancelledCallback? onCancel,
        LocaleType locale = LocaleType.en,
        DateTime? currentTime,
        fdp.DatePickerTheme? theme,
      }) {
    return Navigator.push(
      context,
      _DatePickerRoute(
        locale: locale,
        showTitleActions: showTitleActions,
        onChanged: onChanged,
        onConfirm: onConfirm,
        onCancel: onCancel,
        theme: theme,
        barrierLabel:
        MaterialLocalizations.of(context).modalBarrierDismissLabel,
        pickerModel: Time12hPickerModel(
          currentTime: currentTime,
          locale: locale,
        ),
      ),
    );
  }

  static Future<DateTime?> showDateTimePicker(
      BuildContext context, {
        bool showTitleActions = true,
        DateTime? minTime,
        DateTime? maxTime,
        DateChangedCallback? onChanged,
        DateChangedCallback? onConfirm,
        DateCancelledCallback? onCancel,
        LocaleType locale = LocaleType.en,
        DateTime? currentTime,
        fdp.DatePickerTheme? theme,
      }) {
    return Navigator.push(
      context,
      _DatePickerRoute(
        locale: locale,
        showTitleActions: showTitleActions,
        onChanged: onChanged,
        onConfirm: onConfirm,
        onCancel: onCancel,
        theme: theme,
        barrierLabel:
        MaterialLocalizations.of(context).modalBarrierDismissLabel,
        pickerModel: DateTimePickerModel(
          currentTime: currentTime,
          minTime: minTime,
          maxTime: maxTime,
          locale: locale,
        ),
      ),
    );
  }
}

/* ================= ROUTE ================= */

class _DatePickerRoute<T> extends PopupRoute<T> {
  _DatePickerRoute({
    required this.locale,
    this.showTitleActions,
    this.onChanged,
    this.onConfirm,
    this.onCancel,
    fdp.DatePickerTheme? theme,
    this.barrierLabel,
    RouteSettings? settings,
    BasePickerModel? pickerModel,
  })  : pickerModel = pickerModel ?? DatePickerModel(),
        theme = theme ?? fdp.DatePickerTheme(),
        super(settings: settings);

  final LocaleType locale;
  final bool? showTitleActions;
  final DateChangedCallback? onChanged;
  final DateChangedCallback? onConfirm;
  final DateCancelledCallback? onCancel;
  final fdp.DatePickerTheme theme;
  final BasePickerModel pickerModel;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 200);

  @override
  bool get barrierDismissible => true;

  @override
  final String? barrierLabel;

  @override
  Color get barrierColor => Colors.black54;

  AnimationController? _controller;

  @override
  AnimationController createAnimationController() {
    _controller ??=
        BottomSheet.createAnimationController(navigator!.overlay!);
    return _controller!;
  }

  @override
  Widget buildPage(
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      ) {
    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: _DatePickerComponent(
        route: this,
        pickerModel: pickerModel,
        onChanged: onChanged,
      ),
    );
  }
}

/* ================= UI ================= */

class _DatePickerComponent extends StatefulWidget {
  const _DatePickerComponent({
    required this.route,
    required this.pickerModel,
    this.onChanged,
  });

  final _DatePickerRoute route;
  final BasePickerModel pickerModel;
  final DateChangedCallback? onChanged;

  @override
  State<_DatePickerComponent> createState() => _DatePickerState();
}

class _DatePickerState extends State<_DatePickerComponent> {
  late FixedExtentScrollController leftCtrl;
  late FixedExtentScrollController middleCtrl;
  late FixedExtentScrollController rightCtrl;

  @override
  void initState() {
    super.initState();
    leftCtrl = FixedExtentScrollController(
        initialItem: widget.pickerModel.currentLeftIndex());
    middleCtrl = FixedExtentScrollController(
        initialItem: widget.pickerModel.currentMiddleIndex());
    rightCtrl = FixedExtentScrollController(
        initialItem: widget.pickerModel.currentRightIndex());
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.route.theme;

    return AnimatedBuilder(
      animation: widget.route.animation!,
      builder: (_, __) {
        final padding = MediaQuery.of(context).padding.bottom;
        return ClipRect(
          child: CustomSingleChildLayout(
            delegate: _BottomPickerLayout(
              widget.route.animation!.value,
              theme,
              showTitleActions: widget.route.showTitleActions,
              bottomPadding: padding,
            ),
            child: Material(
              color: theme.backgroundColor ?? Colors.white,
              child: _buildPicker(theme),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPicker(fdp.DatePickerTheme theme) {
    final body = _buildItems(theme);
    if (widget.route.showTitleActions == true) {
      return Column(children: [_buildTitle(theme), body]);
    }
    return body;
  }

  Widget _buildItems(fdp.DatePickerTheme theme) {
    return Container(
      height: theme.containerHeight,
      color: theme.backgroundColor,
      child: Row(
        children: [
          _buildColumn(widget.pickerModel.leftStringAtIndex, leftCtrl,
              widget.pickerModel.setLeftIndex, theme),
          Text(widget.pickerModel.leftDivider(), style: theme.itemStyle),
          _buildColumn(widget.pickerModel.middleStringAtIndex, middleCtrl,
              widget.pickerModel.setMiddleIndex, theme),
          Text(widget.pickerModel.rightDivider(), style: theme.itemStyle),
          _buildColumn(widget.pickerModel.rightStringAtIndex, rightCtrl,
              widget.pickerModel.setRightIndex, theme),
        ],
      ),
    );
  }

  Widget _buildColumn(
      StringAtIndexCallBack cb,
      FixedExtentScrollController ctrl,
      ValueChanged<int> onChange,
      fdp.DatePickerTheme theme,
      ) {
    return Expanded(
      child: CupertinoPicker.builder(
        scrollController: ctrl,
        itemExtent: theme.itemHeight,
        onSelectedItemChanged: (i) {
          onChange(i);
          widget.onChanged?.call(widget.pickerModel.finalTime()!);
        },
        itemBuilder: (_, i) {
          final v = cb(i);
          if (v == null) return null;
          return Center(child: Text(v, style: theme.itemStyle));
        },
      ),
    );
  }

  Widget _buildTitle(fdp.DatePickerTheme theme) {
    return Container(
      height: theme.titleHeight,
      color: theme.headerColor ?? theme.backgroundColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CupertinoButton(
            child: Text(
              i18nObjInLocale(widget.route.locale)['cancel'] as String,
              style: theme.cancelStyle,
            ),
            onPressed: () {
              Navigator.pop(context);
              widget.route.onCancel?.call();
            },
          ),
          CupertinoButton(
            child: Text(
              i18nObjInLocale(widget.route.locale)['done'] as String,
              style: theme.doneStyle,
            ),
            onPressed: () {
              Navigator.pop(context, widget.pickerModel.finalTime());
              widget.route.onConfirm
                  ?.call(widget.pickerModel.finalTime()!);
            },
          ),
        ],
      ),
    );
  }
}

/* ================= LAYOUT ================= */

class _BottomPickerLayout extends SingleChildLayoutDelegate {
  _BottomPickerLayout(
      this.progress,
      this.theme, {
        this.showTitleActions,
        this.bottomPadding = 0,
      });

  final double progress;
  final bool? showTitleActions;
  final fdp.DatePickerTheme theme;
  final double bottomPadding;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    double height = theme.containerHeight;
    if (showTitleActions == true) height += theme.titleHeight;
    return BoxConstraints(
      minWidth: constraints.maxWidth,
      maxWidth: constraints.maxWidth,
      maxHeight: height + bottomPadding,
    );
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) =>
      Offset(0, size.height - childSize.height * progress);

  @override
  bool shouldRelayout(_BottomPickerLayout oldDelegate) =>
      progress != oldDelegate.progress;
}
