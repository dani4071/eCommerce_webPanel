import 'package:flutter/material.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../../custom_shapes/containers/circular_container.dart';

class danChoiceChip extends StatelessWidget {
  const danChoiceChip({
    super.key,
    required this.text,
    required this.selected,
    this.onSelected,
  });

  final String text;
  final bool selected;
  final void Function(bool)? onSelected;

  @override
  Widget build(BuildContext context) {
    final isColor = danHelperFunction.getColor(text) != null;
    // return Theme(
    //   data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
    //   child: ChoiceChip(
    //     label: isColor ? const SizedBox() : Text(text, style: Theme.of(context).textTheme.bodySmall,),
    //     selected: selected,
    //     onSelected: onSelected,
    //     labelStyle: TextStyle(color: selected ? Colors.white : null ),
    //     avatar: isColor ? danCircularContainer(width: 55, height: 55, backgroundColor: danHelperFunction.getColor(text)!) : null,
    //     shape: isColor ? const CircleBorder() : null,
    //     backgroundColor: isColor ?  danHelperFunction.getColor(text) : null,
    //     labelPadding: isColor ? const EdgeInsets.all(0) : null,
    //     // makes icon in the center
    //     padding: isColor ? const EdgeInsets.all(0) : null,
    //   ),
    // );
    return Theme(
      data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
      child: ChoiceChip(
        avatar: danHelperFunction.getColor(text) != null
            ? danCircularContainer(width: 50, height: 50, backgroundColor: danHelperFunction.getColor(text)!,)
            : null,
        label: danHelperFunction.getColor(text) == null ? Text(text) : SizedBox(),
        selected: selected,
        onSelected: onSelected,
        labelStyle: TextStyle(color: selected ? Colors.white : null ),
        shape: danHelperFunction.getColor(text) != null ? CircleBorder() : null,
        backgroundColor: isColor ?  danHelperFunction.getColor(text) : null,
        labelPadding: danHelperFunction.getColor(text) != null ? EdgeInsets.all(0) : null,
        // makes icon in the center
        padding: danHelperFunction.getColor(text) != null ? EdgeInsets.all(0) : null,
      ),
    );
  }
}
